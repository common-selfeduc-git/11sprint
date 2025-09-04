FROM golang:1.22

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY *.go *.db ./

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /myapp

CMD ["/my_app"]



FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/tracker ./tracker

COPY --from=builder /app/tracker.db ./

RUN apk add --no-cache sqlite

CMD ["./tracker"]
