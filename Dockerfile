FROM golang:1.25-alpine AS builder

WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /usr/local/bin/hello-world

FROM alpine:3.21

RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

COPY --from=builder /usr/local/bin/hello-world /usr/local/bin/hello-world

EXPOSE 8080
CMD ["/usr/local/bin/hello-world"]
