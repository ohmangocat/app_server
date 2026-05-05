COMPOSER ?= composer
PHP_CS_FIXER ?= vendor/bin/php-cs-fixer

.PHONY: install dev analyse test format-check verify

install:
	$(COMPOSER) install

dev:
	$(COMPOSER) dev

analyse:
	$(COMPOSER) analyse

test:
	$(COMPOSER) test

format-check:
	$(PHP_CS_FIXER) fix --dry-run --diff

verify:
	$(MAKE) analyse
	$(MAKE) test
	$(MAKE) format-check
