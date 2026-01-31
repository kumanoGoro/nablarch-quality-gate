# Architecture

## Multi-Layer Quality Gate

```
                    +---------------------------+
                    |      AI-Generated Code    |
                    | (Copilot / Claude / etc.) |
                    +------------+--------------+
                                 |
                                 v
+----------------------------------------------------------------+
|  Layer 1: Static Analysis                                      |
|  - Checkstyle (Nablarch coding standards)                      |
|  - SpotBugs (standard bug detection)                           |
|  - SpotBugs Nablarch Plugin (unpublished API checker)          |
+----------------------------+-----------------------------------+
                             | Pass
                             v
+----------------------------------------------------------------+
|  Layer 2: Security Scan                                        |
|  - OWASP Dependency-Check (known vulnerabilities in deps)      |
|  - gitleaks (hardcoded secrets)                                |
|  - CycloneDX (SBOM generation)                                |
+----------------------------+-----------------------------------+
                             | Pass
                             v
+----------------------------------------------------------------+
|  Layer 3: LLM Code Review (Optional)                           |
|  - Specification-Grounded Code Review (SGCR)                   |
|  - Nablarch-specific design pattern validation                 |
+----------------------------+-----------------------------------+
                             | Pass (Soft Gate)
                             v
+----------------------------------------------------------------+
|  Layer 4: Test & Coverage                                      |
|  - JUnit + Nablarch Excel test execution                       |
|  - JaCoCo code coverage                                        |
+----------------------------+-----------------------------------+
                             | All Pass
                             v
                    +---------------------------+
                    |   Quality Gate: PASSED     |
                    +---------------------------+
```

## CI/CD Pipeline Flow

### GitHub Actions

```
static-analysis ──> security-scan ──> quality-gate
       |                                    ^
       +──> llm-review (optional) ──────────+
       |                                    |
       +──> test ───────────────────────────+
```

### Jenkins

```
Static Analysis (parallel) -> Security Scan (parallel) -> LLM Review -> Test -> Coverage Check
```

## Nablarch-Specific Components

### Unpublished API Checker

The Nablarch Unpublished API Checker is a SpotBugs plugin that uses a whitelist approach. Only APIs explicitly listed in the published configuration are permitted. Any usage of unlisted APIs is flagged as `UPU_UNPUBLISHED_API_USAGE`.

Configuration hierarchy:
- **Programmer**: Business logic APIs + test APIs
- **Architect**: Extension APIs + test extension APIs

### Nablarch Excel Test Framework

Nablarch uses JUnit with Excel-based test data. Test data files (`.xlsx`) are placed alongside test classes with the same name. Data types include:

- `SETUP_TABLE`: Pre-test DB data
- `EXPECTED_TABLE`: Expected results
- `EXPECTED_COMPLETE_TABLE`: Expected results with defaults
- `LIST_MAP`: Key-value list data

The quality gate integrates with this testing approach through standard `mvn test` execution.
