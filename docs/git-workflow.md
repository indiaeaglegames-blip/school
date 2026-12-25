# Git Workflow Practice

This note records the Git commands used to work with the SciSphere school website repository.

## Clone and inspect the repository

```bash
git clone https://github.com/indiaeaglegames-blip/school.git
cd school
git status
git log --oneline -5
```

The repository already existed, so `git clone` brings its history and files to a local folder. The project was originally initialized as a Git repository before it was published on GitHub; use `git init` only when starting a new local project that does not already have Git history.

## Create a branch and make a small documentation change

```bash
git switch -c internship/week-2-git-workflow
mkdir -p docs
# create or edit docs/git-workflow.md
git add README.md docs/git-workflow.md
git commit -m "Document Git workflow practice"
git push -u origin internship/week-2-git-workflow
```

## Merge the branch back

Open a pull request from `internship/week-2-git-workflow` into `main`, review the changed files, and merge it. Then update the local main branch:

```bash
git switch main
git pull origin main
git branch -d internship/week-2-git-workflow
```

## Commands covered

- `git clone`: copy a remote repository and its history locally.
- `git status`: inspect the current branch and file changes.
- `git switch -c`: create and switch to a new branch.
- `git add`: stage selected changes.
- `git commit`: save a snapshot with a message.
- `git push -u`: publish the branch and set its upstream.
- Pull request: review and merge the branch into `main`.
- `git pull`: update local `main` after the merge.
- `git branch -d`: remove the merged local branch.
