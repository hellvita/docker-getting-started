# ** Stage 1: Build Environment ** #
FROM eclipse-temurin:21.0.8_9-jdk-jammy AS builder

WORKDIR /opt/app

COPY .mvn/ .mvn
COPY mvnw pom.xml ./

RUN ./mvnw dependency:go-offline

COPY src ./src

RUN ./mvnw clean install

# ** Stage 2: Runtime environment ** #
FROM eclipse-temurin:21.0.8_9-jre-jammy AS final

WORKDIR /opt/app

EXPOSE 8081

COPY --from=builder /opt/app/target/*.jar /opt/app/*.jar

ENTRYPOINT ["java", "-jar", "/opt/app/*.jar"]