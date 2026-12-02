#!/usr/bin/env bash

set -euo pipefail

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT

cd "$TEMP_DIR"

sudo apt-get update
sudo apt-get install -y curl unzip ca-certificates

if ! aws --version 2>&1 | grep -q '^aws-cli/2\.'; then
    curl -fsSLo awscliv2.zip \
        https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip

    unzip -q awscliv2.zip
    sudo ./aws/install --update
fi

if ! command -v aws-emulator >/dev/null 2>&1; then
    curl -fsSLo aws-emulator.deb \
        https://downloads.aws.com/aws-emulator/packages/aws-emulator/LTS/latest/aws-emulator_amd64.deb

    sudo apt-get install -y ./aws-emulator.deb
fi

aws --version
aws-emulator --version
