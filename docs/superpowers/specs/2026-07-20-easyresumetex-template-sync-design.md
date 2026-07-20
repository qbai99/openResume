# EasyResumeTex Template Sync Design

## Goal

Bring the public EasyResumeTex template up to date with the private resume repository's current layout, local build, PDF verification, regression-test, and GitHub Actions design while keeping all public content generic and free of private identifiers.

## Source and target

- Source of implementation behavior: the private resume repository (read-only)
- Source baseline: commit `e88364f`
- Target repository: the EasyResumeTex repository root
- Target remote: `https://github.com/qbai99/EasyResumeTex.git`
- The private repository is read-only for this work. All source edits occur in EasyResumeTex.

## Layout synchronization

- Mirror the current Chinese layout settings in `cn/resume.cls`: 10pt base size, compact page margins, compact lists, smaller section/subsection spacing, and the single-line `\resumeHeader` command.
- Keep the source macro contract exactly: `\resumeHeader{name}{gender}{birthDate}{phone}{email}`. Update the public Chinese placeholder header in `cn/content.tex` with generic values in that order.
- Mirror the current English layout settings in `en/resume.tex`: 10pt base size, engine-neutral `hyperref`, increased usable page height, compact global list spacing, and the current item/subheading spacing.
- Retain the public placeholder education, experience, and skill content. Do not copy private resume content.

## Build and verification synchronization

- Add the private repository's Makefile interface: `make build`, `make verify`, `make test`, and `make clean`, with `TARGET=both|en|cn`.
- Add `scripts/build.sh`, `scripts/verify.sh`, `scripts/check-font-embedding.sh`, `scripts/clean.sh`, and `tests/check-font-embedding.sh` with the same control flow and validation behavior as the private repository.
- Template-specific substitutions:
  - English output: `dist/resume-en.pdf`
  - Chinese output: `dist/resume-cn.pdf`
  - English text marker: `Your Name`
  - Chinese text marker: `您的姓名`
- Preserve the long-font-name-safe `pdffonts` parsing based on `$(NF - 4)` and its regression fixture.
- Ignore generated `build/` and `dist/` directories.

## GitHub Actions synchronization

- Replace the current one-job workflow with the private repository's two-stage design:
  - `Validate Resume Build` compiles both templates, runs regression tests, verifies one-page output, text markers, and embedded fonts, then uploads an artifact.
  - `Release PDFs` runs only for pushes to `main` or `master`, downloads the validated artifact, optionally emails it, and publishes it to the `pdf` branch.
- Keep pinned action and TeX image versions aligned with the private repository.
- Use generic artifact names `resume-en.pdf` and `resume-cn.pdf` throughout.
- Make email delivery optional and template-safe using repository secrets `MAIL_USERNAME`, `MAIL_PASSWORD`, and `MAIL_TO`. No recipient is hardcoded.
- Run the email step only when all three secrets are non-empty, and set `to` from `MAIL_TO` explicitly.
- Include `tests/**` in the workflow path filters so verification fixture changes trigger CI.
- Keep the public repository's stable PDF links and repository identity in documentation.

## Documentation

- Update English and Chinese READMEs to document the Makefile interface, verification gates, optional email secrets, two-stage CI flow, generic PDF names, and `pdf` branch behavior.
- Keep the existing AI-assisted, Git-native resume-template positioning and public example links.

## Privacy and safety controls

- Never copy `cn/content.tex`, `en/content.tex`, photos, interview notes, or generated PDFs from the private repository.
- Before staging, scan the entire tracked and untracked target tree, including design and plan documents, for private names, aliases, email addresses, phone numbers, PDF basenames, local filesystem paths, private-repository URLs, employers, schools, employment and education dates, internal project names, and private metrics derived from the source resume.
- Review the complete unstaged diff before staging.
- Stage only the explicit EasyResumeTex files created or modified for this synchronization.
- Review `git diff --cached`, run `git diff --check`, and repeat the privacy scan against the staged snapshot before committing.
- Do not alter the dirty worktree in the private repository.

## Verification and completion criteria

- `make test` passes.
- `make verify` builds both public templates and reports exactly one page for each PDF.
- Text-marker verification succeeds for both public placeholder names.
- All fonts reported by `pdffonts` are embedded.
- Rendered PDFs are visually inspected for clipping, overlap, or broken hierarchy.
- `pdfinfo`, `pdftotext`, and `pdffonts` are available; no verification gate is accepted as skipped.
- Privacy scans report no private identifiers in the complete target tree or staged snapshot.
- The staged diff contains only the intended template sync.
- Commit is pushed to `origin/main` for `qbai99/EasyResumeTex`.
