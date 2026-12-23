FROM eceasy/cli-proxy-api:latest@sha256:cc04dd9b0833ab67d6648d460adf6d8d8258aba7f13f86bf28df6e20bfa81417

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
