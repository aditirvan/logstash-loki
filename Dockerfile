FROM docker.elastic.co/logstash/logstash:9.1.0
RUN bin/logstash-plugin install logstash-output-loki
