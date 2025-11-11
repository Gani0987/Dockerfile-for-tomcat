FROM ubuntu:22.04
RUN apt-get update -y
RUN apt-get install -y openjdk-17-jdk wget tar
RUN mkdir /opt/tomcat
WORKDIR /opt/tomcat
RUN wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.112/bin/apache-tomcat-9.0.112.tar.gz
RUN tar -xvzf apache-tomcat-9.0.112.tar.gz
RUN mv  apache-tomcat-9.0.112/* /opt/tomcat
EXPOSE 8080
CMD ["/opt/tomcat/bin/catalina.sh", "run"]


