
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY target/my-first-project-1.0-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
