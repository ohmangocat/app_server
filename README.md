中文 | [English](./README-en.md) | [日本語](./README-ja.md)

# app_template 后端模板

`apps/app_template/app_server` 是仓库内新 PHP 服务的模板基线。

它只保留 MineAdmin / Hyperf 的公共骨架、统一命令入口与可复制的本地示例，不承载任何业务实现、真实环境文件或一次性脚本。

## 环境要求

- PHP >= 8.1
- Composer
- Swoole >= 5.0
- MySQL / Redis
- 需要的 PHP 扩展以 `composer.json` 为准

## 初始化

在当前目录执行：

```bash
composer install
cp .env.example .env
```

如需快速拉起本地依赖，可执行：

```bash
docker compose up -d mysql redis
```

如果依赖、扩展或本地环境缺失，后续 `analyse` / `test` / `dev` 都会直接失败。

## 标准命令

当前已提供独立仓可复用的本地命令面，优先在 `app_server` 目录内执行：

```bash
make install
make dev
make analyse
make test
make format-check
make verify
```

其中：

- `make dev` 等价于 `composer dev`
- `make analyse` 等价于 `composer analyse`
- `make test` 等价于 `composer test`
- `make format-check` 等价于 `vendor/bin/php-cs-fixer fix --dry-run --diff`
- `make verify` 会顺序执行 `analyse + test + format-check`

如果仍处于 monorepo 联调阶段，也可以从仓库根目录执行统一入口：

```bash
make server SERVER_ACTION=list SERVER_APPS=app_template
make server SERVER_ACTION=dev SERVER_APPS=app_template
make server SERVER_ACTION=analyse SERVER_APPS=app_template
make server SERVER_ACTION=test SERVER_APPS=app_template
make server SERVER_ACTION=format-check SERVER_APPS=app_template
make verify-server SERVER_APPS=app_template
```

等价底层命令定义在根 `config/backend_services.json`：

- `dev` → `composer dev`
- `analyse` → `composer analyse`
- `test` → `composer test`
- `format-check` → `vendor/bin/php-cs-fixer fix --dry-run --diff`

## 配置示例

`.env.example` 仅保留可本地启动的占位配置：

- `APP_NAME=app_template`
- `DB_DATABASE=app_template`
- `APP_URL=http://127.0.0.1:9501`
- `MINE_ACCESS_TOKEN` 默认为空，按需自行填写

复制模板到新 app 后，优先替换：

- app 名称、数据库名、URL、JWT 密钥
- Redis / MySQL 连接信息
- 插件访问令牌与部署环境变量

## 模板边界

必须对齐到模板的范围：

- 根级基础文件：`composer.json`、`phpstan.neon.dist`、`phpunit.xml.dist`、`.php-cs-fixer.php`
- 启动与部署入口：`bin/`、`Dockerfile`、`docker-compose.yml`、`deploy*.yml`
- 框架基线目录：`config/`、`databases/`、`tests/`
- 公共骨架目录：`app/Command`、`app/Exception`、`app/Http/Common`、`app/Library`、`app/Repository`、`app/Schema`、`app/Service`

允许新 app 自行扩展的范围：

- `app/Http/Api`、`app/Http/Admin`、`app/Model`
- `plugin/**`
- `storage/swagger/**`
- 新 app 自己的 `.env`、部署配置与运维脚本

模板内不应保留：

- 已提交的 `.env`、本机 PATH 注入脚本、临时 kill / restart 脚本
- 真实服务器地址、SSH 登录信息、生产密钥
- 针对单个 app 的业务控制器、业务迁移、业务插件说明

完整治理规则见 `../../../docs/backend-governance.md`。

## 使用建议

- 新 app 初始化后端时，优先复制本目录，再替换 app 专属环境和业务实现
- 修改 `config/`、`tests/`、`app/Repository`、`app/Service` 等公共基线目录后，评估是否应同步回收到模板
- 需要验证模板可复用性时，执行 `make verify-server SERVER_APPS=app_template`
- 需要查框架能力时，遵循 MineAdmin 与 Hyperf 官方文档
