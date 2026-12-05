FROM golang:1.24.1-alpine AS builder
WORKDIR /build
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o shopify_checker .

FROM alpine:3.19
WORKDIR /app
COPY --from=builder /build/shopify_checker .
EXPOSE 5000
CMD ["./shopify_checker"]
