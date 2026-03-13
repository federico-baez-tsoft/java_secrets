#!/bin/bash

# Script to create multiple branches with commits exposing random secrets

branches=("feature/secret1" "feature/secret2" "feature/secret3" "bugfix/exposed" "hotfix/token")
secrets=("AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE" "GITHUB_TOKEN=ghp_1234567890abcdef1234567890abcdef" "password=supersecretpassword123" "JWT_TOKEN=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.fake" "API_KEY=sk_live_1234567890abcdef1234567890abcdef")

for i in "${!branches[@]}"; do
    git checkout -b "${branches[$i]}"
    echo "${secrets[$i]}" > secret_$i.txt
    git add secret_$i.txt
    git commit -m "Add exposed secret in ${branches[$i]}"
done

git checkout master