"""
Tests for calculator module.
"""

import pytest
from calculator import add, multiply, subtract


def test_add():
    """Test addition."""
    assert add(2, 3) == 5
    assert add(0, 0) == 0


def test_multiply():
    """Test multiplication."""
    assert multiply(2, 3) == 6
    assert multiply(0, 5) == 0


def test_subtract():
    """Test subtraction."""
    assert subtract(5, 3) == 2
    assert subtract(0, 0) == 0
