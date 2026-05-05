[中文](./README.md) | [English](./README-en.md) | 日本語

# app_template バックエンドテンプレート

`apps/app_template/app_server` は、このモノレポで新しい PHP サービスを作るための再利用可能な基準テンプレートです。

MineAdmin / Hyperf の共通骨格、標準コマンド入口、安全なローカル例だけを残し、業務固有コード、コミット済み環境ファイル、一時的な保守スクリプトは含めません。

## 必要環境

- PHP >= 8.1
- Composer
- Swoole >= 5.0
- MySQL / Redis
- 必要な PHP 拡張は `composer.json` を参照

## 初期化

このディレクトリで実行します。

```bash
composer install
cp .env.example .env
```

ローカル依存を素早く起動する場合:

```bash
docker compose up -d mysql redis
```

拡張や依存が不足していると、`analyse`、`test`、`dev` は失敗します。

## 標準コマンド

リポジトリルートから統一入口を使います。

```bash
make server SERVER_ACTION=list SERVER_APPS=app_template
make server SERVER_ACTION=dev SERVER_APPS=app_template
make server SERVER_ACTION=analyse SERVER_APPS=app_template
make server SERVER_ACTION=test SERVER_APPS=app_template
make server SERVER_ACTION=format-check SERVER_APPS=app_template
make verify-server SERVER_APPS=app_template
```

対応するローカルコマンドは `config/backend_services.json` に定義されています。

- `dev` → `composer dev`
- `analyse` → `composer analyse`
- `test` → `composer test`
- `format-check` → `vendor/bin/php-cs-fixer fix --dry-run --diff`

## 設定例

`.env.example` はローカル起動用の占位値だけを保持します。

- `APP_NAME=app_template`
- `DB_DATABASE=app_template`
- `APP_URL=http://127.0.0.1:9501`
- `MINE_ACCESS_TOKEN` は必要になるまで空のまま

新しい app にコピーした後、最低でも次を置き換えます。

- app 名、DB 名、URL、JWT シークレット
- Redis / MySQL 接続情報
- プラグイン用トークンとデプロイ変数

## テンプレート境界

テンプレートへ同期を保つべき範囲:

- ルート基準ファイル: `composer.json`、`phpstan.neon.dist`、`phpunit.xml.dist`、`.php-cs-fixer.php`
- 起動・デプロイ入口: `bin/`、`Dockerfile`、`docker-compose.yml`、`deploy*.yml`
- フレームワーク基線ディレクトリ: `config/`、`databases/`、`tests/`
- 共通骨格ディレクトリ: `app/Command`、`app/Exception`、`app/Http/Common`、`app/Library`、`app/Repository`、`app/Schema`、`app/Service`

各 app で拡張してよい範囲:

- `app/Http/Api`、`app/Http/Admin`、`app/Model`
- `plugin/**`
- `storage/swagger/**`
- app 専用の `.env`、デプロイ設定、運用スクリプト

テンプレートに残してはいけないもの:

- コミット済み `.env`、端末固有 PATH スクリプト、一時 kill / restart スクリプト
- 実サーバーアドレス、SSH 情報、本番秘密情報
- 単一 app にしか属さない Controller、Migration、Plugin 説明

完全な治理ルールは `../../../docs/backend-governance.md` を参照してください。

## 利用メモ

- 新しい PHP バックエンドを作るときは、まずこのディレクトリを複製します
- 共通基線ディレクトリの変更は、テンプレートへ戻すべきか再評価します
- テンプレート再利用性の確認には `make verify-server SERVER_APPS=app_template` を使います
- フレームワーク機能は MineAdmin と Hyperf の公式ドキュメントに従います
