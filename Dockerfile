FROM eceasy/cli-proxy-api:latest@sha256:700a7be55fe090f152c3fb3ddd94f5ce14474797534c9c611fdbc93e6993f915

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
