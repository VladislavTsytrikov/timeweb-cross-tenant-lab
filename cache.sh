#!/bin/sh
# Проба кэш-маунта: свой уникальный id, только свой маркер. Чужие id не перечисляются.
R="$1"; ROLE="$2"
pod=$(grep -o 'kubelet/pods/[0-9a-f-]*' /proc/self/mountinfo | head -1 | cut -d/ -f3)
cmnt=$(grep ' /c ' /proc/self/mountinfo | awk '{print $4}')
echo "TWBB_CACHE $ROLE run=$R pod=$pod cache_src=$cmnt date=$(date -u +%H:%M:%S)"
if [ -f /c/canary ]; then echo "TWBB_CACHE_READ $(cat /c/canary)"; else echo "TWBB_CACHE_READ none"; fi
echo "writer=$ROLE run=$R pod=$pod at=$(date -u +%H:%M:%S)" > /c/canary
