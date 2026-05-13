FROM registry.fedoraproject.org/fedora-minimal:44

RUN microdnf -y install \
        https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-44.noarch.rpm \
    && microdnf -y install xmms2 \
    && microdnf clean all

RUN useradd -m -u 1000 xmms2
USER xmms2
WORKDIR /home/xmms2

ENV XDG_RUNTIME_DIR=/tmp/runtime-xmms2
RUN mkdir -p /tmp/runtime-xmms2 && chmod 700 /tmp/runtime-xmms2

EXPOSE 9667

CMD ["xmms2d", \
     "-o", "pulse", \
     "-i", "tcp://0.0.0.0:9667", \
     "-i", "unix:///tmp/runtime-xmms2/xmms-ipc"]
