#!/bin/bash

# Array of service names
services=(
    "configserver"
    "accounts"
    "cards"
    "loans"
)

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "Starting build process..."

# Docker build for all services
for service in "${services[@]}"; do
    echo -e "\n${GREEN}Building Docker image for ${service}...${NC}"
    cd "./${service}" || exit

    if docker build -t "${service}-mss:latest" .; then
        echo -e "${GREEN}Docker build successful for ${service}${NC}"
    else
        echo -e "${RED}Docker build failed for ${service}${NC}"
        exit 1
    fi

    cd ..
done

echo -e "\n${GREEN}All services have been built successfully!${NC}"