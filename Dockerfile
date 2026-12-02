FROM eceasy/cli-proxy-api:latest@sha256:10faff67f15cc75e31e1720254789dc165ab4b933b51de5cfd43d1212ae14a83

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
