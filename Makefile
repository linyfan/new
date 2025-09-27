# Makefile for Python project automation

PYTHON = python3
PIP = pip3

# --------------------------------------
# Phony targets (these are not files)
# --------------------------------------
.PHONY: install lint test format clean help

# --------------------------------------
# Install dependencies
# --------------------------------------
install:
	@echo "Installing runtime and dev dependencies..."
	$(PIP) install -r requirements.txt
	$(PIP) install -r requirements-dev.txt

# --------------------------------------
# Run linting
# --------------------------------------
lint:
	@echo "Running flake8 and pylint..."
	flake8 src/ tests/
	pylint src/

# --------------------------------------
# Run tests
# --------------------------------------
test:
	@echo "Running pytest..."
	pytest tests/ --maxfail=1 --disable-warnings -q

# --------------------------------------
# Format code
# --------------------------------------
format:
	@echo "Formatting code with black and isort..."
	black src/ tests/
	isort src/ tests/

# --------------------------------------
# Clean up caches and build artifacts
# --------------------------------------
clean:
	@echo "Cleaning __pycache__, *.pyc, *.egg-info..."
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -exec rm -f {} +
	find . -type d -name "*.egg-info" -exec rm -rf {} +

# --------------------------------------
# Help
# --------------------------------------
help:
	@echo "Makefile commands:"
	@echo "  make install   - Install dependencies"
	@echo "  make lint      - Run linters (flake8 + pylint)"
	@echo "  make test      - Run pytest"
	@echo "  make format    - Format code (black + isort)"
	@echo "  make clean     - Clean caches and build artifacts"

