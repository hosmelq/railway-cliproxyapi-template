FROM eceasy/cli-proxy-api:latest@sha256:116e4cbd0acab81f61dc78bdcc30c703ebc0ec47cef584d574345d3a15e6b370

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
