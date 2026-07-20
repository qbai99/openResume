# EasyResumeTex Template Sync Implementation Plan

> **For agentic workers:** REQUIRED: Use superpowers:subagent-driven-development (if subagents available) or superpowers:executing-plans to implement this plan. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Synchronize EasyResumeTex with the private resume repository's layout, build, verification, tests, and CI/CD design while publishing only sanitized template code.

**Architecture:** Preserve the private repository's separation between LaTeX sources, shell build/verification utilities, regression fixtures, and a two-stage GitHub Actions workflow. Apply explicit template substitutions for placeholder text, PDF names, and links. The public workflow validates, uploads artifacts, and publishes the PDFs without an email-delivery step or recipient/SMTP configuration. Do not create implementation commits until the full repository and staged snapshot pass privacy review, so no sensitive intermediate history can be pushed.

**Tech Stack:** LaTeX, Bash, GNU Make, Poppler CLI, Tectonic/latexmk, GitHub Actions

---

## File map

- Modify `cn/resume.cls`: synchronized Chinese layout and combined header macro.
- Modify `cn/content.tex`: generic placeholder values using the synchronized header contract.
- Modify `en/resume.tex`: synchronized English layout and spacing.
- Create `Makefile`: stable build, verify, test, and clean commands.
- Create `scripts/build.sh`: isolated language builds and generic output names.
- Create `scripts/verify.sh`: page, text-marker, and font verification.
- Create `scripts/check-font-embedding.sh`: robust `pdffonts` parser.
- Create `scripts/clean.sh`: guarded cleanup of generated directories.
- Create `tests/check-font-embedding.sh`: long-font-name parser regression fixture.
- Modify `.gitignore`: ignore `build/` and `dist/`.
- Modify `.github/workflows/build-pdf.yml`: validate and release jobs with sanitized artifacts and `pdf` branch publication; no email-delivery step or recipient/SMTP configuration.
- Modify `README.md` and `README.zh-CN.md`: document local commands, CI gates, artifacts, generic outputs, and `pdf` branch sharing without email delivery or mail configuration.

### Task 1: Add the font-embedding regression boundary

- [ ] Create `tests/check-font-embedding.sh` from source baseline `e88364f`, preserving the long Adobe font-name fixture.
- [ ] Run `bash tests/check-font-embedding.sh`; expect failure because `scripts/check-font-embedding.sh` is absent.
- [ ] Create `scripts/check-font-embedding.sh`, preserving the `$(NF - 4)` embedded-status parser.
- [ ] Run `bash tests/check-font-embedding.sh`; expect exit 0.

### Task 2: Add the generic build and verification interface

- [ ] Create `Makefile`, `scripts/build.sh`, `scripts/verify.sh`, and `scripts/clean.sh` using source control flow.
- [ ] Mark every file under `scripts/` and `tests/` executable because the build and tests invoke scripts directly.
- [ ] Substitute `dist/resume-en.pdf` and `dist/resume-cn.pdf` for all private output names.
- [ ] Substitute `Your Name` and `您的姓名` as text extraction markers.
- [ ] Add `build/` and `dist/` to `.gitignore` while retaining existing ignored artifacts.
- [ ] Run `make test`; expect the font parser fixture to pass.

### Task 3: Synchronize LaTeX layout without copying private content

- [ ] Update `cn/resume.cls` to the source baseline's 10pt size, margins, list spacing, heading spacing, and `\resumeHeader{name}{gender}{birthDate}{phone}{email}` rendering.
- [ ] Replace only the public header block in `cn/content.tex` with generic placeholder values passed to `\resumeHeader`; retain all other public placeholder content.
- [ ] Update `en/resume.tex` to the source baseline's 10pt size, engine-neutral `hyperref`, page height, list defaults, line spread, and current heading/item spacing.
- [ ] Run `make verify`; require successful builds, exactly one page per PDF, both placeholder text markers, and embedded fonts with no skipped checks.

### Task 4: Synchronize the two-stage GitHub Actions workflow

- [ ] Replace `.github/workflows/build-pdf.yml` with the source baseline's Validate and Release job structure.
- [ ] Include `cn/**`, `en/**`, `scripts/**`, `tests/**`, `Makefile`, and the workflow file in pull-request and push path filters.
- [ ] Use generic artifact files `resume-en.pdf` and `resume-cn.pdf` in compile, prepare, attach, and publish steps.
- [ ] Keep the workflow limited to validation, artifact handling, and `pdf` branch publication; include no email-delivery step or recipient/SMTP configuration.
- [ ] Keep stable EasyResumeTex `pdf` branch links and avoid private repository URLs.
- [ ] Inspect the YAML for every private filename and URL substitution, and confirm that no email-delivery configuration is present.

### Task 5: Update public documentation

- [ ] Extend `README.md` with the Makefile commands, `TARGET` options, dependencies, verification gates, two-stage CI behavior, artifact download, generic PDF names, and `pdf` branch behavior; do not add email-delivery or mail-configuration instructions.
- [ ] Apply the equivalent content to `README.zh-CN.md`.
- [ ] Retain the public AI-assisted/Git-native positioning, template instructions, and EasyResumeTex example links.
- [ ] Update the documented directory tree for `Makefile`, `scripts/`, `tests/`, `build/`, and `dist/`.

### Task 6: Verify output and inspect rendered PDFs

- [ ] Run `command -v pdfinfo pdftotext pdffonts tectonic`; require every command to resolve.
- [ ] Run `make test`; expect exit 0.
- [ ] Run `make verify`; expect both PDFs to build, remain one page, contain the generic markers, and embed every font.
- [ ] Render `dist/resume-en.pdf` and `dist/resume-cn.pdf` to images and inspect both for clipping, overlap, bad page breaks, and broken hierarchy.
- [ ] Run `git diff --check`; expect no whitespace errors.

### Task 7: Perform mandatory privacy review before any implementation commit

- [ ] Build a denylist from the private source covering names and aliases, email and phone, private PDF basenames, local filesystem paths, private repository URLs, employers, schools, dates, internal project names, and private metrics. Keep the denylist in a temporary location outside the public repository and report only match counts or filenames, never sensitive matched values.
- [ ] Scan every tracked and untracked text file in EasyResumeTex, including spec and plan documents; require zero denylist matches.
- [ ] Review `git diff` completely and confirm no private content file, photo, note, or generated PDF was copied.
- [ ] Stage only the explicit files in the file map; do not use broad staging.
- [ ] Review `git diff --cached --stat`, `git diff --cached`, and `git diff --cached --check`.
- [ ] Scan the staged snapshot against the same denylist; require zero matches.

### Task 8: Commit and publish

- [ ] Commit the sanitized implementation with a scoped message.
- [ ] Verify `git status --short`, local branch, remote URL, and commits ahead of `origin/main`.
- [ ] Push `main` to `origin`.
- [ ] Verify the remote branch contains the new commit and report the pushed commit IDs plus local test evidence.
