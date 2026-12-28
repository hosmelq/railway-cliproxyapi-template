FROM eceasy/cli-proxy-api:latest@sha256:bef084e426506b68c83b295e4973d368768173a20d14b8a7b8e2339d1cc6d93a

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
