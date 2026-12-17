FROM eceasy/cli-proxy-api:latest@sha256:7cda7d890f8b72c0502779ebb51579940075baeec4de7aeae5d4458a6c6d2402

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
