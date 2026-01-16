# Production Dockerfile using uv for fast, reliable builds
# Adapted from: https://docs.astral.sh/uv/guides/integration/docker/

FROM python:3.12-slim AS builder

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Change the working directory
WORKDIR /app

# Copy dependency files
COPY pyproject.toml uv.lock* ./

# Install dependencies
# --no-dev excludes development dependencies
# --frozen ensures the lockfile is not updated
RUN uv sync --frozen --no-dev --no-install-project

# Copy application code
COPY . .

# Install the project
RUN uv sync --frozen --no-dev


# Production stage
FROM python:3.12-slim

# Copy the application and virtual environment from builder
WORKDIR /app
COPY --from=builder /app /app

# Set Python path to use the virtual environment
ENV PATH="/app/.venv/bin:$PATH"

# Run as non-root user for security
RUN useradd -m -u 1000 appuser && \
    chown -R appuser:appuser /app
USER appuser

# Expose port if running a web service (adjust as needed)
# EXPOSE 8000

# Default command (customize based on your application type)
# Examples:
# CMD ["python", "-m", "src.main"]
# CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]
# CMD ["python", "-m", "src.cli"]
CMD ["python", "--version"]
