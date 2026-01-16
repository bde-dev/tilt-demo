"""
Pytest configuration and shared fixtures.

Uncomment and customize fixtures as needed for your project.
"""

import pytest


# Example: Temporary directory fixture
# @pytest.fixture
# def temp_dir(tmp_path):
#     """Provide a temporary directory for tests."""
#     return tmp_path


# Example: Mock environment variables
# @pytest.fixture
# def mock_env(monkeypatch):
#     """Set up test environment variables."""
#     monkeypatch.setenv("ENV", "test")
#     monkeypatch.setenv("DEBUG", "true")


# Example: Sample data fixture
# @pytest.fixture
# def sample_data():
#     """Provide sample data for tests."""
#     return {
#         "id": 1,
#         "name": "test",
#     }


# Example: Async fixture (requires pytest-asyncio)
# @pytest.fixture
# async def async_client():
#     """Provide an async client for testing."""
#     async with SomeAsyncClient() as client:
#         yield client
