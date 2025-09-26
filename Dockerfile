#stage 1
FROM maven:3.9.11-eclipse-temurin-21 AS builder
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

#stage 2 run java jar
FROM eclipse-temurin:21-jre-alpine
RUN addgroup -g 1600 app && \
    adduser -u 1600 -G app -s /bin/sh -D app
USER app
WORKDIR /app
COPY --from=builder /app/target/demo-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
#ENTRYPOINT   ["sh", "-c", "wait-for-it.sh mysql:3306 -- java -jar app.jar"]
ENTRYPOINT   ["java", "-jar", "/app/app.jar"]
