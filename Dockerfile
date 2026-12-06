FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
RUN apk add --no-cache wget && addgroup -S app && adduser -S app -G app
COPY --chown=app:app target/*.jar app.jar
USER app
EXPOSE 5000
HEALTHCHECK --interval=30s --timeout=3s --start-period=30s --retries=3 CMD wget -q --spider http://127.0.0.1:5000/actuator/health || exit 1
ENTRYPOINT ["java","-jar","/app/app.jar"]
