FROM eceasy/cli-proxy-api:latest@sha256:0d70c7f81244a8a90e9a3925325f9cf26a3b420b76cecf3a65a9d52e80405057

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
