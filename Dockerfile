# ---- Step 1: Build with Maven 3.9.4 and Java 25 ----
FROM maven:3.9.4-eclipse-temurin-25 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# ---- Step 2: Run with Java 25 ----
FROM eclipse-temurin:25
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]