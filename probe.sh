#!/bin/sh
# Проба окружения: только чтение своего контейнера/пода. Имена переменных окружения без значений.
echo "TWBB_PROBE_BEGIN $1"
echo "== id"; id; hostname; uname -a; date -u
echo "== status"; grep -E 'Cap|Seccomp|NoNewPrivs' /proc/self/status
echo "== cgroup"; cat /proc/self/cgroup
echo "== fd"; ls -la /proc/self/fd/ 2>&1
echo "== tcp"; cat /proc/net/tcp 2>&1
echo "== tcp6"; cat /proc/net/tcp6 2>&1
echo "== unix"; head -80 /proc/net/unix 2>&1
echo "== arp"; cat /proc/net/arp
echo "== route"; cat /proc/net/route
echo "== ifaddr"; ip addr 2>&1 | grep -E 'inet |link/|^[0-9]'
echo "== resolv"; cat /etc/resolv.conf
echo "== mountinfo"; cat /proc/self/mountinfo
echo "== envnames"; env | cut -d= -f1 | sort | tr '\n' ' '; echo
echo "TWBB_PROBE_END $1"
