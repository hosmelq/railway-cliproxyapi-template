FROM eceasy/cli-proxy-api:latest@sha256:070b9b60b93edfb691a80b00335fda5822afd08e99cff5c26bdc36640d745f41

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
