<div align="center">

# Elevate Labs DevOps Internship — Task 4: Version-Controlled DevOps Project with Git

**Production-Style Git Branching (`main`, `dev`, `feature/*`), Pull Request Promotion, `.gitignore` Hygiene, Markdown Documentation & Release Tagging (`v1.0.0`)**

[![Git](https://img.shields.io/badge/Version_Control-Git-F05032?style=for-the-badge&logo=git&logoColor=white)](https://git-scm.com/)
[![GitHub](https://img.shields.io/badge/Remote_Platform-GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/)
[![Shell](https://img.shields.io/badge/Automation-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Markdown](https://img.shields.io/badge/Documentation-Markdown-000000?style=for-the-badge&logo=markdown&logoColor=white)](https://www.markdownguide.org/)
[![Release](https://img.shields.io/badge/Release_Tag-v1.0.0-2EA44F?style=for-the-badge&logo=git&logoColor=white)](https://github.com/OsmanAhmedKhan/elevate-labs-task-4/releases/tag/v1.0.0)

</div>

---

## Executive Summary

This repository implements **Task 4** of the **Elevate Labs DevOps Internship**, establishing a structured, auditable Git and GitHub version-control workflow rather than committing directly to a single branch.

The workflow pairs an environment health-check script (`scripts/health-check.sh`) and structured Markdown documentation (`docs/git-workflow.md` and `docs/tasks-log.md`) with disciplined branch promotion (`feature/health-check-docs` → `dev` → `main`), Pull Request reviews and merges, `.gitignore` exclusions, and an annotated release tag (`v1.0.0`) on `main`.

---

## Architecture & Branching Strategy

| Branch / Ref | Purpose & Lifecycle | Promotion / Tagging Rule |
| :--- | :--- | :--- |
| **`main`** | Stable release branch representing verified repository state | Updated exclusively via Pull Request from `dev`; tagged with semantic versions (`v1.0.0`) |
| **`dev`** | Active integration branch for consolidating completed feature work | Receives changes from `feature/*` branches via Pull Request and serves as source for release PRs |
| **`feature/health-check-docs`** | Short-lived feature branch for documentation and health-check updates | Branched from `dev`, merged into `dev` via **PR #1**, and pruned after merge |
| **`v1.0.0`** | Annotated release tag marking the Task 4 baseline on `main` | Pushed to `origin` on the merged `main` release commit (`cf84c94`) |

---

## Repository Structure

```text
elevate-labs-task-4/
├── .gitignore
├── README.md
├── docs/
│   ├── git-workflow.md
│   └── tasks-log.md
├── scripts/
│   └── health-check.sh
└── screenshots/
    ├── git-branches-and-tag.jpeg
    ├── github-pull-requests.jpeg
    └── github-repo-and-tags.jpeg
```

---

## End-to-End Git Workflow & Audit Trail

| Phase | Action / Command | Outcome & Verification |
| :--- | :--- | :--- |
| **1. Repository Initialization** | `git init -b main`, `git add .`, `git commit -m "chore: initialize Task 4 repository with .gitignore, health-check script, and workflow docs"`, `git push -u origin main` | Initialized `elevate-labs-task-4` on GitHub with `.gitignore`, `docs/git-workflow.md`, and `scripts/health-check.sh` (`d2591a3`) |
| **2. Integration Branch** | `git checkout -b dev`, `git push -u origin dev` | Created and published `dev` from `main` |
| **3. Feature Development** | `git checkout -b feature/health-check-docs`, updated `scripts/health-check.sh`, added `docs/tasks-log.md`, pushed branch | Committed feature changes (`dffd261`) with branch and Docker CLI reporting in the health-check script |
| **4. PR #1 (`feature` → `dev`)** | Merged **PR #1** on GitHub; deleted `feature/health-check-docs` on GitHub and locally | Integrated commit `34a4801` into `dev` and removed the stale feature branch |
| **5. PR #2 (`dev` → `main`)** | Merged **PR #2** (`chore: merge dev into main for Task 4 release`) on GitHub | Promoted verified `dev` changes into `main` (`cf84c94`) |
| **6. Release Tagging & Docs** | `git checkout main`, `git pull origin main`, `git tag -a v1.0.0 -m "..."`, `git push origin v1.0.0`, added `README.md` & `screenshots/` | Published annotated tag `v1.0.0` pointing to `cf84c94` and documented verification evidence |

---

## Verification Evidence

### 1. Branch Topology, Commit Graph & `v1.0.0` Tag

![Branch Topology, Commit Graph and v1.0.0 Tag](screenshots/git-branches-and-tag.jpeg)

### 2. Pull Request Merge History (#1 and #2)

![Pull Request Merge History](screenshots/github-pull-requests.jpeg)

### 3. Tracked Files, `.gitignore` & Annotated Tag Inspection

![Tracked Files, gitignore and Annotated Tag Inspection](screenshots/github-repo-and-tags.jpeg)

---

## Local Reproduction & Inspection

### PowerShell

```powershell
# Clone repository and inspect branches, tags, and history
git clone https://github.com/OsmanAhmedKhan/elevate-labs-task-4.git
cd elevate-labs-task-4
git branch -a
git tag -l -n1
git log --oneline --graph --decorate -n 6
```

### Bash

```bash
# Run the health-check script in a Bash / WSL2 shell
bash scripts/health-check.sh
```

---

## Key Version-Control Concepts Applied

- **Merge vs. Rebase:** Pull Requests were merged to preserve explicit integration history (`feature/health-check-docs` → `dev` and `dev` → `main`), whereas rebasing rewrites commit history to create a linear sequence and should only be used on unshared local branches.
- **Pull Requests:** Provide a structured review boundary, diff inspection, and integration checkpoint before merging changes into `dev` or `main`.
- **Merge Conflict Resolution:** Occurs when concurrent edits touch overlapping lines; resolved by inspecting conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`), reconciling changes in the working tree, staging with `git add`, and completing the merge or rebase.
- **Annotated Git Tags (`git tag -a`):** Store tagger identity, timestamp, and release notes as full Git objects—ideal for version milestones like `v1.0.0`.
- **`.gitignore` & `git stash`:** `.gitignore` prevents secrets (`.env`), logs (`*.log`), temporary files, and OS/build artifacts from entering version control, while `git stash` temporarily shelves uncommitted working-tree changes when switching context.

---

<div align="center">

<b>O S M A N &nbsp; A H M E D &nbsp; K H A N</b><br />
<sub>Software Development &nbsp;·&nbsp; Cloud Systems &nbsp;·&nbsp; AI & ML</sub>

<p align="center">
  <a href="https://osmankhan.pages.dev"><img src="https://img.shields.io/badge/PORTFOLIO-osmankhan.pages.dev-2563EB?style=for-the-badge&labelColor=0D1117&logo=cloudflare&logoColor=white" alt="Portfolio" /></a>
  <a href="https://github.com/OsmanAhmedKhan"><img src="https://img.shields.io/badge/GITHUB-OsmanAhmedKhan-24292F?style=for-the-badge&labelColor=0D1117&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://linkedin.com/in/osman-ahmedkhan"><img src="https://img.shields.io/badge/LINKEDIN-osman--ahmedkhan-0A66C2?style=for-the-badge&labelColor=0D1117&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>
  <a href="https://ko-fi.com/osmanahmedkhan"><img src="https://img.shields.io/badge/KO--FI-SUPPORT_MY_WORK-FF5E5B?style=for-the-badge&labelColor=0D1117&logo=ko-fi&logoColor=white" alt="Ko-Fi" /></a>
</p>

<p align="center">
  <sub><a href="https://osmankhan.pages.dev">🌐 Portfolio</a> &nbsp;•&nbsp; <a href="https://linkedin.com/in/osman-ahmedkhan">💼 Experience</a> &nbsp;•&nbsp; <a href="mailto:osmanahkhan@gmail.com">✉️ Contact</a> &nbsp;•&nbsp; <a href="https://ko-fi.com/osmanahmedkhan">☕ Support</a></sub>
</p>

<p align="center">
  <a href="https://osmankhan.pages.dev"><img src="https://img.shields.io/badge/DESIGNED_%26_ENGINEERED_BY-OSMAN_AHMED_KHAN-0D1117?style=flat-square&labelColor=161B22&logo=github&logoColor=white" alt="Author" /></a>
  <img src="https://img.shields.io/badge/RIGHTS-ALL_RIGHTS_RESERVED-0D1117?style=flat-square&labelColor=161B22" alt="Rights" />
</p>

</div>