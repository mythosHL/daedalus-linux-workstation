# Publishing Daedalus to GitHub

These commands run **on Daedalus or another Linux machine with Git installed** after downloading and extracting the repository ZIP. The publication operation is manual; the archive has not been pushed to GitHub.

## 1. Review and verify

- Review the README, photographs and documentation before making the repository public.
- Hardware identity remains to be confirmed. The photos show Dell Inspiron branding while an earlier development stage used a Samsung Chromebook 2.
- Keep sensitive data, disk images, credential files and private IP addresses out of the repository.
- Run `bash -n scripts/health-check.sh` for syntax checking. Optionally run `bash scripts/health-check.sh` to collect a **local** diagnostic snapshot; do not automatically publish its output.

## 2. Create an empty public GitHub repository

In a browser, visit https://github.com/new and create the repository `daedalus-linux-workstation` under `mythosHL`. Leave the auto-initialize README, .gitignore and license options **unchecked**, because the files are already included here.

## 3. Initialize and publish

From the directory containing the extracted folder:

```bash
cd daedalus-linux-workstation
bash -n scripts/health-check.sh
git init
git branch -M main
git add README.md CHANGELOG.md .gitignore docs/ benchmarks/ scripts/ images/
git status --short
git commit -m "Document Daedalus SSD migration and Linux recovery"
git remote add origin https://github.com/mythosHL/daedalus-linux-workstation.git
git push -u origin main
```

GitHub will require valid authentication (for example a credential manager, PAT or existing SSH setup); ordinary account passwords do not authenticate Git HTTPS pushes.

If `git remote -v` already lists `origin`, use `git remote set-url origin ...` instead of `git remote add`. If a local repo already exists, review `git status` and avoid reinitializing without understanding its state.

## 4. Final checks

Open https://github.com/mythosHL/daedalus-linux-workstation after a successful push. Confirm that the README renders properly, images load, document links work and no secrets or serial numbers are visible.

## 5. Future updates

```bash
git add .
git status
git commit -m "Update Daedalus validation evidence"
git push
```

Only run the final commands when you actually have reviewed and changed files.
