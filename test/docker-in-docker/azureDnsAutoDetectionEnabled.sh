#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Definition specific tests
check "azure dns auto detection is enabled in init script" grep "AZURE_DNS_AUTO_DETECTION=true" /usr/local/share/docker-init.sh

# Report result
reportResults