# Usar imagen base de OpenJDK
FROM eclipse-temurin:17-jdk

# Metadata
LABEL maintainer="tu-email@ejemplo.com"
LABEL description="Restaurant Manager Application"
LABEL version="1.0"

# Crear directorio de trabajo
WORKDIR /app

# Copiar el archivo JAR compilado
COPY target/restaurant-manager-1.1.0.jar app.jar

# Exponer puerto (documentación)
EXPOSE 8080

# Variable de entorno
ENV JAVA_OPTS="-Xmx512m -Xms256m"

# Comando para ejecutar La aplicación
CMD ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]