FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc libc6-dev libecpg-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY src/ src/

RUN mkdir -p build \
    && ecpg -o build/inventario.c src/inventario.pgc \
    && gcc -Wall -O2 -I/usr/include/postgresql -o build/inventario build/inventario.c -lecpg

CMD ["./build/inventario"]
