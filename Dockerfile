FROM eceasy/cli-proxy-api:latest@sha256:27cdb192e540f4886da2835cdb13c308f64e2f5b01e5b168a7c0cfbd4482c8aa

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
