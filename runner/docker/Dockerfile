# Docker daemon of one workspace. Runs privileged, therefore only inside a rootless daemon (see runner/src/manager.mjs).
FROM docker:29.10.1-dind
RUN apk add --no-cache coreutils socat
COPY devhub-dockerd.sh /usr/local/bin/devhub-dockerd.sh
RUN chmod 0755 /usr/local/bin/devhub-dockerd.sh
ENTRYPOINT ["devhub-dockerd.sh"]
CMD []
