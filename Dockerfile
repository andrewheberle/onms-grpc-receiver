FROM cgr.dev/chainguard/static:latest@sha256:9616212efb30553fb3426d2ce6dc82ff0c0199b209052683a76401331b654b80
ARG TARGETPLATFORM
ENV ONMS_GRPC_ADDRESS=":8080" ONMS_GRPC_METRICS_ADDRESS=":8081"
EXPOSE 8080
ENTRYPOINT [ "/usr/bin/onms-grpc-receiver", "spog" ]
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 CMD [ "/usr/bin/onms-grpc-receiver", "healthcheck" ]
COPY $TARGETPLATFORM/onms-grpc-receiver /usr/bin/
USER 65532
