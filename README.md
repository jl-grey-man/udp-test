# udp-test

iperf3 UDP server on port 17261 for testing whether Telenor (or other ISPs) drops/throttles UDP traffic to high game ports (e.g. Project Zomboid 17261).

## Deploy

```
fly launch --no-deploy --name udp-test-zomboid --region arn
fly deploy
```

## Test from client

```
iperf3 -c <fly-app>.fly.dev -u -p 17261 -b 10M -t 60
```

Compare packet loss with and without VPN to isolate ISP-side UDP filtering.
