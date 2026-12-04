FROM eceasy/cli-proxy-api:latest@sha256:8646253688f309d310008f5e8f259e1d2920fcbd27e55c9e3de1f5fcc98b9127

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
