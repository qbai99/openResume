# EasyResumeTex

**Build your resume in a vibe coding way.**

EasyResumeTex turns your resume into a small, Git-native codebase: write content in text, polish it with AI coding assistants, push once, and get shareable PDFs automatically.

[**中文说明**](README.zh-CN.md) | **English**

---

## What you get

- **AI-friendly writing**: Edit plain-text LaTeX with [Codex](https://openai.com/codex/), [Claude Code](https://code.claude.com/), [GitHub Copilot](https://github.com/features/copilot), or [Cursor](https://cursor.com).
- **Git-native history**: Use commits, diffs, and branches for role-specific versions.
- **Content-only workflow**: Most updates touch only `en/content.tex` and `cn/content.tex`; the layout stays separate.
- **Verified PDF pipeline**: Local commands and GitHub Actions build and check both templates before release.
- **Stable sharing links**: Successful releases publish generic PDFs to the `pdf` branch.

## Quick start

1. **Use this template** (or fork this repository).
2. **Edit content only**:
   - English: `en/content.tex`
   - 中文: `cn/content.tex`
   - Use knowledge-base context, prompt engineering, and vibe-coding workflows to rewrite bullets and tailor the resume to each role.
3. **Push**:

```bash
git add en/content.tex cn/content.tex
git commit -m "Update resume"
git push origin main
```

After CI finishes, share:

- English: `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-en.pdf`
- 中文: `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-cn.pdf`
- Public examples: [resume-en.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-en.pdf) · [resume-cn.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-cn.pdf)

## Local build and verification

### Dependencies

- A supported LaTeX engine: [Tectonic](https://tectonic-typesetting.github.io/) or `latexmk`. The build selects Tectonic first when both are installed; set `RESUME_ENGINE=tectonic` or `RESUME_ENGINE=latexmk` to choose explicitly. The `latexmk` Chinese build uses XeLaTeX.
- Poppler tools `pdfinfo`, `pdftotext`, and `pdffonts`. All three are required by verification; on Linux, install the package that provides Poppler utilities.
- The Chinese template loads its fonts from `cn/fonts/`. Keep those bundled files in place. Chinese text extraction may also require the Adobe-GB1 CMap data, commonly provided by the Linux `poppler-data` package.

### Commands

```bash
make build                 # build both templates
make verify                # build and verify both PDFs
make test                  # run the font-check regression test
make clean                 # remove build/ and dist/

make build TARGET=en       # English only
make verify TARGET=cn      # Chinese only
make build TARGET=both     # both (the default)
```

`TARGET=both|en|cn` applies to `make build` and `make verify`.

Build intermediates go to `build/en/` and `build/cn/`. Shareable outputs use stable, generic names:

- `dist/resume-en.pdf`
- `dist/resume-cn.pdf`

`make verify` requires each selected template to build, produce exactly one page, contain its public placeholder text marker (`Your Name` or `您的姓名`), and embed every font. `make test` protects the `pdffonts` parser against long font names.

## GitHub Actions

The workflow has two stages:

1. **Validate Resume Build** runs for pull requests and pushes to `main` or `master` when template or build-pipeline files change, and for manual runs. It builds both templates, runs the font-parser regression test, checks both one-page PDFs, placeholder markers, and font embedding, then uploads the `resume-pdfs` artifact for 7 days with `resume-en.pdf` and `resume-cn.pdf`.
2. **Release PDFs** runs only for a push to `main` or `master`, after validation succeeds. It downloads those exact validated PDFs and publishes only `resume-en.pdf` and `resume-cn.pdf` to the orphan `pdf` branch with a force push.

Pull requests and manual runs validate and create an artifact, but do not publish. The current public workflow **does not send resume PDFs by email and requires no recipient or SMTP configuration**.

Because each release replaces the orphan `pdf` branch, its history is disposable while these raw links stay stable:

- `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-en.pdf`
- `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-cn.pdf`

## Project structure

```text
EasyResumeTex/
├── .github/workflows/build-pdf.yml
├── Makefile
├── en/
│   ├── content.tex
│   └── resume.tex
├── cn/
│   ├── content.tex
│   ├── resume.tex
│   ├── resume.cls
│   └── fonts/
├── scripts/
│   ├── build.sh
│   ├── verify.sh
│   ├── check-font-embedding.sh
│   └── clean.sh
├── tests/
│   └── check-font-embedding.sh
├── build/                  # generated staging files
│   ├── en/
│   └── cn/
└── dist/                   # generated shareable PDFs
    ├── resume-en.pdf
    └── resume-cn.pdf
```

Change layout files only when you want to customize the template itself.

[**中文说明**](README.zh-CN.md)
