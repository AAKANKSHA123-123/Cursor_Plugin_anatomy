#!/bin/bash
# Run test suite for validation phase
set -e
cd "${CURSOR_PROJECT_DIR:-.}"
pytest test_*.py -v "$@"
