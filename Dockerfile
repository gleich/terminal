# syntax=docker/dockerfile:1
FROM golang:1.27.4 AS build

WORKDIR /src
COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o /bin/terminal ./cmd/terminal.go

FROM alpine:3.20.2

WORKDIR /

RUN apk update && apk add --no-cache ca-certificates=20261020-r0 tzdata=2026b-r0

COPY --from=build /bin/terminal /bin/terminal
COPY --from=build /src/website/build ./website/build

CMD ["/bin/terminal"]
