FROM eceasy/cli-proxy-api:latest@sha256:00fd104c159bf7b83825dce2256a39121eecc407088df3819a332b92a86562db

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
