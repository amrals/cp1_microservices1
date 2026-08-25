FROM maven:3.9.8-eclipse-temurin-17-alpine AS build

WORKDIR /opt/app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests \
    && mv target/*.jar target/app.jar


FROM eclipse-temurin:17-alpine-3.23

WORKDIR /opt/app

COPY --from=build /opt/app/target/app.jar ./app.jar

ENV SPRING_PROFILES_ACTIVE=prd

EXPOSE 8080

ENTRYPOINT ["sh", "-c", "java -Dspring.profiles.active=${SPRING_PROFILES_ACTIVE} -jar app.jar"]
