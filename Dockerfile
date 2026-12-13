
# ==========================================
# STAGE 1 - BUILD
# ==========================================
FROM registry.access.redhat.com/ubi9/openjdk-25:1.24 AS builder

ENV LANGUAGE='en_US:en'

WORKDIR /workspace

COPY --chown=185:0 . .

USER 0

RUN chown -R 185:0 /workspace \
    && chmod -R g+rwX /workspace

USER 185

RUN ./gradlew build --no-daemon


# ==========================================
# STAGE 2 - RUNTIME
# ==========================================
FROM registry.access.redhat.com/ubi9/openjdk-25-runtime:1.24

ENV LANGUAGE='en_US:en'

COPY --from=builder --chown=185:0 /workspace/build/quarkus-app/lib/ /deployments/lib/
COPY --from=builder --chown=185:0 /workspace/build/quarkus-app/*.jar /deployments/
COPY --from=builder --chown=185:0 /workspace/build/quarkus-app/app/ /deployments/app/
COPY --from=builder --chown=185:0 /workspace/build/quarkus-app/quarkus/ /deployments/quarkus/

EXPOSE 8080

USER 185

ENV JAVA_OPTS_APPEND="-Dquarkus.http.host=0.0.0.0 -Djava.util.logging.manager=org.jboss.logmanager.LogManager"
ENV JAVA_APP_JAR="/deployments/quarkus-run.jar"

ENTRYPOINT ["/opt/jboss/container/java/run/run-java.sh"]
