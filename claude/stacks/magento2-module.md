# Magento 2 composer module (standalone repo)

## Execution context
- No Magento install here: `bin/magento` does not exist in this directory
- Unit tests: `vendor/bin/phpunit` (if composer dependencies are installed)
- To see changes, the module is linked into a local Mark Shust Docker project as a path repository:
  - `bin/composer config repositories.local path /absolute/path/to/this/module`
  - `bin/composer require vendor/module-name:@dev`
  - then, from the Magento project: `bin/magento setup:upgrade` or `bin/magento setup:di:compile`; if PHP changes don't show up, clear its `generated/`

## Module rules
- Keep `registration.php`, `etc/module.xml` and `composer.json` in sync (same Vendor_Module)
- `composer.json` PSR-4 namespace must match the folder structure
- Releasing: bump `version` in `composer.json`, update `db_schema.xml` if needed

## Quality
- Before each commit: `/review`; use `/simplify` on complex classes and service contracts
- Before finishing a task, delegate the review to the `magento-code-reviewer` subagent
  (not the generic feature-dev code-reviewer)

@magento2-php-style.md
