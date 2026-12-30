FROM eceasy/cli-proxy-api:latest@sha256:46474397d01c8c1e982a252e4abda1def7bd07f4f342629dc9d8c4b9a71b1155

ENV PORT=8317

COPY config.initial.yaml /opt/railway/config.initial.yaml
COPY --chmod=755 start.sh /opt/railway/start.sh

ENTRYPOINT ["/bin/sh"]
CMD ["/opt/railway/start.sh"]
