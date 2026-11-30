FROM cgr.dev/chainguard/static:latest@sha256:599c3cd7597b84aa149c4282beecc8c6d4e1cb5c95dc8d982e70cd0a2a9147a2
ARG TARGETPLATFORM
ENV ONMS_GRPC_ADDRESS=":8080" ONMS_GRPC_METRICS_ADDRESS=":8081"
EXPOSE 8080
ENTRYPOINT [ "/usr/bin/onms-grpc-receiver", "spog" ]
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 CMD [ "/usr/bin/onms-grpc-receiver", "healthcheck" ]
COPY $TARGETPLATFORM/onms-grpc-receiver /usr/bin/
USER 65532
