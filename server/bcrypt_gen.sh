#!/bin/bash
# Generate BCrypt hashes using htpasswd (requires Apache utils)
# Install: brew install httpd

# Test if htpasswd is available
if ! command -v htpasswd &> /dev/null; then
    echo "Installing apache2-utils..."
    brew install httpd
fi

echo "=== BCRYPT HASHES FOR data.sql ==="
echo ""

# Generate hashes
htpasswd -bnBC 10 "" "password123" | tr -d ':\n' | sed 's/^//' > /tmp/hash1.txt
htpasswd -bnBC 10 "" "password456" | tr -d ':\n' | sed 's/^//' > /tmp/hash2.txt  
htpasswd -bnBC 10 "" "password789" | tr -d ':\n' | sed 's/^//' > /tmp/hash3.txt

echo "-- admin: password123"
echo "INSERT INTO users (id, username, password, email, role, enabled) VALUES (1, 'admin', '$(cat /tmp/hash1.txt)', 'admin@vethub.com', 'ADMIN', true) ON CONFLICT DO NOTHING;"
echo ""
echo "-- vet: password456"
echo "INSERT INTO users (id, username, password, email, role, enabled) VALUES (2, 'vet', '$(cat /tmp/hash2.txt)', 'vet@vethub.com', 'VET', true) ON CONFLICT DO NOTHING;"
echo ""
echo "-- owner: password789"
echo "INSERT INTO users (id, username, password, email, role, enabled) VALUES (3, 'owner', '$(cat /tmp/hash3.txt)', 'owner@vethub.com', 'OWNER', true) ON CONFLICT DO NOTHING;"
