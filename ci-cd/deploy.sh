#!/bin/bash

set -e

cd terraform/environments/dev

terraform plan -var-file=dev.tfvars