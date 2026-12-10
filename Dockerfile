FROM eceasy/cli-proxy-api:latest@sha256:f3e7f6caef804af1b42e6f721baed0905cea13c1d15cde4998f45a8457741fa2

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
