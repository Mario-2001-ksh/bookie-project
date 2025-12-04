#FROM eclipse-temurin:25-jre-alpine
#COPY target/bookie-0.0.1-SNAPSHOT.jar app.jar
#EXPOSE 3000
#ENTRYPOINT [ "java", "-jar", "/app.jar" ]

FROM maven:3-eclipse-temurin-25 AS build
COPY . .
RUN mvn clean package -DskipTests
COPY --from=build /target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT [ "java", "-jar", "app.jar" ]
