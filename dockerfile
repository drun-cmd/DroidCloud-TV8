FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y qemu-system-x86 python3 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN echo '<h1>DroidCloud TV 8</h1><p>Server is running!</p>' > index.html

EXPOSE 10000

CMD ["python3", "-m", "http.server", "10000", "--bind", "0.0.0.0"]
