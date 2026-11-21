# Magento 2 project (Mark Shust Docker)

All commands MUST run through the `bin/` wrappers.
Magento lives in `src/` (the container's `/var/www/html`); paths such as `app/code/`, `generated/` and `var/log/` are relative to it, and so are the `<path>` arguments below.

## Commands
- Magento CLI: `bin/magento <command>` · Composer: `bin/composer <command>`
- Cache: `bin/magento cache:flush` · Reindex: `bin/magento indexer:reindex`
- Docker: `bin/start`, `bin/stop`, `bin/restart` · DB: `bin/mysql`, `bin/mysqldump`
- Unit tests: `bin/test/unit <path>` (where `bin/test/unit` is missing: `bin/cli vendor/bin/phpunit -c dev/tests/unit/phpunit.xml.dist <path>`) · Functional: `bin/mftf`
- Lint: `bin/phpcs <path>` (Magento2 standard), auto-fix `bin/phpcbf <path>` · Static analysis: `bin/analyse <path>` (PHPStan)
- Logs: `bin/log` or `var/log/system.log`
- Permissions: `bin/fixperms` · Deep cache clean: `bin/redis redis-cli flushall`
- DI errors: suggest `rm -rf generated/code/*`
- Developer mode: never run `setup:static-content:deploy`

## Headless
- Magento runs headless with an external frontend: prioritize GraphQL and REST; no blocks/templates/themes unless asked
- GraphQL resolvers must be stateless and performant

## Structure
- Custom modules in `app/code/Vendor/Module`
- New module: `registration.php` + `etc/module.xml`, then `bin/magento setup:upgrade`

## Review
- Before finishing a task, delegate the review to the `magento-code-reviewer` subagent
  (not the generic feature-dev code-reviewer)

@magento2-php-style.md

