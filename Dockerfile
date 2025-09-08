FROM golang:1.22 AS builder

WORKDIR /src


COPY go.mod go.sum ./
RUN go mod download


COPY . .


ENV CGO_ENABLED=0
RUN go build -trimpath -ldflags="-s -w" -o /app/app .


FROM scratch

WORKDIR /app

COPY --from=builder /app/app /app/app


COPY tracker.db /app/tracker.db


ENTRYPOINT ["/app/app"]
