# Stage 1: Build
FROM golang:1.26-alpine AS builder

WORKDIR /app

# Optimize layer caching
COPY go.mod go.sum ./
RUN go mod download

COPY . .

# Build static binary
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o hello-app .

# Stage 2: Runtime
FROM gcr.io/distroless/static:nonroot
WORKDIR /app
COPY --from=builder /app/hello-app /app/

EXPOSE 8080
USER nonroot:nonroot

ENTRYPOINT ["/app/hello-app"]
