
FROM eclipse-temurin:21-jre

WORKDIR /app

COPY target/classes ./classes

CMD ["java", "-cp", "classes", "com.example.App"]
