FROM eceasy/cli-proxy-api:latest@sha256:e3f99bc030c78a8300dfa2ec0e408a3c7afd8e4d94ab8c0ee7f0012802089663

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
