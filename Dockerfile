FROM eceasy/cli-proxy-api:latest@sha256:647e57c4922bcb734444d6f384241ef2d58e4efef8d0876106dd2b9332033c91

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
