FROM mcr.microsoft.com/devcontainers/base:debian

# Simulate a host where the iptables-legacy nat backend is unavailable
# (the Ubuntu 26.04 regression in #1235): make `modprobe iptable_nat`
# fail from inside the container by redirecting it to /bin/false.
# The docker-in-docker feature should detect this and select iptables-nft
# instead of iptables-legacy, avoiding the dockerd "Table `nat': Table
# does not exist" startup failure.
RUN mkdir -p /etc/modprobe.d \
    && echo 'install iptable_nat /bin/false' > /etc/modprobe.d/disable-iptable_nat.conf
