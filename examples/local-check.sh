#!/usr/bin/env bash
#
# Nablarch Quality Gate - Local Check Script
# Run all quality gate checks locally before pushing.
#
set -euo pipefail

echo "=== Nablarch Quality Gate - Local Check ==="
echo ""

# Layer 1: Static Analysis
echo "--- Layer 1: Static Analysis ---"
echo "[1/2] Running Checkstyle..."
mvn checkstyle:check -B -q
echo "  Checkstyle: PASSED"

echo "[2/2] Running SpotBugs + Nablarch Unpublished API Checker..."
mvn spotbugs:check -B -q
echo "  SpotBugs: PASSED"

echo ""

# Layer 2: Security Scan
echo "--- Layer 2: Security Scan ---"
echo "[1/3] Running OWASP Dependency-Check..."
mvn org.owasp:dependency-check-maven:check -DfailBuildOnCVSS=7 -B -q
echo "  OWASP Dependency-Check: PASSED"

echo "[2/3] Running gitleaks..."
if command -v gitleaks &> /dev/null; then
    gitleaks detect --source . --config config/gitleaks/.gitleaks.toml --no-banner
    echo "  gitleaks: PASSED"
else
    echo "  gitleaks: SKIPPED (not installed)"
fi

echo "[3/3] Generating SBOM..."
mvn org.cyclonedx:cyclonedx-maven-plugin:makeBom -B -q
echo "  SBOM: Generated (target/bom.json)"

echo ""

# Layer 4: Test & Coverage
echo "--- Layer 4: Test & Coverage ---"
echo "[1/1] Running tests with coverage..."
mvn test jacoco:report -B -q
echo "  Tests: PASSED"

echo ""

# Coverage check (Soft Gate)
echo "--- Coverage Threshold (Soft Gate) ---"
if mvn jacoco:check -B -q 2>/dev/null; then
    echo "  Coverage: PASSED"
else
    echo "  Coverage: BELOW THRESHOLD (warning)"
fi

echo ""
echo "=== All Quality Gates PASSED ==="
