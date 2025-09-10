#!/bin/bash

# Setup script for git hooks
# This script sets up the pre-commit hook for the project

echo "🔧 Setting up git hooks..."

# Check if .git directory exists
if [ ! -d ".git" ]; then
    echo "❌ This is not a git repository. Please run 'git init' first."
    exit 1
fi

# Create .git/hooks directory if it doesn't exist
mkdir -p .git/hooks

# Copy pre-commit hook
if [ -f ".githooks/pre-commit" ]; then
    cp .githooks/pre-commit .git/hooks/pre-commit
    chmod +x .git/hooks/pre-commit
    echo "✅ Pre-commit hook installed successfully!"
else
    echo "❌ Pre-commit hook file not found at .githooks/pre-commit"
    exit 1
fi

echo "🎉 Git hooks setup complete!"
echo "The pre-commit hook will now run before each commit to check code quality."
