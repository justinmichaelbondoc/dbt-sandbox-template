# dbt-sandbox-template

A dbt project template for reproducing dbt issues in an isolated sandbox environment. Works for any dbt Labs team member — CSEs, SWEs, SAs, PS.

## What this is

This repo is designed to be used alongside the `dbt-sandbox-repro` Runlayer skill. When you hit a dbt issue you need to reproduce, the skill:
1. Creates a new branch scoped to the issue
2. Pushes any reproduction models to that branch
3. Triggers a dbt Cloud production job run against that branch (no merge to main needed)

Each issue gets its own isolated branch — `main` stays clean.

## Getting started (one-time setup)

1. Click **"Use this template"** → **"Create a new repository"** and name it exactly `dbt-sandbox`
2. Connect the repo to a new dbt Cloud project pointed at your Snowflake sandbox
3. Create a production environment and a job named exactly **`Sandbox Build`**
4. Connect the `dbt` and `GitHub` MCPs in Runlayer
5. Install the skill: `uvx runlayer skills add dbt-sandbox-repro`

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

Branches are named based on the source of the issue:

| Source | Format | Example |
|---|---|---|
| Zendesk ticket | `ticket/<id>-<slug>` | `ticket/12345-incremental-merge-issue` |
| Jira issue | `jira/<key>-<slug>` | `jira/ENG-1234-microbatch-batch-size` |
| GitHub issue/PR | `gh/<number>-<slug>` | `gh/567-snapshot-not-updating` |
| Plain description | `repro/<slug>` | `repro/incremental-duplicate-rows` |
