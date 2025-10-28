# bootc demo
This is a basic example of how to put together a custom appliance image using bootc, podman quadlet, systemd oneshot services, /etc/issue, and embedded container images.

# Building

QCOW (for KVM/QEMU):
```
./build-qcow.sh 
```

ISO (for bare metal installation):
```
./build-iso.sh 
```
