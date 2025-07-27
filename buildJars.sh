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

# Maven clean package for all services
for service in "${services[@]}"; do
    echo -e "\n${GREEN}Building ${service} with Maven...${NC}"
    cd "./${service}" || exit

    if ./mvnw clean package -DskipTests; then
        echo -e "${GREEN}Maven build successful for ${service}${NC}"
    else
        echo -e "${RED}Maven build failed for ${service}${NC}"
        exit 1
    fi

    cd ..
done

echo -e "\n${GREEN}All services have been built successfully!${NC}"
