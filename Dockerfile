FROM eceasy/cli-proxy-api:latest@sha256:b34fa1e681b027bf58f177e16043fcb6909d895c01cabe10ff70786ce2e4dfd2

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
