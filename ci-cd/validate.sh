#!/bin/bash

set -e

cd terraform/environments/dev

terraform fmt -check
terraform init
terraform validate