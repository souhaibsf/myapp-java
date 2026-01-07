FROM maven:3.9.6-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY mvnw .
COPY .mvn .mvn

RUN mvn dependency:go-offline


COPY src ./src


RUN mvn clean package -DskipTests



FROM openjdk:8-jdk-alpine AS runtime

WORKDIR /app


COPY --from=build /app/target/*.jar app.jar



EXPOSE 2222

CMD ["java", "-jar", "app.jar"]

