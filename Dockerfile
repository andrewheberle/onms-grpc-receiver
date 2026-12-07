FROM cgr.dev/chainguard/static:latest@sha256:218b3cb8fca3cd3a092905bf31228eaa4f1f9e5c3034ebfb3939e2661b2fec44
ARG TARGETPLATFORM
ENV ONMS_GRPC_ADDRESS=":8080" ONMS_GRPC_METRICS_ADDRESS=":8081"
EXPOSE 8080
ENTRYPOINT [ "/usr/bin/onms-grpc-receiver", "spog" ]
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 CMD [ "/usr/bin/onms-grpc-receiver", "healthcheck" ]
COPY $TARGETPLATFORM/onms-grpc-receiver /usr/bin/
USER 65532
