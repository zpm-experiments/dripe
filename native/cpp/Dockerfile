FROM gcc:13
WORKDIR /app
COPY receipt_parser.cpp /app/receipt_parser.cpp
RUN g++ -O0 -o /app/receipt_parser /app/receipt_parser.cpp
CMD ["/app/receipt_parser", "/data/receipt.txt"]