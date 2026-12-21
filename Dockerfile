FROM alpine:3.25.1

RUN apk add --no-cache ca-certificates

ARG TARGETARCH
COPY k8s-audit-metrics-linux-${TARGETARCH} /k8s-audit-metrics

ENTRYPOINT ["/k8s-audit-metrics"]
