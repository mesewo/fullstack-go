# # FROM  golang:1.16-alpine3.13
# # FROM golang:1.22-alpine3.19
# FROM golang:1.23-alpine

# WORKDIR /app

# COPY . . 

# # Download and install the dependencies:

# RUN go get -d -v ./...

# # Build the go app
# RUN go build -o api .

# EXPOSE 8000

# CMD [ "./api" ]

# backend/go.dockerfile

# Build stage
FROM golang:1.23-alpine AS builder
WORKDIR /app

# Copy go mod files first for better caching
COPY go.mod go.sum ./
RUN go mod download

# Copy source code
COPY . .

# Build the binary
RUN go build -o api .

# Final runtime stage (smaller image)
FROM alpine:latest
WORKDIR /app

# Copy the binary from builder
COPY --from=builder /app/api .

# Expose port
EXPOSE 8000

# Run
CMD ["./api"]