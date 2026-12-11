FROM eceasy/cli-proxy-api:latest@sha256:b23a07518286c1a4fbe4cba2277a29447926b8f1cf8cf7afd8aab20fb928b2c3

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
