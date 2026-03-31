FROM golang:1.21
WORKDIR /app
COPY . .
RUN go mod download && go build -o payout_worker .
CMD ["/app/payout_worker"]