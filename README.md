# Continuous Integration Demo

A minimal Python project for practicing continuous integration: a tiny function, a test for it, and a `Makefile` that wraps the everyday commands (install, run, test, lint, format).

## Project structure

```
.
├── hello.py           # add(a, b) — the code under test
├── test_hello.py      # pytest tests for hello.py
├── requirements.txt   # dev dependencies: pytest, flake8, black
└── Makefile           # shortcuts for common tasks
```

## Getting started

**Requirements:** Python 3.10+ and `make`.

```bash
# 1. Create and activate a virtual environment
python -m venv .venv
source .venv/bin/activate

# 2. Install dependencies
make install
```

## Usage

| Command        | What it does                              |
| -------------- | ----------------------------------------- |
| `make install` | Install dependencies from `requirements.txt` |
| `make run`     | Run `hello.py` (prints `3`)               |
| `make test`    | Run the test suite with pytest            |
| `make lint`    | Check code style with flake8              |
| `make format`  | Auto-format the code with black           |

Example:

```bash
$ make test
python -m pytest test_hello.py
============================= test session starts ==============================
collected 1 item

test_hello.py .                                                          [100%]

============================== 1 passed in 0.01s ===============================
```

## Troubleshooting

**`No module named pytest`**: the dependencies aren't installed in the active environment. Activate the virtual environment (`source .venv/bin/activate`) and run `make install`.

## Continuous integration

The `Makefile` targets are the same commands a CI pipeline runs: `make install`, then `make lint` and `make test`. If all three pass locally, they should pass in CI too.
