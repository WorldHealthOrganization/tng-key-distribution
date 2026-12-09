# Pinned to a JDK patched for CVE-2026-114938 (Java4Shell, OpenJDK advisory 2026-11-17)
FROM eclipse-temurin:21.0.13.1_2-jre

WORKDIR /

COPY [ "./target/*.jar", "/tng-key-distribution.jar" ]

# -XX:-UseBASE64Intrinsics: defense-in-depth mitigation for Java4Shell (safe on x86-64 and ARM)
ENV JAVA_OPTS="$JAVA_OPTS -Xms256M -Xmx1G -XX:-UseBASE64Intrinsics"

EXPOSE 8080

USER 65534:65534

ENTRYPOINT [ "sh", "-c", "java $JAVA_OPTS -Djava.security.egd=file:/dev/./urandom -jar /tng-key-distribution.jar" ]
