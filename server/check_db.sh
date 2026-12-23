#!/bin/bash

# Check if PostgreSQL is running and connect to vethub database
PGPASSWORD=postgres psql -h localhost -U postgres -d vethub -c "SELECT id, username, password FROM users LIMIT 3;" 2>&1 || echo "Database error or not running"
