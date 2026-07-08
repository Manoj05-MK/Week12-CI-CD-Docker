FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY target/Week12-CI-CD-Docker-1.0.jar app.jar

ENTRYPOINT ["java","-jar","app.jar"]
