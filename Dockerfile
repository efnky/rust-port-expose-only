# Port sinyali yalnız EXPOSE 3000'den (zincirin ilk halkası)
FROM rust:1.83-bookworm AS builder
WORKDIR /src
COPY . .
RUN cargo build --release

FROM debian:bookworm-slim
COPY --from=builder /src/target/release/rust-port-expose-only /app
EXPOSE 3000
CMD ["/app"]
