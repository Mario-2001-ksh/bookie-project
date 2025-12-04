#FROM eclipse-temurin:25-jre-alpine
#COPY target/bookie-0.0.1-SNAPSHOT.jar app.jar
#EXPOSE 3000
#ENTRYPOINT [ "java", "-jar", "/app.jar" ]

FROM maven:3-eclipse-temurin-25 AS builder 
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests
FROM eclipse-temurin:25-jre-focal AS runtime
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
