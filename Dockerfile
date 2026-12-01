FROM alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
RUN apk add --no-cache coreutils gcc libc-dev make nasm python3
WORKDIR /opt/test-runner
COPY bin/run.sh bin/
COPY process_results.py ./
COPY debug.mac ./
ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
