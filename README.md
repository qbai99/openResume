# EasyResumeTex

**Build your resume in a vibe coding way.**

EasyResumeTex turns your resume into a tiny Git codebase: write content in text, polish it with AI coding assistants, push once, and get shareable PDFs automatically.

[**中文说明**](README.zh-CN.md) | **English**

---

## What you get

- **AI-friendly writing**: Edit in plain-text LaTeX and improve wording with [Codex](https://openai.com/codex/), [Claude Code](https://code.claude.com/), [GitHub Copilot](https://github.com/features/copilot), or [Cursor](https://cursor.com).
- **Git-native history**: Use commit history, diff, and branches for role-specific versions.
- **Auto PDF pipeline**: GitHub Actions compiles English + Chinese resumes on every push.
- **One-link sharing**: PDFs are published to the `pdf` branch with stable URLs.

---

## Quick start

1. **Use this template** (or fork this repo).
2. **Edit content only**:
   - English: `en/content.tex`
   - 中文: `cn/content.tex`
   - Use knowledge-base context, prompt engineering, and vibe-coding workflows to rewrite bullets faster and tailor content to each role.
3. **Push**:

```bash
git add en/content.tex cn/content.tex
git commit -m "Update resume"
git push origin main
```

After CI finishes, share:

- English: `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-en.pdf`
- 中文: `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-cn.pdf`
- Example output: [resume-en.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-en.pdf) · [resume-cn.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-cn.pdf)

---

## Minimal structure

```
EasyResumeTex/
├── en/content.tex
├── cn/content.tex
└── .github/workflows/build-pdf.yml
```

---

## Notes

- Change only content files unless you want to customize layout.
- Chinese build uses bundled fonts; keep files in `cn/fonts/`.

[**中文说明**](README.zh-CN.md)
