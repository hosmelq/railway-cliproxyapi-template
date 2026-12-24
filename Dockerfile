FROM eceasy/cli-proxy-api:latest@sha256:d071d69cdb0d59431d70557c028dafd67880b8749c033f3a95d999af8108975f

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
