# Nablarch Quality Gate

[Nablarch](https://nablarch.github.io/)フレームワークプロジェクト向けのCI/CD品質ゲートパイプライン。AI生成コードおよび通常の開発コードに対して、Nablarch固有のコーディング規約に基づく多層品質検証を提供する。

## アーキテクチャ

```
Layer 1: 静的解析 ──── Checkstyle / SpotBugs / 未公開APIチェッカー
    │
Layer 2: セキュリティ ── OWASP Dependency-Check / gitleaks / CycloneDX SBOM
    │
Layer 3: LLMレビュー ── （オプション）Specification-Grounded Review
    │
Layer 4: テスト ────── JUnit + Excelテスト / JaCoCo カバレッジ
    │
    ▼
品質ゲート判定（Hard Gate / Soft Gate）
```

## 品質ゲート

### Hard Gate（必須 - 違反でビルド失敗）

| メトリクス | 閾値 | ツール |
|---|---|---|
| Checkstyle違反数 | 0 | maven-checkstyle-plugin |
| SpotBugs High/Medium | 0 | spotbugs-maven-plugin |
| 未公開API使用数 | 0 | nablarch-unpublished-api-checker |
| OWASP CVSSスコア | < 7.0 | dependency-check-maven |
| シークレット検出数 | 0 | gitleaks |
| テスト成功率 | 100% | maven-surefire-plugin |

### Soft Gate（推奨 - 警告のみ）

| メトリクス | 閾値 | ツール |
|---|---|---|
| 行カバレッジ | >= 80% | jacoco-maven-plugin |
| ブランチカバレッジ | >= 70% | jacoco-maven-plugin |
| LLMレビュー Critical | 0 | カスタム（オプション） |

## クイックスタート

### 1. 設定ファイルをコピー

```bash
# configディレクトリを対象プロジェクトにコピー
cp -r config/ /path/to/your-nablarch-project/

# CIワークフローをコピー
cp ci/github/nablarch-quality-gate.yml /path/to/your-nablarch-project/.github/workflows/
```

### 2. pom.xml にプラグインを追加

[examples/pom-integration.xml](examples/pom-integration.xml) に完全なプラグイン設定例がある。

### 3. ローカルで実行

```bash
# 全品質チェック実行
./examples/local-check.sh

# 個別実行
mvn checkstyle:check            # Checkstyle
mvn spotbugs:check              # SpotBugs + 未公開APIチェッカー
mvn dependency-check:check      # OWASP Dependency-Check
mvn test jacoco:report          # テスト + カバレッジ
```

## ドキュメント

- [セットアップガイド](docs/setup-guide.md) - セットアップ手順
- [品質ゲート閾値](docs/gate-definitions.md) - 品質ゲート閾値の詳細
- [アーキテクチャ](docs/architecture.md) - アーキテクチャ概要

## 要件

- Java 17+
- Maven 3.6.3+
- Nablarch 5u8+

## ライセンス

[Apache License 2.0](LICENSE)
