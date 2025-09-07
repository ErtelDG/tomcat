FROM tomcat:9.0.109-jdk11-temurin-noble

# Standard-Webapps entfernen (optional, um ROOT sauber zu halten)
RUN rm -rf /usr/local/tomcat/webapps/*

# Eigene WAR-Datei hinzufügen
COPY ./webapps/sample.war /usr/local/tomcat/webapps/ROOT.war
COPY ./webapps/api/index.html /usr/local/tomcat/webapps/api/index.html
# Eigene Tomcat-Konfigurationen hinzufügen
COPY ./conf/ /usr/local/tomcat/conf/

# Falls du nur bestimmte Dateien überschreiben willst:
# COPY ./conf/server.xml /usr/local/tomcat/conf/server.xml
# COPY ./conf/context.xml /usr/local/tomcat/conf/context.xml

EXPOSE 8080
