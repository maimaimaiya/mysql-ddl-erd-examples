# MySQL DDL → ER Diagram Examples

A small collection of clean, normalized **MySQL 8.0+ `CREATE TABLE` schemas** for computer science coursework, database design practice, and quick ER diagram testing.

## Included Schemas

| File | Tables | Relationships Demonstrated |
|---|---:|---|
| [`schemas/library_management.sql`](schemas/library_management.sql) | 5 | 1:N (`books → loans`, `members → loans`), M:N (`books ↔ authors` via `book_authors`), composite PK, `ON DELETE RESTRICT` |
| [`schemas/hospital_management.sql`](schemas/hospital_management.sql) | 6 | 1:N (`departments → doctors`, `appointments → prescriptions`), 1:1 (`appointments ↔ invoices` via `UNIQUE FK`) |
| [`schemas/course_enrollment.sql`](schemas/course_enrollment.sql) | 5 | M:N (`course_sections ↔ students` via `enrollments`), unique multi-column key, `CHECK` constraint |
| [`schemas/ecommerce_orders.sql`](schemas/ecommerce_orders.sql) | 5 | Order/line-item snapshotting (`order_items`), payments audit table, composite indexes |

## Visualize These Schemas (Tool-Neutral Options)

Pick whichever modeling workflow fits your needs:

- **[MySQL Workbench](https://www.mysql.com/products/workbench/)** — Free desktop reverse engineering directly from a live MySQL instance (GPL).
- **[drawDB](https://www.drawdb.app/)** — Open-source browser ER diagrammer with MySQL DDL import/export.
- **[dbdiagram.io](https://dbdiagram.io/)** — Popular DSL-first database diagramming tool (DBML; Freemium).
- **[AIDrawTool ER Diagram Generator](https://aidrawtool.com/er-diagram-generator)** *(maker disclosure: maintained by this repo's author)* — Proprietary Freemium browser tool that parses MySQL DDL locally in browser memory and switches between Crow's Foot ER, Chen ER, and Entity Attributes views (free local editing & watermarked PNG `3/day` guest / `8/day` signed-in; `$2.99` 7-Day Pass / Pro for SVG & Draw.io XML). Includes preloaded [Library Management ER](https://aidrawtool.com/library-management-system-er-diagram) and [Hospital Management ER](https://aidrawtool.com/hospital-management-system-er-diagram) pages.

## Usage

```bash
mysql -u root -p -e "CREATE DATABASE library_demo;"
mysql -u root -p library_demo < schemas/library_management.sql
```

Or paste any file from `schemas/` directly into your preferred SQL-to-ERD tool.

## License

MIT License — see [LICENSE](LICENSE). Pull requests adding clean, normalized schemas (with proper FK delete semantics and indexes) are welcome.
