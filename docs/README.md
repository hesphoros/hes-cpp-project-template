# Documentation

This folder contains the project documentation.

## Structure

- `api/` - API documentation
- `guides/` - User guides and tutorials
- `examples/` - Code examples

## Building Documentation

### Using Doxygen

1. Install Doxygen: https://www.doxygen.nl/
2. Run `doxygen Doxyfile` in the project root
3. Open `docs/html/index.html` in your browser

### Using Sphinx (optional)

1. Install Sphinx: `pip install sphinx breathe`
2. Run `make html` in the docs folder
3. Open `docs/_build/html/index.html`

## Contributing to Documentation

Please follow these guidelines when adding documentation:

1. Use clear and concise language
2. Include code examples where appropriate
3. Keep documentation up-to-date with code changes
