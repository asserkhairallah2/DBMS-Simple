# Charity DBMS (Simple)

A small, easy-to-read Oracle SQL project for managing charity donations.

## What's inside

- `sql/01_schema.sql` - creates the tables
- `sql/02_seed.sql` - inserts sample data
- `sql/03_queries.sql` - example reports

## Tables

1. **donors** - people who donate
2. **campaigns** - fundraising campaigns
3. **donations** - money given by donors to campaigns
4. **aid_payments** - money given to beneficiaries

## How to run

Run the scripts in order in Oracle SQL*Plus or SQL Developer:

```sql
@sql/01_schema.sql
@sql/02_seed.sql
@sql/03_queries.sql
```

## Notes

- Designed for Oracle Database.
- Kept small on purpose so the schema and queries are easy to follow.
