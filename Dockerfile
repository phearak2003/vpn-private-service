FROM tailscale/tailscale:v1.78.1

# We need these for networking setup
RUN apk add --no-cache ca-certificates iptables iproute2

ENV TS_STATE_DIR=/var/lib/tailscale
ENV TS_USERSPACE=false

# 10.0.0.0/8 covers all Render internal IPs
ENV TS_ROUTES=10.0.0.0/8

CMD ["/bin/sh", "-lc", "\
  mkdir -p ${TS_STATE_DIR} && \
  tailscaled --state=${TS_STATE_DIR}/tailscaled.state --tun=userspace-networking --socks5-server=localhost:1055 & \
  sleep 2 && \
  tailscale up --authkey=${TS_AUTHKEY} --advertise-routes=${TS_ROUTES} --accept-dns=false ${TS_EXTRA_ARGS} && \
  wait" \
]
