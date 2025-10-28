#!/bin/env bash
mkdir output
sudo podman build -t quay.io/che/net-appliance -f ./_build/Dockerfile ./_build
sudo podman run \
    --rm \
    -it \
    --privileged \
    --pull=newer \
    --security-opt label=type:unconfined_t \
    -v ./config-iso.toml:/config.toml:ro \
    -v ./output:/output \
    -v /var/lib/containers/storage:/var/lib/containers/storage \
    quay.io/centos-bootc/bootc-image-builder:latest \
    --type anaconda-iso \
    --use-librepo=True \
    quay.io/che/net-appliance
