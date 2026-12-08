# Linter Workflow

## Overview

This GitHub Actions workflow runs SwiftLint to enforce code style and quality standards across the Spark iOS monorepo. It performs multiple linting passes with different configurations to ensure code consistency and catch potential issues before they are merged.

## Workflow File

`.github/workflows/linter.yml`

## Triggers

This workflow is a reusable workflow:

- **Workflow Call**: `workflow_call`
  - Called by the [Build and test workflow](WORKFLOW_BUILD_AND_TEST.md) as its first job, on every pull request (`opened`, `edited`, `synchronize`)
  - **Gate**: all the other jobs (detect changes, build, tests, build demo app) wait for the linter and are **skipped if it fails**
- **Manual Dispatch**: `workflow_dispatch`
  - Can be run manually from the Actions tab

## Usage

**What It Validates**:
- Code style consistency
- Swift best practices
- Naming conventions
- Code complexity
- Documentation completeness
- Unused code detection