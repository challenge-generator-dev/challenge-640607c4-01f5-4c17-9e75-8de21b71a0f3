#!/usr/bin/env bash
# Ejecuta las validaciones que no requieren estado remoto ni credenciales de AWS.
# TFLint y Checkov deben estar instalados; el script se detiene ante el primer fallo.

set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TF_DIR="${TF_DIR:-${REPO_ROOT}}"

export TF_IN_AUTOMATION=1
export TF_INPUT=0
export CHECKPOINT_DISABLE=1
export AWS_EC2_METADATA_DISABLED=true

log() {
  printf '[validate] %s\n' "$*"
}

die() {
  printf '[validate] ERROR: %s\n' "$*" >&2
  exit 1
}

trap 'printf "[validate] ERROR: command failed near line %s.\n" "${LINENO}" >&2' ERR

require_command() {
  command -v "$1" >/dev/null 2>&1 ||
    die "Required command '$1' was not found. Install Terraform, TFLint and Checkov before running this script."
}

for command_name in terraform tflint checkov; do
  require_command "${command_name}"
done

log "Checking Terraform formatting in ${TF_DIR}"
terraform -chdir="${TF_DIR}" fmt -check -recursive -diff

# El backend se omite deliberadamente para que la validacion no dependa de S3,
# DynamoDB, perfiles locales ni variables de credenciales del proveedor AWS.
log "Initializing providers and modules without configuring a backend"
terraform -chdir="${TF_DIR}" init -backend=false -input=false -no-color

log "Validating Terraform configuration and provider schemas"
terraform -chdir="${TF_DIR}" validate -no-color

log "Running TFLint over the root module and its child modules"
(
  cd "${TF_DIR}"
  if [[ -f .tflint.hcl || -f .tflint.json ]]; then
    tflint --init
  fi
  tflint --recursive --format=compact --minimum-failure-severity=warning
)

log "Running Checkov static analysis for Terraform"
(
  cd "${TF_DIR}"
  checkov \
    --directory . \
    --framework terraform \
    --quiet \
    --compact \
    --skip-path .terraform \
    --skip-path .git
)

log "Formatting, initialization, validation and static analysis completed successfully"