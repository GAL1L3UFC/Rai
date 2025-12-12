FROM alpine:latest

RUN apk add --no-cache wget tar

ENV FRP_VERSION=0.65.0

RUN wget https://github.com/fatedier/frp/releases/download/v${FRP_VERSION}/frp_${FRP_VERSION}_linux_amd64.tar.gz &&     tar -xzf frp_${FRP_VERSION}_linux_amd64.tar.gz &&     mv frp_${FRP_VERSION}_linux_amd64 /frp &&     rm frp_${FRP_VERSION}_linux_amd64.tar.gz

WORKDIR /frp

COPY frps.ini /frp/frps.ini

EXPOSE 7000
EXPOSE 7500

CMD ["./frps", "-c", "frps.ini"]