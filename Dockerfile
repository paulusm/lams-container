 FROM ubuntu:focal

 # install openjdk-11-jdk-headless and fontconfig
RUN apt-get update && apt-get install -y openjdk-11-jdk-headless fontconfig wget ant && apt-get clean;

RUN wget https://download.jboss.org/wildfly/14.0.1.Final/wildfly-14.0.1.Final.tar.gz && \
    mkdir -p /opt/lams && \
    mv wildfly-14.0.1.Final.tar.gz /opt/lams && \
    cd /opt/lams && \
    tar xvzf wildfly-14.0.1.Final.tar.gz && \
    mv wildfly-14.0.1.Final wildfly-14.0 

RUN wget https://github.com/sass/dart-sass/releases/download/1.93.2/dart-sass-1.93.2-linux-x64.tar.gz && \
    tar -xvzf dart-sass-1.93.2-linux-x64.tar.gz && \
    mv dart-sass /usr/local/bin && \
    rm dart-sass-1.93.2-linux-x64.tar.gz

ADD . opt/lams

EXPOSE 8080
EXPOSE 9990

CMD ["/opt/lams/wildfly-14.0/bin/standalone.sh", "-b", "0.0.0.0"]