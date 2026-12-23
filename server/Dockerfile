FROM eclipse-temurin:25-jdk-noble AS build

WORKDIR /workspace

COPY . .
RUN chmod +x gradlew && ./gradlew --no-daemon bootJar

FROM eclipse-temurin:25-jre-noble

WORKDIR /app

COPY --from=build /workspace/build/libs/ilionx-pet-store-*.jar /app/app.jar

USER 10001:10001

EXPOSE 5173

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
