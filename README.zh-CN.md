# EasyResumeTex

**Build your resume in a vibe coding way.**

EasyResumeTex 把简历变成一个小型 Git 代码库：你用文本写内容，用 AI 编程助手润色，推送一次就自动生成可分享的 PDF。

**中文** | [**English**](README.md)

---

## 你会得到什么

- **AI 友好写作**：简历是纯文本 LaTeX，可用 [Codex](https://openai.com/codex/)、[Claude Code](https://code.claude.com/)、[GitHub Copilot](https://github.com/features/copilot)、[Cursor](https://cursor.com) 快速润色。
- **Git 原生版本管理**：用提交历史、diff、分支管理不同岗位版本。
- **自动 PDF 流水线**：每次推送自动编译中英文简历。
- **一键分享链接**：PDF 发布到 `pdf` 分支，链接稳定可复用。

---

## 快速开始

1. **Use this template**（或 Fork 本仓库）。
2. **只改内容文件**：
   - 英文：`en/content.tex`
   - 中文：`cn/content.tex`
   - 可结合知识库上下文、提示工程和 vibe coding 工作流，快速改写要点并按岗位定制内容。
3. **推送**：

```bash
git add en/content.tex cn/content.tex
git commit -m "更新简历"
git push origin main
```

CI 完成后可直接分享：

- 英文：`https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-en.pdf`
- 中文：`https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-cn.pdf`
- 示例输出：[resume-en.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-en.pdf) · [resume-cn.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-cn.pdf)

---

## 最小目录

```
EasyResumeTex/
├── en/content.tex
├── cn/content.tex
└── .github/workflows/build-pdf.yml
```

---

## 说明

- 除非你要改版式，否则只改 `content.tex`。
- 中文编译依赖仓库内置字体，请保留 `cn/fonts/`。

[**English**](README.md)
