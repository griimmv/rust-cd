ARG BINARY_NAME

FROM rust:slim-bookworm AS builder
ARG BINARY_NAME
WORKDIR /app
COPY . .
RUN cargo build --release --locked

FROM debian:bookworm-slim
ARG BINARY_NAME
RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/* && \
    addgroup --system app && adduser --system --ingroup app app
WORKDIR /app
RUN mkdir -p /app/data && chown -R app:app /app
COPY --from=builder --chown=app:app /app/target/release/${BINARY_NAME} /usr/local/bin/${BINARY_NAME}
USER app
EXPOSE 8080
ENTRYPOINT ["/${BINARY_NAME}"]
