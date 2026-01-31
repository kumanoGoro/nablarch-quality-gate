# Setup Guide

Step-by-step instructions for integrating Nablarch Quality Gate into your project.

## Prerequisites

- Java 17+
- Maven 3.6.3+
- Nablarch 5u8+
- GitHub or Jenkins for CI/CD

## Step 1: Copy Configuration Files

```bash
# Copy the config directory
cp -r config/ /path/to/your-project/

# Copy CI workflow (GitHub Actions)
mkdir -p /path/to/your-project/.github/workflows/
cp ci/github/nablarch-quality-gate.yml /path/to/your-project/.github/workflows/

# Or copy Jenkinsfile (Jenkins)
cp ci/jenkins/Jenkinsfile /path/to/your-project/
```

## Step 2: Add Maven Plugins

Add the plugin configurations from `examples/pom-integration.xml` to your project's `pom.xml` under `<build><plugins>`.

See the root `pom.xml` for a complete working example.

## Step 3: Configure Nablarch Unpublished API Checker

```bash
# Get official permitted API definitions
git clone --depth 1 https://github.com/nablarch/nablarch-unpublished-api-checker.git /tmp/nablarch-api-checker

# Create config directory
mkdir -p config/spotbugs/published-config/production

# Copy permitted API settings
cp -r /tmp/nablarch-api-checker/config/* config/spotbugs/published-config/production/

# Clean up
rm -rf /tmp/nablarch-api-checker
```

Adjust the permitted API settings for your Nablarch version and project requirements.

## Step 4: Set Up Secrets (CI/CD)

### GitHub Actions

Go to `Settings > Secrets and variables > Actions` and add:

| Secret | Description | Required |
|---|---|---|
| `NVD_API_KEY` | NVD API key for OWASP Dependency-Check | Recommended |
| `ANTHROPIC_API_KEY` | Anthropic API key for LLM review | Optional (Layer 3) |

Get an NVD API key at: https://nvd.nist.gov/developers/request-an-api-key

### Jenkins

Add credentials via `Manage Jenkins > Credentials`:

| ID | Type | Description |
|---|---|---|
| `nvd-api-key` | Secret text | NVD API key |

## Step 5: Verify

```bash
# Run all checks locally
./examples/local-check.sh

# Or run individually
mvn checkstyle:check spotbugs:check test -B
```

## Customization

### Adjusting Checkstyle Rules

Edit `config/checkstyle/nablarch-checkstyle.xml` to add or remove rules for your project.

### Adjusting SpotBugs Exclusions

Edit `config/spotbugs/spotbugs-exclude.xml` to exclude specific classes or patterns.

### Adjusting OWASP Suppressions

Edit `config/owasp/suppression.xml` to suppress known false positives.

### Adjusting Coverage Thresholds

Modify the `<minimum>` values in the JaCoCo plugin configuration in your `pom.xml`:

```xml
<minimum>0.80</minimum>  <!-- Line coverage -->
<minimum>0.70</minimum>  <!-- Branch coverage -->
```

### Adjusting CVSS Threshold

```xml
<failBuildOnCVSS>7</failBuildOnCVSS>  <!-- Lower for stricter policy -->
```
