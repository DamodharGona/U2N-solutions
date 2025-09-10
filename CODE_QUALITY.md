# Code Quality Setup

This Flutter project is configured with comprehensive code quality tools to ensure clean, consistent, and maintainable code.

## 🛠️ Tools Configured

### 1. **Dart Analyzer** (`analysis_options.yaml`)

- Enhanced linting rules for better code quality
- Automatic error detection and warnings
- Import organization and unused code detection

### 2. **Dart Code Metrics** (`metrics.yaml`)

- Code complexity analysis
- Anti-pattern detection
- Maintainability metrics

### 3. **Prettier** (`.prettierrc`)

- Consistent code formatting
- Automatic formatting on save
- Cross-platform formatting rules

### 4. **VS Code Settings** (`.vscode/settings.json`)

- Automatic formatting on save
- Import organization
- Dart-specific configurations
- File exclusions and search settings

### 5. **Git Hooks** (`.githooks/pre-commit`)

- Pre-commit code quality checks
- Automatic formatting verification
- Analysis before commits

## 🚀 Getting Started

### 1. Install Dependencies

```bash
# Install Flutter dependencies
flutter pub get

# Install Node.js dependencies (for additional tooling)
npm install
```

### 2. Setup Git Hooks

```bash
# Run the setup script
./setup-git-hooks.sh

# Or manually copy the hook
cp .githooks/pre-commit .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

### 3. Install VS Code Extensions

The project includes recommended extensions in `.vscode/extensions.json`. Install them for the best development experience.

## 📋 Available Scripts

### Using npm/yarn:

```bash
# Format all Dart files
npm run format

# Check formatting without changing files
npm run format:check

# Run static analysis
npm run analyze

# Apply automatic fixes
npm run fix

# Run tests
npm run test

# Run tests with coverage
npm run test:coverage

# Clean build artifacts
npm run clean

# Get dependencies
npm run get

# Upgrade dependencies
npm run upgrade

# Setup git hooks
npm run setup:hooks

# Run all quality checks
npm run quality
```

### Using Flutter directly:

```bash
# Format code
dart format .

# Analyze code
flutter analyze

# Fix issues
dart fix --apply

# Run tests
flutter test

# Clean project
flutter clean

# Get dependencies
flutter pub get
```

## 🔧 Configuration Files

### `analysis_options.yaml`

- Comprehensive linting rules
- Error severity configuration
- File exclusions for generated code

### `metrics.yaml`

- Code complexity thresholds
- Anti-pattern detection
- Maintainability metrics

### `.prettierrc`

- Code formatting rules
- Consistent style across the project

### `.vscode/settings.json`

- Editor configuration
- Automatic formatting
- Dart-specific settings

### `.gitignore`

- Comprehensive ignore patterns
- Build artifacts exclusion
- Generated files exclusion

## 🎯 Code Quality Standards

### Formatting Rules

- **Line Length**: 80 characters
- **Indentation**: 2 spaces
- **Quotes**: Single quotes preferred
- **Trailing Commas**: Required in multi-line structures

### Import Organization

- Dart SDK imports first
- Flutter imports second
- Package imports third
- Relative imports last
- Unused imports are automatically removed

### Naming Conventions

- **Files**: snake_case (e.g., `user_service.dart`)
- **Classes**: PascalCase (e.g., `UserService`)
- **Variables**: camelCase (e.g., `userName`)
- **Constants**: SCREAMING_SNAKE_CASE (e.g., `MAX_RETRY_COUNT`)

### Code Structure

- Maximum nesting level: 5
- Maximum parameters per function: 4
- Maximum methods per class: 10
- Maximum cyclomatic complexity: 20
- Maximum lines per file: 200

## 🔍 Pre-commit Checks

The pre-commit hook automatically runs:

1. **Flutter Analyze**: Static analysis
2. **Format Check**: Code formatting verification
3. **Dart Fix**: Automatic issue fixes
4. **Change Detection**: Ensures all fixes are committed

## 🚨 Troubleshooting

### Common Issues

1. **Formatting Issues**

   ```bash
   # Fix formatting
   dart format .
   ```

2. **Analysis Errors**

   ```bash
   # Run analysis to see issues
   flutter analyze

   # Apply automatic fixes
   dart fix --apply
   ```

3. **Import Issues**

   ```bash
   # Organize imports
   dart fix --apply
   ```

4. **Git Hook Issues**
   ```bash
   # Reinstall hooks
   ./setup-git-hooks.sh
   ```

### VS Code Issues

1. **Formatting not working**
   - Ensure Dart extension is installed
   - Check VS Code settings
   - Restart VS Code

2. **Analysis not showing**
   - Run `flutter pub get`
   - Restart Dart analysis server
   - Check `analysis_options.yaml`

## 📚 Additional Resources

- [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- [Flutter Lints](https://pub.dev/packages/flutter_lints)
- [Dart Code Metrics](https://pub.dev/packages/dart_code_metrics)
- [Prettier Documentation](https://prettier.io/docs/en/configuration.html)

## 🤝 Contributing

1. Follow the established code quality standards
2. Run `npm run quality` before committing
3. Ensure all pre-commit checks pass
4. Use meaningful commit messages
5. Keep functions and classes small and focused

---

**Happy Coding! 🎉**
