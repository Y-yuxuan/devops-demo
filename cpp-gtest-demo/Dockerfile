FROM gcc:bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        cmake \
        libgtest-dev \
        make \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

RUN cmake -S . -B build \
    && cmake --build build -j"$(nproc)"

CMD ["ctest", "--test-dir", "build", "--output-on-failure"]
