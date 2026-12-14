FROM eceasy/cli-proxy-api:latest@sha256:986a2179688b868a63b9d064fa8c97aa65805fc4ae1aaa5dec3d9ee92b447e50

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
