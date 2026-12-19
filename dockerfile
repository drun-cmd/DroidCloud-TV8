FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y qemu-system-x86 python3 procps && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN echo '<h1>DroidCloud TV 8</h1><p>Server is running!</p>' > index.html

EXPOSE 10000

CMD ["sh", "-c", "echo '=== CPU ==='; lscpu | grep -E 'CPU\\(s\\)|Model name'; echo '=== RAM ==='; free -h; echo '=== MEMORY LIMIT ==='; cat /sys/fs/cgroup/memory.max 2>/dev/null || cat /sys/fs/cgroup/memory/memory.limit_in_bytes 2>/dev/null; echo '=== CPU LIMIT ==='; cat /sys/fs/cgroup/cpu.max 2>/dev/null || true; echo '=== KVM ==='; ls -l /dev/kvm || true; python3 -m http.server 10000 --bind 0.0.0.0"]
