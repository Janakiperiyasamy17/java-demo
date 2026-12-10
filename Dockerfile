
# Stage 1: Build Java application
FROM maven:3.9.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package

# Stage 2: Run Java application
FROM amazoncorretto:17

WORKDIR /app

COPY --from=build /app/target/java-demo-1.0.jar app.jar

CMD ["java", "-jar", "app.jar"]
