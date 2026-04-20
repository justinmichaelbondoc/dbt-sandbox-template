# dbt-cse-sandbox-template

A dbt project template for CSEs to quickly spin up isolated sandbox environments when reproducing customer ticket issues.

## What this is

This repo is designed to be used alongside the `cse-test-env` Runlayer skill. When a CSE gets a customer ticket, the skill:
1. Creates a new branch off `main` named `ticket/<id>-<slug>`
2. Pushes any reproduction models to that branch
3. Triggers a dbt Cloud production job run against that branch (no merge to main needed)

Each ticket gets its own isolated branch — `main` stays clean.

## Getting started (one-time setup)

1. Click **"Use this template"** → **"Create a new repository"** and name it exactly `dbt-cse-sandbox`
2. Connect the repo to a new dbt Cloud project pointed at your Snowflake sandbox
3. Create a production environment and a job named exactly **`CSE Sandbox Build`**
4. Connect the `dbt` and `GitHub` MCPs in Runlayer
5. Install the skill: `uvx runlayer skills add cse-test-env`

See the skill docs for full setup instructions.

## Models included

| Model | Strategy | Purpose |
|---|---|---|
| `fct_orders_incremental` | merge | Reproduce merge incremental issues |
| `fct_payments_incremental` | append | Reproduce append incremental issues |
| `fct_orders_delete_insert` | delete+insert | Reproduce delete+insert issues |
| `fct_payments_microbatch` | microbatch | Reproduce microbatch issues |
| `payments_snapshot` | timestamp snapshot | Reproduce snapshot issues |

All models are built on the standard Jaffle Shop + Stripe seed data.

## Branch naming convention

```
ticket/<zendesk-id>-<short-slug>
```

Example: `ticket/118882-node-path-snapshot-regression`
