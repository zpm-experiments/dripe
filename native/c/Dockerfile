FROM gcc:13
WORKDIR /app
COPY queue_fix.c /app/queue_fix.c
RUN gcc -O0 -o /app/queue_fix /app/queue_fix.c
CMD ["/app/queue_fix", "/data/queue.txt"]