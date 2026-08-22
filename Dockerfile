# syntax=docker/dockerfile:1.7
FROM eclipse-temurin:24-jre-noble@sha256:b416d02335e702b0403ff280de9475a3348e29382285969c9d4e17862ce632e7

RUN apt-get update \
    && apt-get install --only-upgrade --no-install-recommends -y openssl libssl3t64 \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 10001 app \
    && useradd --uid 10001 --gid app --no-create-home --shell /usr/sbin/nologin app \
    && mkdir -p /app \
    && chown app:app /app

WORKDIR /app
COPY --chown=app:app target/demo-*.jar app.jar

USER 10001:10001
EXPOSE 8000

ENV JAVA_TOOL_OPTIONS="-XX:+ExitOnOutOfMemoryError" \
    PORT=8000

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
