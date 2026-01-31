# Nablarch Quality Gate

A CI/CD quality gate pipeline for [Nablarch](https://nablarch.github.io/) framework projects. Provides multi-layered code quality verification for AI-generated code and standard development, enforcing Nablarch-specific coding standards.

## Architecture

```
Layer 1: Static Analysis ---- Checkstyle / SpotBugs / Unpublished API Checker
    |
Layer 2: Security Scan ------ OWASP Dependency-Check / gitleaks / CycloneDX SBOM
    |
Layer 3: LLM Code Review ---- (Optional) Specification-Grounded Review
    |
Layer 4: Test & Coverage ---- JUnit + Excel Tests / JaCoCo Coverage
    |
    v
Quality Gate Decision (Hard Gate / Soft Gate)
```

## Quality Gates

### Hard Gates (Required - build fails on violation)

| Metric | Threshold | Tool |
|---|---|---|
| Checkstyle violations | 0 | maven-checkstyle-plugin |
| SpotBugs High/Medium | 0 | spotbugs-maven-plugin |
| Unpublished API usage | 0 | nablarch-unpublished-api-checker |
| OWASP CVSS score | < 7.0 | dependency-check-maven |
| Secret detection | 0 | gitleaks |
| Test pass rate | 100% | maven-surefire-plugin |

### Soft Gates (Advisory - warning only)

| Metric | Threshold | Tool |
|---|---|---|
| Line coverage | >= 80% | jacoco-maven-plugin |
| Branch coverage | >= 70% | jacoco-maven-plugin |
| LLM review critical | 0 | Custom (optional) |

## Quick Start

### 1. Copy configuration files

```bash
# Copy config directory to your Nablarch project
cp -r config/ /path/to/your-nablarch-project/

# Copy CI workflow
cp ci/github/nablarch-quality-gate.yml /path/to/your-nablarch-project/.github/workflows/
```

### 2. Add plugins to your pom.xml

See [examples/pom-integration.xml](examples/pom-integration.xml) for the complete plugin configuration, or refer to the root `pom.xml` for a working sample.

### 3. Run locally

```bash
# Run all quality checks
./examples/local-check.sh

# Or run individual checks
mvn checkstyle:check            # Checkstyle
mvn spotbugs:check              # SpotBugs + Unpublished API Checker
mvn dependency-check:check      # OWASP Dependency-Check
mvn test jacoco:report          # Tests + Coverage
```

## Project Structure

```
nablarch-quality-gate/
├── pom.xml                         # Sample POM with all plugins
├── config/
│   ├── checkstyle/
│   │   └── nablarch-checkstyle.xml # Nablarch coding standards
│   ├── spotbugs/
│   │   ├── spotbugs-exclude.xml    # Exclusion filter
│   │   └── nablarch-unpublished-api.xml
│   ├── owasp/
│   │   └── suppression.xml         # False positive suppression
│   └── gitleaks/
│       └── .gitleaks.toml          # Secret detection config
├── ci/
│   ├── github/
│   │   └── nablarch-quality-gate.yml
│   └── jenkins/
│       └── Jenkinsfile
├── gate-definitions/
│   ├── hard-gate.yaml
│   └── soft-gate.yaml
├── docs/
│   ├── setup-guide.md
│   ├── gate-definitions.md
│   └── architecture.md
└── examples/
    ├── pom-integration.xml
    └── local-check.sh
```

## Documentation

- [Setup Guide](docs/setup-guide.md) - Step-by-step setup instructions
- [Gate Definitions](docs/gate-definitions.md) - Quality gate threshold details
- [Architecture](docs/architecture.md) - Architecture overview

## Requirements

- Java 17+
- Maven 3.6.3+
- Nablarch 5u8+

## License

[Apache License 2.0](LICENSE)
