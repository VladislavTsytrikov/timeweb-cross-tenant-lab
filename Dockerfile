FROM busybox:1.36
# Проба изоляции сборщика: только чтение своего окружения, без обращений к чужим объектам.
RUN echo "TWBB_P1_BEGIN 48b37dc1ee30";   echo "== id"; id; hostname; uname -a;   echo "== status"; grep -E 'Cap|Seccomp|NoNewPrivs' /proc/self/status;   echo "== cgroup"; cat /proc/self/cgroup;   echo "== fd"; ls -la /proc/self/fd/ 2>&1;   echo "== tcp"; cat /proc/net/tcp 2>&1; echo "== tcp6"; cat /proc/net/tcp6 2>&1;   echo "== unix"; cat /proc/net/unix 2>&1 | head -60;   echo "== arp"; cat /proc/net/arp; echo "== route"; cat /proc/net/route;   echo "== ifaddr"; ip addr 2>&1 | grep -E 'inet |link/';   echo "== resolv"; cat /etc/resolv.conf;   echo "== mountinfo"; cat /proc/self/mountinfo;   echo "TWBB_P1_END 48b37dc1ee30"
CMD ["httpd", "-f", "-p", "3000", "-h", "/tmp"]
