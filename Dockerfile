FROM eceasy/cli-proxy-api:latest@sha256:7e521c1d92b2977c890dc073d81cdeff568d739ea65d89eaec64e9e121b9062e

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
