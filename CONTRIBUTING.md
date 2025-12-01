# Contributing to ProjectName

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## Code of Conduct

Please be respectful and constructive in all interactions.

## How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in [Issues](../../issues)
2. If not, create a new issue using the bug report template
3. Include as much detail as possible

### Suggesting Features

1. Check if the feature has already been suggested
2. Create a new issue using the feature request template
3. Explain the use case and benefits

### Pull Requests

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make your changes
4. Run tests: `ctest --output-on-failure`
5. Commit with clear messages: `git commit -m "Add: your feature description"`
6. Push to your fork: `git push origin feature/your-feature`
7. Open a Pull Request

## Development Setup

```bash
# Clone the repository
git clone https://github.com/username/repo-name.git
cd repo-name

# Create build directory
mkdir build && cd build

# Configure and build
cmake ..
cmake --build .

# Run tests
ctest --output-on-failure
```

## Coding Standards

- Follow the `.clang-format` style
- Use meaningful variable and function names
- Add comments for complex logic
- Write unit tests for new features
- Keep functions small and focused

## Commit Message Format

Use clear, descriptive commit messages:

- `Add:` New feature
- `Fix:` Bug fix
- `Update:` Update existing feature
- `Remove:` Remove feature or file
- `Refactor:` Code refactoring
- `Docs:` Documentation changes
- `Test:` Test additions or changes

## Questions?

Feel free to open an issue for any questions!
