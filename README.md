# Python Template

A lightweight, unopinionated Python project template with modern tooling for any application type: CLI tools, APIs, data processing, AI applications, or quick helper scripts.

## What's Included

- **Python** managed via mise
- **uv** for fast, reliable dependency management
- **Development container** configuration for consistent environments
- **Project structure** with `src/` and `tests/` directories
- **Testing hints** with pytest configuration examples
- **Production Dockerfile** using uv
- **Pre-commit hooks** for code quality
- **Environment variable** template

## What's Not Included

This template intentionally avoids being opinionated about:
- Specific frameworks (FastAPI, Flask, Click, etc.)
- Linting/formatting tools (use your editor setup)
- Project metadata (you'll create this with `uv init`)

## Getting Started

### 1. Create Repository from Template

#### Using GitHub CLI (Recommended)

```bash
# Create a new repository from this template
gh repo create my-new-project --template <owner>/python-template --clone
cd my-new-project
```

#### Using Git

```bash
# Clone the template
git clone https://github.com/<owner>/python-template.git my-new-project
cd my-new-project

# Reset git history for a fresh start
rm -rf .git
git init
git add .
git commit -m "Initial commit from python-template"
```

### 2. Initialize Project

```bash
# Initialize with uv (creates pyproject.toml with your project details)
uv init
```

### 3. Add Dependencies

```bash
# Add runtime dependencies
uv add requests httpx pydantic  # example

# Add development dependencies
uv add --dev pytest pytest-asyncio pytest-cov

# For specific project types, add relevant frameworks:
# API: uv add fastapi uvicorn
# CLI: uv add click typer
# AI: uv add openai anthropic
```

### 4. Set Up Pre-commit Hooks

```bash
uv tool run pre-commit install
```

### 5. Configure Your Project

- Rename/organize `src/` modules as needed
- Add environment variables to `.env` (copy from `.env.example`)
- Update this README with your project details
- Customize `tests/conftest.py` with relevant fixtures

### 6. Start Building

```bash
# Run tests
mise run test
# or
uv run pytest

# Run your application
uv run python -m src.main
# or however your app runs
```

## Project Structure

```
.
├── src/                  # Application source code
│   └── __init__.py      # Module initialization
├── tests/               # Test suite
│   └── conftest.py     # Pytest fixtures and configuration
├── scripts/             # Development scripts
├── .devcontainer/       # Development container configuration
├── mise.toml           # Tool version management
├── .pre-commit-config.yaml  # Pre-commit hooks
├── .env.example        # Environment variable template
├── Dockerfile          # Production container image
└── .gitignore          # Git ignore patterns
```

## Development Environment

### Using DevContainer

Open this project in VS Code or any devcontainer-compatible editor. The container includes:
- Python (version managed via mise)
- uv package manager
- mise for tool management

### Local Development

Ensure you have mise installed:
```bash
mise trust
mise install
```

## Testing

The template includes a basic pytest setup in `tests/conftest.py` with example fixtures. Customize these based on your project needs.

### Using mise Tasks (Recommended)

The template includes pre-configured mise tasks for testing:

```bash
# List available mise tasks
mise tasks

# Run all tests
mise run test

# Run tests with coverage report
mise run test-cov
```

### Using uv Directly

You can also run pytest directly with uv:

```bash
# Run all tests
uv run pytest

# Run with coverage
uv run pytest --cov=src --cov-report=term-missing

# Run specific test file
uv run pytest tests/test_something.py

# Run with verbose output
uv run pytest -v
```

## Production Deployment

Build and run the production Docker image:

```bash
docker build -t my-app .
docker run my-app
```

The Dockerfile uses uv for fast, reproducible builds.

## License

[Choose your license]
