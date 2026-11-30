# Railway Free: el WAR ya viene compilado en deploy/carwash.war (no se compila Maven aquí).
FROM tomcat:10.1-jdk21-temurin AS tomcat-server
RUN rm -rf /usr/local/tomcat/webapps/*

# La imagen tomcat trae libjvm.so en 0 bytes: se usa un JDK bueno y solo se copia el server.
FROM eclipse-temurin:21-jdk-jammy

ENV CATALINA_HOME=/usr/local/tomcat \
    JAVA_HOME=/opt/java/openjdk \
    CATALINA_OPTS="-Xms64m -Xmx256m -XX:+UseSerialGC -Djava.awt.headless=true -Dfile.encoding=UTF-8" \
    DB_POOL_SIZE=3 \
    DB_SSLMODE=require \
    UPLOAD_DIR=/tmp/washcontrol-uploads

COPY --from=tomcat-server /usr/local/tomcat /usr/local/tomcat
RUN rm -rf /usr/local/tomcat/webapps/* \
 && mkdir -p /usr/local/tomcat/webapps /opt/carwash/lib /opt/carwash/init

COPY deploy/carwash.war /usr/local/tomcat/webapps/ROOT.war
RUN cd /opt/carwash/lib \
 && jar xf /usr/local/tomcat/webapps/ROOT.war WEB-INF/lib/postgresql-42.7.4.jar \
 && mv WEB-INF/lib/postgresql-42.7.4.jar postgresql.jar \
 && rm -rf WEB-INF

COPY database/postgres/01-init.sql /opt/carwash/01-init.sql
COPY tools/railway/DbInit.java /opt/carwash/init/DbInit.java
COPY tools/railway/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN javac -cp /opt/carwash/lib/postgresql.jar -d /opt/carwash/init /opt/carwash/init/DbInit.java \
 && chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
