# Quality Gate Definitions

## Overview

Quality gates are divided into two categories:

- **Hard Gates**: Mandatory. Build fails on any violation.
- **Soft Gates**: Advisory. Violations produce warnings only.

See `gate-definitions/hard-gate.yaml` and `gate-definitions/soft-gate.yaml` for machine-readable definitions.

## Hard Gates

| ID | Metric | Threshold | Tool | Description |
|---|---|---|---|---|
| HG-001 | Checkstyle violations | 0 | maven-checkstyle-plugin | Nablarch coding standard violations |
| HG-002 | SpotBugs High/Medium | 0 | spotbugs-maven-plugin | High/Medium severity bug detections |
| HG-003 | Unpublished API usage | 0 | nablarch-unpublished-api-checker | Nablarch internal API usage |
| HG-004 | OWASP CVSS score | < 7.0 | dependency-check-maven | Dependency vulnerability score |
| HG-005 | Secret detection | 0 | gitleaks | Hardcoded secrets |
| HG-006 | Test pass rate | 100% | maven-surefire-plugin | All tests must pass |

## Soft Gates

| ID | Metric | Threshold | Tool | Gradual Adoption |
|---|---|---|---|---|
| SG-001 | Line coverage | >= 80% | jacoco-maven-plugin | Start at 60%, +5%/quarter |
| SG-002 | Branch coverage | >= 70% | jacoco-maven-plugin | Start at 50%, +5%/quarter |
| SG-003 | LLM review critical | 0 | Custom | Optional, requires Layer 3 setup |

## Gradual Adoption Strategy

For new projects or existing projects adopting quality gates for the first time:

1. Start with Hard Gates only (all are non-negotiable)
2. Set Soft Gate coverage thresholds to current coverage level
3. Increase thresholds by 5% each quarter
4. Target: Line 80%, Branch 70%
