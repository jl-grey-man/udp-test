FROM alpine:3.20
RUN apk add --no-cache iperf3
EXPOSE 17261/udp
CMD ["iperf3", "-s", "-p", "17261"]
