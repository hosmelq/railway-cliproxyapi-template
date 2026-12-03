FROM eceasy/cli-proxy-api:latest@sha256:45f5b4c230f05634ff96f6cf59dfd30b12a4d01254256339dbafeb64a35ae453

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
