# Magento 2 PHP coding style

## Naming
- Classes CamelCase, methods/variables camelCase, tables/columns snake_case

## PHP
- Magento Coding Standard (PSR-12); compatible with PHP 8.3 and 8.4 (nothing deprecated/removed there)
- `declare(strict_types=1);` at the top of every PHP class; no copyright headers; newline at end of file
- Import all classes with `use` (no FQCNs), sorted alphabetically and grouped by namespace
- Short array syntax `[]`; never nest arrays on a single line, always multi-line
- Constructor injection with constructor property promotion; never use `ObjectManager` directly
- Always declare parameter and return types, except where an interface forbids it (models, resource models, collections)
- Integer getters in models always cast:
  - nullable: `return $this->getData(FIELD) ? (int) $this->getData(FIELD) : null;`
  - required: `return (int) $this->getData(FIELD);`
- Exceptions: never swallow them; add `@throws` to docblocks where relevant
- Docblock on every method of new API interfaces (required by Magento)

## Formatting
- Methods with 0–1 parameters: opening brace on a new line
- Methods with multiple parameters: one parameter per line, with a trailing comma
- No trailing commas anywhere else (arrays, call arguments)
- Blank line between conditions and before `return` (unless it's the only statement in the block)
- Blank line after `parent::__construct(...)`

## Architecture
- Business logic and data transport through service contracts (`Api/` interfaces)
- Plugins/observers over preferences; database changes via `db_schema.xml`
