FROM eceasy/cli-proxy-api:latest@sha256:e82783f73cfa5032d0b8f6c028117574b2d1c2ddca22b3f00aff41708d3e03ac

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
