#!/usr/bin/env bash
# Comprueba la infraestructura ya desplegada usando los outputs de Terraform
# y las APIs de solo lectura de EC2. No ejecuta plan, apply ni refresh.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TF_DIR="${TF_DIR:-${REPO_ROOT}}"

# El scaffold fija el provider en us-east-1; el entorno permite usar otra region
# cuando el proyecto se extiende a un despliegue regional diferente.
AWS_REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-us-east-1}}"
INSTANCE_ID="${INSTANCE_ID:-}"
TARGET_HOST="${TARGET_HOST:-${APP_HOST:-}}"
APP_PORT="${APP_PORT:-}"
TCP_TIMEOUT_SECONDS="${TCP_TIMEOUT_SECONDS:-5}"
ADMIN_PORTS_JSON='[22, 3389, 5985, 5986]'

export AWS_PAGER=""
export AWS_CLI_AUTO_PROMPT=off

log() {
  printf '[healthcheck] %s\n' "$*"
}

die() {
  printf '[healthcheck] ERROR: %s\n' "$*" >&2
  exit 1
}

trap 'printf "[healthcheck] ERROR: command failed near line %s.\n" "${LINENO}" >&2' ERR

require_command() {
  command -v "$1" >/dev/null 2>&1 ||
    die "Required command '$1' was not found. Install Terraform, AWS CLI, jq and netcat before running this script."
}

for command_name in terraform aws jq nc; do
  require_command "${command_name}"
done

if [[ ! "${TCP_TIMEOUT_SECONDS}" =~ ^[1-9][0-9]*$ ]]; then
  die "TCP_TIMEOUT_SECONDS must be a positive integer."
fi

# La salida completa se conserva en memoria para localizar outputs anidados sin
# acoplar el script a nombres concretos de outputs del modulo.
log "Reading Terraform outputs from ${TF_DIR}"
if ! TF_OUTPUTS="$(terraform -chdir="${TF_DIR}" output -json)"; then
  die "Unable to read Terraform outputs. Initialize the backend and select the deployed workspace first."
fi

if ! jq -e 'type == "object" and length > 0' >/dev/null 2>&1 <<<"${TF_OUTPUTS}"; then
  die "Terraform returned no outputs. Apply the infrastructure before running the health check."
fi

if [[ -z "${INSTANCE_ID}" ]]; then
  INSTANCE_ID="$(
    jq -er '
      [.. | strings | select(test("^i-[0-9a-f]{8,17}$"))]
      | first // empty
    ' <<<"${TF_OUTPUTS}"
  )" || true
fi

if [[ -z "${INSTANCE_ID}" ]]; then
  die "No EC2 instance identifier was found in Terraform outputs. Set INSTANCE_ID explicitly."
fi

if [[ ! "${INSTANCE_ID}" =~ ^i-[0-9a-f]{8,17}$ ]]; then
  die "INSTANCE_ID has an invalid format: ${INSTANCE_ID}"
fi

log "Describing EC2 instance ${INSTANCE_ID} in ${AWS_REGION}"
if ! INSTANCE_JSON="$(
  aws ec2 describe-instances \
    --region "${AWS_REGION}" \
    --instance-ids "${INSTANCE_ID}" \
    --query 'Reservations[0].Instances[0]' \
    --output json
)"; then
  die "AWS could not describe instance ${INSTANCE_ID}. Check credentials, region and IAM permissions."
fi

if ! jq -e --arg id "${INSTANCE_ID}" \
  'type == "object" and .InstanceId == $id' >/dev/null 2>&1 <<<"${INSTANCE_JSON}"; then
  die "Instance ${INSTANCE_ID} does not exist in region ${AWS_REGION}."
fi

INSTANCE_STATE="$(jq -r '.State.Name // "unknown"' <<<"${INSTANCE_JSON}")"
if [[ "${INSTANCE_STATE}" != "running" ]]; then
  die "Instance ${INSTANCE_ID} is not running; current state is ${INSTANCE_STATE}."
fi

log "Checking EC2 system and instance status checks"
if ! STATUS_JSON="$(
  aws ec2 describe-instance-status \
    --region "${AWS_REGION}" \
    --instance-ids "${INSTANCE_ID}" \
    --include-all-instances \
    --query 'InstanceStatuses[0]' \
    --output json
)"; then
  die "AWS could not retrieve instance status checks for ${INSTANCE_ID}."
fi

SYSTEM_STATUS="$(jq -r 'if type == "object" then .SystemStatus.Status // "unknown" else "unknown" end' <<<"${STATUS_JSON}")"
INSTANCE_STATUS_CHECK="$(jq -r 'if type == "object" then .InstanceStatus.Status // "unknown" else "unknown" end' <<<"${STATUS_JSON}")"

if [[ "${SYSTEM_STATUS}" != "ok" || "${INSTANCE_STATUS_CHECK}" != "ok" ]]; then
  die "Instance status checks are not healthy: system=${SYSTEM_STATUS}, instance=${INSTANCE_STATUS_CHECK}."
fi

log "Instance is running and both status checks are ok"

SECURITY_GROUP_IDS=()
while IFS= read -r security_group_id; do
  if [[ -n "${security_group_id}" ]]; then
    SECURITY_GROUP_IDS+=("${security_group_id}")
  fi
done < <(
  jq -r '
    [.SecurityGroups[]?.GroupId // empty]
    | unique
    | .[]
  ' <<<"${INSTANCE_JSON}"
)

if ((${#SECURITY_GROUP_IDS[@]} == 0)); then
  die "Instance ${INSTANCE_ID} has no attached security groups to validate."
fi

if ! SECURITY_GROUPS_JSON="$(
  aws ec2 describe-security-groups \
    --region "${AWS_REGION}" \
    --group-ids "${SECURITY_GROUP_IDS[@]}" \
    --query 'SecurityGroups' \
    --output json
)"; then
  die "AWS could not describe the security groups attached to ${INSTANCE_ID}."
fi

if ! jq -e 'type == "array" and length > 0' >/dev/null 2>&1 <<<"${SECURITY_GROUPS_JSON}"; then
  die "The attached security group identifiers did not return any security groups."
fi

# Se consideran administracion SSH, RDP y WinRM. Un protocolo -1 abierto a
# Internet tambien es invalido porque expone implicitamente todos esos puertos.
ADMIN_VIOLATIONS="$(
  jq -c --argjson admin_ports "${ADMIN_PORTS_JSON}" '
    def exposes_admin_port($from; $to):
      any($admin_ports[]; . >= $from and . <= $to);

    [
      .SecurityGroups[]? as $sg
      | $sg.IpPermissions[]? as $rule
      | [
          ($rule.IpRanges // [])[]
          | .CidrIp
          | select(. == "0.0.0.0/0")
        ] as $public_ipv4
      | [
          ($rule.Ipv6Ranges // [])[]
          | .CidrIpv6
          | select(. == "::/0")
        ] as $public_ipv6
      | select(($public_ipv4 | length) > 0 or ($public_ipv6 | length) > 0)
      | ($rule.IpProtocol // "-1") as $protocol
      | ($rule.FromPort // 0) as $from
      | ($rule.ToPort // 65535) as $to
      | select(
          ($protocol == "-1" or $protocol == "all")
          or (
            ($protocol == "tcp" or $protocol == "6")
            and exposes_admin_port($from; $to)
          )
        )
      | {
          security_group_id: $sg.GroupId,
          protocol: $protocol,
          from_port: $from,
          to_port: $to,
          public_sources: ($public_ipv4 + $public_ipv6)
        }
    ]
  ' <<<"${SECURITY_GROUPS_JSON}"
)"

if [[ "${ADMIN_VIOLATIONS}" != "[]" ]]; then
  jq . <<<"${ADMIN_VIOLATIONS}" >&2
  die "Public ingress exposes administrative ports on at least one attached security group."
fi

log "No public ingress rule exposes SSH, RDP or WinRM"

# Primero se busca un output cuyo nombre termine en app_port, application_port
# o service_port. Si no existe, el puerto unico no administrativo del security
# group permite validar el diseno sin conocer el nombre del output.
if [[ -z "${APP_PORT}" ]]; then
  APP_PORT="$(
    jq -er '
      first(
        .. | objects
        | to_entries[]?
        | select(.key | test("(^|_)(app|application|service)(_|-)?port$"; "i"))
        | .value
        | if type == "object" and has("value") then .value else . end
        | select(type == "number" and . == floor and . >= 1 and . <= 65535)
      ) // empty
    ' <<<"${TF_OUTPUTS}"
  )" || true
fi

if [[ -z "${APP_PORT}" ]]; then
  APP_PORT="$(
    jq -er '
      [
        .SecurityGroups[]?.IpPermissions[]?
        | select((.IpProtocol // "") == "tcp")
        | select(.FromPort != null and .ToPort != null)
        | select(.FromPort == .ToPort)
        | .FromPort
        | select(. >= 1 and . <= 65535)
        | select(. != 22 and . != 3389 and . != 5985 and . != 5986)
      ]
      | unique
      | if length == 1 then .[0] else empty end
    ' <<<"${SECURITY_GROUPS_JSON}"
  )" || true
fi

if [[ -z "${APP_PORT}" ]]; then
  die "Unable to determine the application port. Set APP_PORT or expose it as a Terraform output."
fi

if [[ ! "${APP_PORT}" =~ ^[0-9]{1,5}$ ]]; then
  die "Application port must be numeric: ${APP_PORT}"
fi

APP_PORT="$((10#${APP_PORT}))"
if ((APP_PORT < 1 || APP_PORT > 65535 || APP_PORT == 22)); then
  die "Application port is outside the allowed range or uses administrative port 22."
fi

if [[ -z "${TARGET_HOST}" ]]; then
  TARGET_HOST="$(
    jq -r '
      [.PublicIpAddress, .PublicDnsName, .PrivateIpAddress]
      | map(select(type == "string" and length > 0))
      | first // empty
    ' <<<"${INSTANCE_JSON}"
  )"
fi

if [[ -z "${TARGET_HOST}" ]]; then
  die "The instance has no reachable address. Set TARGET_HOST to an address reachable from this runner."
fi

if [[ ! "${TARGET_HOST}" =~ ^[A-Za-z0-9][A-Za-z0-9.:-]*$ ]]; then
  die "TARGET_HOST contains unsupported characters: ${TARGET_HOST}"
fi

log "Checking TCP connectivity to ${TARGET_HOST}:${APP_PORT}"
if nc -z -w "${TCP_TIMEOUT_SECONDS}" "${TARGET_HOST}" "${APP_PORT}" >/dev/null 2>&1; then
  log "TCP connection succeeded for ${TARGET_HOST}:${APP_PORT}"
else
  die "Could not establish a TCP connection to ${TARGET_HOST}:${APP_PORT}. Check ingress CIDRs, routing and the application listener."
fi

log "Health check completed successfully for instance ${INSTANCE_ID}"