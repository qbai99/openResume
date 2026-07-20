# EasyResumeTex

**Build your resume in a vibe coding way.**

EasyResumeTex 把简历变成一个小型、Git 原生的代码库：用文本写内容，用 AI 编程助手润色，推送一次即可自动生成可分享的 PDF。

**中文** | [**English**](README.md)

---

## 你会得到什么

- **AI 友好写作**：简历是纯文本 LaTeX，可用 [Codex](https://openai.com/codex/)、[Claude Code](https://code.claude.com/)、[GitHub Copilot](https://github.com/features/copilot)、[Cursor](https://cursor.com) 润色。
- **Git 原生版本管理**：用提交、diff 和分支管理不同岗位版本。
- **只改内容的工作流**：大多数更新只需修改 `en/content.tex` 和 `cn/content.tex`，版式与内容分离。
- **经过校验的 PDF 流水线**：本地命令和 GitHub Actions 会在发布前构建并检查两套模板。
- **稳定分享链接**：成功发布后，通用文件名的 PDF 会写入 `pdf` 分支。

## 快速开始

1. **Use this template**（或 Fork 本仓库）。
2. **只改内容文件**：
   - 英文：`en/content.tex`
   - 中文：`cn/content.tex`
   - 可结合知识库上下文、提示工程和 vibe coding 工作流，快速改写要点并按岗位定制简历。
3. **推送**：

```bash
git add en/content.tex cn/content.tex
git commit -m "更新简历"
git push origin main
```

CI 完成后可直接分享：

- 英文：`https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-en.pdf`
- 中文：`https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-cn.pdf`
- 公开示例：[resume-en.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-en.pdf) · [resume-cn.pdf](https://github.com/qbai99/EasyResumeTex/raw/pdf/resume-cn.pdf)

## 本地构建与校验

### 依赖

- 支持的 LaTeX 引擎：[Tectonic](https://tectonic-typesetting.github.io/) 或 `latexmk`。两者都存在时会优先选择 Tectonic；也可通过 `RESUME_ENGINE=tectonic` 或 `RESUME_ENGINE=latexmk` 显式指定。使用 `latexmk` 时，中文模板通过 XeLaTeX 构建。
- Poppler 工具 `pdfinfo`、`pdftotext` 和 `pdffonts`。校验必须使用这三个命令；Linux 上请安装提供 Poppler 工具的系统软件包。
- 中文模板从 `cn/fonts/` 加载仓库内置字体，请保留这些文件。提取中文文本还可能需要 Adobe-GB1 CMap 数据，Linux 通常由 `poppler-data` 软件包提供。

### 命令

```bash
make build                 # 构建中英文模板
make verify                # 构建并校验两个 PDF
make test                  # 运行字体检查回归测试
make clean                 # 删除 build/ 和 dist/

make build TARGET=en       # 只构建英文
make verify TARGET=cn      # 只校验中文
make build TARGET=both     # 构建两者（默认值）
```

`TARGET=both|en|cn` 适用于 `make build` 和 `make verify`。

构建中间文件位于 `build/en/` 和 `build/cn/`。可分享的产物使用稳定的通用文件名：

- `dist/resume-en.pdf`
- `dist/resume-cn.pdf`

`make verify` 要求所选模板构建成功、PDF 恰好一页、包含对应的公开占位文本标记（`Your Name` 或 `您的姓名`），并且所有字体均已嵌入。`make test` 用于防止 `pdffonts` 解析器在遇到长字体名时回归。

## GitHub Actions

工作流分为两个阶段：

1. **Validate Resume Build**：当模板或构建流水线文件发生变化时，在面向 `main` 或 `master` 的 Pull Request、向这两个分支的推送以及手动运行时执行。它会构建中英文模板，运行字体解析器回归测试，检查两个 PDF 均为一页、包含占位文本标记且所有字体已嵌入，最后上传保留 7 天、名为 `resume-pdfs` 的 artifact，其中包含 `resume-en.pdf` 和 `resume-cn.pdf`。
2. **Release PDFs**：仅在推送到 `main` 或 `master` 且校验成功后执行。它下载上述已校验的原始 PDF，并通过强制推送将仅有的 `resume-en.pdf` 和 `resume-cn.pdf` 发布到孤儿分支 `pdf`。

Pull Request 和手动运行只会校验并生成 artifact，不会发布。当前公开工作流**不会通过邮件发送简历 PDF，也不需要配置收件人或 SMTP**。

每次发布都会替换孤儿分支 `pdf`，因此该分支的提交历史不用于长期保留，但以下原始文件链接保持稳定：

- `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-en.pdf`
- `https://github.com/YOUR_USERNAME/YOUR_REPO/raw/pdf/resume-cn.pdf`

## 项目结构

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
├── build/                  # 自动生成的构建中间文件
│   ├── en/
│   └── cn/
└── dist/                   # 自动生成的可分享 PDF
    ├── resume-en.pdf
    └── resume-cn.pdf
```

只有在需要自定义模板版式时，才需要修改布局文件。

[**English**](README.md)
