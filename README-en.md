[中文](./README.md) | English | [日本語](README-ja.md)

# app_template Backend Template

`apps/app_template/app_server` is the reusable PHP backend baseline for new apps in this monorepo.

It keeps only the shared MineAdmin / Hyperf skeleton, the standard command entrypoints, and local-safe examples. It must not carry app-specific business code, committed environment files, or one-off maintenance scripts.

## Requirements

- PHP >= 8.1
- Composer
- Swoole >= 5.0
- MySQL / Redis
- Required PHP extensions are defined in `composer.json`

## Bootstrap

Run inside this directory:

```bash
composer install
cp .env.example .env
```

To start local dependencies quickly:

```bash
docker compose up -d mysql redis
```

If extensions or dependencies are missing, `analyse`, `test`, and `dev` will fail immediately.

## Standard Commands

Use the monorepo entrypoints from the repository root:

```bash
make server SERVER_ACTION=list SERVER_APPS=app_template
make server SERVER_ACTION=dev SERVER_APPS=app_template
make server SERVER_ACTION=analyse SERVER_APPS=app_template
make server SERVER_ACTION=test SERVER_APPS=app_template
make server SERVER_ACTION=format-check SERVER_APPS=app_template
make verify-server SERVER_APPS=app_template
```

Equivalent local commands are defined in `config/backend_services.json`:

- `dev` → `composer dev`
- `analyse` → `composer analyse`
- `test` → `composer test`
- `format-check` → `vendor/bin/php-cs-fixer fix --dry-run --diff`

## Config Example

`.env.example` intentionally keeps only placeholder-safe defaults:

- `APP_NAME=app_template`
- `DB_DATABASE=app_template`
- `APP_URL=http://127.0.0.1:9501`
- `MINE_ACCESS_TOKEN` stays empty until you really need it

After copying this template into a new app, replace at least:

- app name, database name, URL, JWT secret
- Redis / MySQL connection settings
- plugin access tokens and deployment variables

## Template Boundaries

Must stay aligned with the template:

- root baseline files: `composer.json`, `phpstan.neon.dist`, `phpunit.xml.dist`, `.php-cs-fixer.php`
- runtime and deployment entrypoints: `bin/`, `Dockerfile`, `docker-compose.yml`, `deploy*.yml`
- framework baseline directories: `config/`, `databases/`, `tests/`
- shared skeleton directories: `app/Command`, `app/Exception`, `app/Http/Common`, `app/Library`, `app/Repository`, `app/Schema`, `app/Service`

Allowed to diverge in each app:

- `app/Http/Api`, `app/Http/Admin`, `app/Model`
- `plugin/**`
- `storage/swagger/**`
- app-local `.env`, deployment files, and operations scripts

Must not stay in the template:

- committed `.env`, machine-specific PATH scripts, temporary kill / restart scripts
- real server addresses, SSH credentials, production secrets
- business controllers, migrations, or plugin docs that only belong to one app

See `../../../docs/backend-governance.md` for the full governance rules.

## Usage Notes

- Copy this directory first when bootstrapping a new PHP backend
- Re-evaluate whether changes under shared baseline directories should be synced back into the template
- Run `make verify-server SERVER_APPS=app_template` to validate template reusability
- Follow MineAdmin and Hyperf official docs for framework capabilities
