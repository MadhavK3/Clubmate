# Contributing to Clubmate

Thank you for your interest in contributing to Clubmate. This document outlines the workflow, coding standards, and intellectual property terms for contributors.

## Getting Started

1. Fork the repository on GitHub (`om29dev/Clubmate`).
2. Clone your fork locally:
   ```powershell
   git clone https://github.com/<your-username>/Clubmate.git
   cd Clubmate
   ```
3. Add the upstream remote:
   ```powershell
   git remote add upstream https://github.com/om29dev/Clubmate.git
   ```
4. Create a feature or fix branch from `main`:
   ```powershell
   git checkout -b feat/your-feature-name
   ```

## Development Setup

- **Backend**: Python 3.11+, FastAPI, Uvicorn, Pydantic v2. See `backend/requirements.txt` and `backend/env.template`.
- **Frontend**: Flutter SDK (`>=3.0.0 <4.0.0`), Dart, Riverpod. Run `flutter pub get` inside `frontend/`.

## Code Style and Quality

- **Python (Backend)**:
  - Follow PEP 8 and type-annotate all new functions and Pydantic schemas.
  - Keep routes thin and place business logic in `backend/app/services/`.
- **Dart (Frontend)**:
  - Run `flutter analyze` inside `frontend/` before committing and ensure zero warnings or errors.
  - Format code with `dart format .`.

## Pull Request Process

1. Ensure your branch is up to date with `upstream/main`.
2. Verify that the backend starts cleanly and `flutter analyze` passes.
3. Write clear, concise commit messages describing the change and its rationale.
4. Open a Pull Request against `main` with a summary of the problem, your solution, and any testing performed.

## Contributor License and Intellectual Property

By submitting a pull request or contribution to this repository, you certify that:

1. You have the right to submit the work and grant the project's license (`MIT`, see `LICENSE`).
2. You grant the project maintainers a perpetual, worldwide, non-exclusive, royalty-free, irrevocable copyright and patent license to use, reproduce, modify, distribute, and sublicense your contribution as part of Clubmate.
3. Your contribution is your original work or you have obtained all necessary permissions to submit it.

## Code of Conduct

Be respectful, constructive, and collaborative in all issues, pull requests, and discussions.
