#!/bin/bash

docker_status=$(systemctl is-enabled docker)

if [[ $docker_status = "disabled" ]]; then
    echo "Docker service is disabled"
    systemctl enable docker
fi

declare -A network_settings=(
    ["hq-srv-net"]="192.168.100.0/26",
    ["hq-cli-net"]="192.168.200.0/28",
    ["br-srv-net"]="10.10.20.0/27",
    ["mgmt-net"]="10.255.255.255/29"
    )

for network_name in ${!network_settings[@]}; do
    # echo "IP:${network_settings[${network_name}]} Network: $network_name"
    docker network create \
        --drive=bridge \
        ---subnet=${network_settings[${network_name}]} \
        ${network_name}
done


