FROM golang:latest AS builder

WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o hello-app

FROM alpine
WORKDIR /app
COPY --from=builder /app/hello-app /app/

ENTRYPOINT ["/app/hello-app"]