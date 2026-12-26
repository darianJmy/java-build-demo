FROM crpi-1e7mqh02v9umqwhs.cn-hangzhou.personal.cr.aliyuncs.com/platform-snapshot/maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn -B package

FROM crpi-1e7mqh02v9umqwhs.cn-hangzhou.personal.cr.aliyuncs.com/platform-snapshot/eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /build/target/hello-http.jar app.jar
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
