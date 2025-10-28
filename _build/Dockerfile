FROM quay.io/centos-bootc/centos-bootc:stream9

ADD ./usr/bin/* /usr/bin/
ADD ./etc/containers/systemd/* /etc/containers/systemd/
ADD ./etc/issue /etc/issue
ADD ./etc/systemd/system/* /etc/systemd/system/
ADD ./etc/sudoers.d/wheel-passwordless-sudo /etc/sudoers.d/wheel-passwordless-sudo

RUN <<PULL
/usr/bin/embed_image.sh docker.io/technitium/dns-server@sha256:62a4e0d0e8b0d73d0d46a0c4eeb6a628610440f2fe3f1566217fe2cf4fba1bed
PULL

RUN dnf install -y cockpit

RUN systemctl enable podman-auto-update.timer 
RUN systemctl enable enable-cockpit.service
