#!/bin/bash

# Ensure we clean and build
make clean
make

# Generate certificates
mkdir -p certs
cd certs
openssl genpkey -algorithm RSA -out server.key
openssl req -new -key server.key -out server.csr -subj "/CN=localhost"
openssl x509 -req -in server.csr -signkey server.key -out server.crt
cd ..
cp certs/* .

# Start the server
./ttp_server > server.log 2>&1 &
SERVER_PID=$!
sleep 1 # Wait for server to start

# Run the Go client to test multithreading and rate limiting
./ssl_client_go > client.log 2>&1

# Stop the server
kill $SERVER_PID

# Validate outcomes
echo "Validating outcomes..."

# Check if data was received successfully
if grep -q "Received response: Data received successfully" client.log; then
    echo "SUCCESS: Data was sent and successfully received."
else
    echo "FAILURE: Could not find successful message transfer."
    cat client.log
    exit 1
fi

# Check if rate limiter blocked further requests
if grep -q "EOF" client.log; then
    echo "SUCCESS: Rate limiting correctly blocked excess requests."
else
    echo "FAILURE: Rate limit block (EOF) was not found."
    cat client.log
    exit 1
fi

echo "All tests passed successfully!"
exit 0
