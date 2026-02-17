#!/bin/bash
set -e

# Gatekeeper: The immune system of the repository.
# This script ensures that no agentic entropy enters the main codebase.

echo "🛡️ Starting Gatekeeper checks..."

# 1. Linting (using oxlint for speed if available, fallback to eslint)
echo "🔍 Running Lint..."
pnpm lint

# 2. Building (Type checking and compilation)
echo "🏗️ Running Build..."
pnpm build

# 3. Testing (Parallel execution)
echo "🧪 Running Tests..."
pnpm test

echo "✅ Gate Passed! The changes are safe to commit."
