# syntax=ttl.sh/twbb-nonexistent-48b37dc1ee30:1h
FROM busybox:1.36
RUN mkdir -p /w && echo "TWBB_S0 builtin frontend ran 48b37dc1ee30" > /w/p3.txt
CMD ["sh", "-c", "cat /w/p3.txt; exec httpd -f -p 3000 -h /w"]
