---
name: spring-batch-generation
description: Generate the full scaffolding for a Spring Batch job. Use when the user asks to create, scaffold, or bootstrap a Spring Batch job, step, reader, processor, or writer.
---

# Spring Batch Generation

## Instructions

The project spec is `batch-project-spec.md` in the root of the user's project. Its blank form is [references/project-spec-template.md](references/project-spec-template.md) in this skill. Never edit the template itself.

### 1. Find the spec

Run the copy script for the user's operating system. `<skill-dir>` is the folder containing this file, and `<project-dir>` is the root of the user's project.

- **Linux:** `bash "<skill-dir>/scripts/copy-spec.sh" "<project-dir>"`
- **Windows:** `powershell -NoProfile -File "<skill-dir>\scripts\copy-spec.ps1" -ProjectDir "<project-dir>"`

Act on what it prints:

- **`created:`** ask the user to fill in the new file, and stop. Don't generate anything yet.
- **`exists:`** check whether it's filled out.
- **An error:** report it and stop. If Windows blocks the script, tell the user; don't change or bypass the execution policy.

### 2. Check that it's filled out

Check the sections above "Instructions for Claude" in the user's spec. It's filled out when all of these are true:

- Group ID has a value.
- At least one config file block defines a job with at least one step.
- No `<required...>` placeholder remains in section 1 or in any file block the user started. A block is started when any of its placeholders was replaced. Ignore untouched blocks and folders with **Include** set to `no`.
- Every class or file block named in a steps table is filled in.

A conditional placeholder, such as `<required for schedule or REST endpoint>`, counts only when its condition applies. `<optional: ...>` placeholders can stay; use their defaults.

If it isn't filled out, list every missing value by section and block, and stop. Don't guess values or generate a partial project.

### 3. Generate the project

Follow the "Instructions for Claude" section of the user's spec.

## Bundled resources

- [scripts/copy-spec.sh](scripts/copy-spec.sh) (Linux) and [scripts/copy-spec.ps1](scripts/copy-spec.ps1) (Windows): copy the blank spec into the project without overwriting an existing one
- `references/`: documentation loaded into context as needed
- `assets/`: templates and boilerplate
