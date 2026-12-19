FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y qemu-system-x86

CMD ["sh", "-c", "echo '=== CPU ==='; lscpu; echo '=== KVM ==='; ls -l /dev/kvm || true; echo '=== QEMU ==='; qemu-system-x86_64 --version; sleep infinity"]
