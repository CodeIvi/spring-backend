FROM maven: 3.9-eclipse-temurin-21 as builder
WORKDIR /app

COPY src ./src
COPY pom.xml .

#En la imagen tenemos esta estructura tras la Copia
#/app
#/app/pom.xml
#/app/src/ (con todo el contenido de la carpeta del anfitrión/host)

RUN mvn -q -e -DskipTests package


FROM eclipse-eclipse-temurin: 21-jre-alpine
WORKDIR /app

COPY --from=builder /app/target/*.jar app-jar

EXPOSE 8080

ENTRYPOINT [ "java" , "-jar" , "app_jar" ]






