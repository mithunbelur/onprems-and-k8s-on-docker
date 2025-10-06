FROM golang:1.21-alpine AS builder

WORKDIR /app
COPY . .

RUN go build -o server main.go

# Final image
FROM alpine:latest

# Install requested packages
RUN apk add --no-cache \
    bash \
    bash-completion \
    vim \
    curl \
    bind-tools \
    net-tools \
    sudo \
    tcpdump \
    iproute2 \
    iputils \
    net-snmp \
    net-snmp-tools

# Copy the built Go app
COPY --from=builder /app/server .
COPY --from=builder /app/snmpd.conf .
COPY --from=builder /app/start.sh .

# Expose HTTP and UDP ports
EXPOSE 8080 9090/udp

# Default command
CMD ["./start.sh"]
