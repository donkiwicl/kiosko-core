# Despliegue del Sistema Kiosko en Docker Desktop

Este documento detalla los pasos para levantar la infraestructura completa del Kiosko utilizando Docker Compose. La arquitectura implementa el patrón **"Base de datos por Microservicio"** de forma eficiente: se utiliza un único servidor MySQL (para no saturar la memoria RAM local) que contiene múltiples bases de datos lógicas aisladas (`kiosko_ventas`, `kiosko_inventario`, etc.).

## 1. Requisitos Previos
- **Docker Desktop** instalado y en ejecución.
- **Java 21** instalado localmente.
- **Maven** instalado localmente (para compilar los JARs).

## 2. Compilar los Microservicios
Antes de construir las imágenes Docker, es necesario compilar el código de cada microservicio para generar sus respectivos archivos `.jar`.
Abre una terminal en la raíz del proyecto (`kiosko-core`) y ejecuta:
```bash
mvn clean install -DskipTests
```
*Esto recorrerá todos los submódulos y generará los archivos `target/*.jar` que los Dockerfiles necesitan.*

## 3. Levantar la Infraestructura y Base de Datos
Es recomendable levantar primero la base de datos y Eureka para asegurar que los microservicios se conecten correctamente desde el inicio:
```bash
docker-compose up -d mysql-server eureka-server
```

Puedes revisar los logs para confirmar que MySQL inicializó todas las bases de datos correctamente:
```bash
docker-compose logs -f mysql-server
```

## 4. Levantar los Microservicios y Gateway
Una vez que `eureka-server` y `mysql-server` estén funcionando de manera estable (Eureka suele demorar unos 10 segundos en estar listo), levanta el resto del entorno:
```bash
docker-compose up -d --build
```
El parámetro `--build` obligará a Docker a construir las imágenes utilizando los archivos `Dockerfile` basados en `eclipse-temurin:21-jdk-alpine` creados en cada directorio.

## 5. Verificación
- Abre tu navegador en [http://localhost:8761](http://localhost:8761). Deberías ver el panel de **Eureka** mostrando todos los microservicios registrados bajo la sección "Instances currently registered with Eureka".
- Puedes monitorear cualquier microservicio individual usando los logs:
```bash
docker-compose logs -f ventas
docker-compose logs -f inventario
```

## 6. Apagar el entorno
Para detener todo sin perder los datos de la base de datos:
```bash
docker-compose down
```
Para detener todo y **borrar** los datos de la base de datos (borra los volúmenes):
```bash
docker-compose down -v
```

### Nota Importante sobre las Variables de Entorno
Spring Boot sobreescribe automáticamente las configuraciones de los `application.yml` locales gracias a las variables de entorno inyectadas en el `docker-compose.yml` (ej. `SPRING_DATASOURCE_URL`, `EUREKA_CLIENT_SERVICEURL_DEFAULTZONE`). No es necesario modificar tu código fuente manualmente para que apunte a Docker.
