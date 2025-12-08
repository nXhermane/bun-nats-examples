FROM nats:latest

EXPOSE 4222 8222 

ENTRYPOINT ["nats-server"]

CMD []