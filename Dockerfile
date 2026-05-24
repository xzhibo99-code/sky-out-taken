FROM maven:3.8-openjdk-8-slim AS build
WORKDIR /app
COPY pom.xml .
COPY sky-common ./sky-common
COPY sky-pojo ./sky-pojo
COPY sky-server ./sky-server
RUN mvn clean package -DskipTests -pl sky-server -am

FROM openjdk:8-jre-slim
WORKDIR /app
COPY --from=build /app/sky-server/target/sky-server-*.jar app.jar
EXPOSE 8080
CMD ["java", "-jar", "app.jar"]