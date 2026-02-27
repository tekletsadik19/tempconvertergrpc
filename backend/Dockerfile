# ---------- Build stage ----------
FROM golang:1.22-alpine AS builder
 
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
 
COPY . .
# Build for linux/amd64 (GKE nodes)
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -ldflags="-s -w" -o server .
 
# ---------- Runtime stage ----------
FROM scratch
COPY --from=builder /app/server /server
EXPOSE 50051
ENTRYPOINT ["/server"]
