# First stage: Build the JAR
FROM maven:3.9.6-eclipse-temurin-21 AS builder

WORKDIR /app

# Copy all files and build
COPY . .
RUN mvn clean package -DskipTests

# Second stage: Run the app
FROM eclipse-temurin:21-jdk-jammy

WORKDIR /app

# Copy JAR from builder stage
COPY --from=builder /app/target/*.jar app.jar

# Expose the default port
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]