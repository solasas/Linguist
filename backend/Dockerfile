# syntax=docker/dockerfile:1
# Production image for the Spring Boot API: multi-stage build, Spring Boot layered jar, non-root user.
#   docker build -t linguist-backend backend
#   docker run -p 8080:8080 --env-file backend.env linguist-backend   (variables: see DEPLOY.md)

# --- build: compile and split the jar into layers (dependencies change less often than our code)
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build
COPY pom.xml .
RUN mvn -q -B dependency:go-offline
COPY src ./src
RUN mvn -q -B -DskipTests package \
 && cp target/linguist-backend-*.jar app.jar \
 && java -Djarmode=tools -jar app.jar extract --layers --launcher --destination extracted

# --- run: JRE only, one layer per jar layer, no root
FROM eclipse-temurin:21-jre
RUN groupadd --system linguist && useradd --system --gid linguist --no-create-home --shell /usr/sbin/nologin linguist
WORKDIR /app
COPY --from=build /build/extracted/dependencies/ ./
COPY --from=build /build/extracted/spring-boot-loader/ ./
COPY --from=build /build/extracted/snapshot-dependencies/ ./
COPY --from=build /build/extracted/application/ ./
USER linguist
ENV SPRING_PROFILES_ACTIVE=prod \
    JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75 -XX:+ExitOnOutOfMemoryError"
EXPOSE 8080
ENTRYPOINT ["java", "org.springframework.boot.loader.launch.JarLauncher"]
