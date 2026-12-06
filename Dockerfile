FROM eceasy/cli-proxy-api:latest@sha256:10db1f4b32dcdbfa1b341a5b3b80260abee71be1b42b3cf10eb846984e08ba7c

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
