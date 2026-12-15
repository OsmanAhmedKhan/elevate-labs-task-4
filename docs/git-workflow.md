# Task 4: Git Workflow & Task Documentation

## Branching Strategy
- `main`: Stable release branch (tagged with semantic release versions such as `v1.0.0`).
- `dev`: Active integration branch where completed features are merged and tested via Pull Request.
- `feature/*`: Short-lived feature branches created from `dev` for specific enhancements.

## Workflow Steps
1. Initialize local repository and push `main` to GitHub.
2. Create `dev` from `main` and push `dev`.
3. Create a feature branch (`feature/health-check-docs`) from `dev`, commit changes, and push it.
4. Open a Pull Request (`feature/health-check-docs` -> `dev`) on GitHub and merge it.
5. Open a Pull Request (`dev` -> `main`) on GitHub and merge it.
6. Tag the release on `main` (`v1.0.0`) and push the tag to GitHub.
