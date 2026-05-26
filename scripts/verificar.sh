#!/bin/bash

echo "=== TP11 OK ==="

terraform output

docker ps

docker network ls | grep devops
