#!/bin/bash

set -e

# Optional: Import test library
source dev-container-features-test-lib

# Sanity check: the simulated environment really does block iptable_nat,
# so install.sh's `modprobe iptable_nat` probe must have failed during build.
check "modprobe iptable_nat blocked" bash -c "! sudo modprobe iptable_nat 2>/dev/null"

# Feature should have fallen back to the nft backend.
check "iptables works" sudo iptables -L
check "iptables uses nf_tables" bash -c "iptables --version | grep nf_tables"

# Regression check for #1235: dockerd must start cleanly when legacy NAT
# is unavailable on the host (e.g. Ubuntu 26.04).
check "version" docker  --version
check "docker-ps" bash -c "docker ps"
check "log-exists" bash -c "ls /tmp/dockerd.log"
check "log-for-completion" bash -c "cat /tmp/dockerd.log | grep 'Daemon has completed initialization'"
check "log-contents" bash -c "cat /tmp/dockerd.log | grep 'API listen on /var/run/docker.sock'"

# Report result
reportResults
