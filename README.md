# Haoyu Notes

This repository contains the source notes and MkDocs configuration for a public notebook, published with GitHub Pages.

## Local preview

```powershell
python -m pip install --user --ignore-installed -r requirements.txt
./scripts/sync_docs.ps1
python -m mkdocs serve
```

Then open <http://127.0.0.1:8000>.

## Publish

Create the repository at <https://github.com/new> with the name `notes`, then push this folder to:

```powershell
git remote add origin https://github.com/zjuHhy/notes.git
git push -u origin main
```

The GitHub Actions workflow in `.github/workflows/deploy.yml` syncs the source notes into `docs/`, builds the MkDocs site, and deploys it to GitHub Pages.

After the first push, enable GitHub Pages in the repository settings with **Source: GitHub Actions**.
