# Dripe — Agent Instructions

## Mission

Build a **deliberately broken, legacy, multi-language, locally runnable payment platform lab** named **Dripe**.

This repository is **not** intended to be a clean, modern, best-practice demo. It is intended to simulate a real, long-lived, badly evolved enterprise payment system that has accumulated technical debt over many years across multiple languages, broken deployment flows, shared databases, outdated documentation, inconsistent naming, duplicated business logic, poor security posture, weak operational discipline, and partial rewrites.

The purpose of Dripe is to help engineers:

- practice rescuing legacy systems
- prove skill when transitioning between languages
- learn debugging in chaotic codebases
- learn safe stabilization before modernization
- practice refactoring without rewriting everything
- practice architecture rescue, DevOps hardening, and data migration
- produce portfolio-worthy proof of work for interviews

This is a **teaching ground for real engineering problems**, not a toy app, not a tutorial CRUD, and not a clean reference architecture.

---

## Core Product Idea

Dripe is a **Stripe-like but deliberately broken payment platform**.

It should support business concepts such as:

- merchants
- customers
- payment intents or charge requests
- wallets or balances
- ledger entries
- payouts
- refunds
- disputes
- webhook delivery
- settlement batches
- reconciliation jobs
- audit and ops corrections
- reporting
- risk flags

It should feel like a company once tried to build a serious payment platform, but over time:

- many teams touched it
- rewrites were started and abandoned
- multiple languages were introduced
- old code was never fully removed
- several “temporary fixes” became permanent
- the database became a shared dumping ground
- runtime and deployment choices froze in time

---

## Critical Design Philosophy

### Do not build a clean modular architecture.

This repository must look like a **historically evolved mess**.

It must **not** start from a well-designed microservice architecture.
It must **not** have clean domain boundaries from day one.
It must **not** use polished package layout or modern naming consistency.

Instead, it must feel like:

- a company started with PHP
- then added scripts
- then added workers
- then added another language for performance
- then added another for reporting
- then a failed rewrite
- then emergency patch scripts
- then operational tools
- then someone tried to “modernize” parts of it without finishing

The repository itself should be understandable enough to clone and run, but the project structure inside it should be chaotic.

### Prioritize this evolution path:

1. **Broken original state**
2. **Stabilized but still ugly**
3. **Refactored and partially isolated**
4. **Modernized later**

Do **not** make modernization the first goal.

The system should first be fixable **in place**, even on old runtimes, before users decide to upgrade versions, replace frameworks, split databases, or redesign architecture.

---

## Local-Only Disaster Lab Constraints

This project must remain a **local learning lab**.

It must be designed to run locally with Docker. It must not encourage deployment as a public unsafe service.

### Required safety posture for the lab

- Bind services to localhost where practical.
- Use clearly fake credentials and fake payment integrations.
- Do not include real secrets.
- Do not include real exploit payloads or public attack instructions.
- Include insecure patterns for educational identification and repair, but keep the project framed as a lab.
- Default all examples to local development only.
- Avoid one-click public deployment instructions.

The repo may contain vulnerabilities and bad practices for educational purposes, but the implementation should be framed as a contained environment for detection, mitigation, and refactoring.

---

## Required Languages

The repository must include all of the following languages in meaningful ways:

- PHP
- Go
- Rust
- C++
- C
- C#
- Java
- JavaScript
- Python

Do not include these languages as empty placeholders. Each one must exist for a plausible historical reason.

### Suggested historical ownership by language

- **PHP**: primary legacy admin, checkout, old API, random utility scripts, cron jobs
- **JavaScript**: old dashboard/frontend assets, admin pages, legacy client-side behavior, possibly one old Node helper
- **Python**: reconciliation scripts, imports, exports, fraud/risk batch jobs, data cleanup
- **Go**: payout worker, webhook dispatcher, retry processor, event consumer
- **Rust**: log integrity tool, validator, partial rewrite experiment, ledger consistency checker
- **Java**: settlement engine, partner integration, older “enterprise” billing component
- **C#**: reporting/export service, internal ops support utility
- **C++**: old receipt parser, token or signature parser, binary format support tool
- **C**: ancient CLI utility, checksum helper, file queue repair utility, or small daemon-like helper

Not all of these components need to be equally important in v1, but they must exist in the repo in ways that feel organic and historical.

---

## Runtime Philosophy

Use **old and unpleasant environments** where appropriate.

The goal is to emulate true legacy pain.

### Strong preference

- PHP 5.4-era style and preferably a real PHP 5.4 runtime through Docker if feasible
- older Ubuntu or other old base images when technically possible in a contained Docker setup
- outdated library versions
- old package managers or build scripts where appropriate
- old conventions and bad tooling assumptions

### But also maintain one rule

The project still needs to be **runnable enough** that users can work on it.

Do not make the environment so broken that the challenge becomes “how to find ancient images for three days.”

The goal is:

- authentic legacy behavior
- painful but possible startup
- reproducible local environment
- heavy technical debt
- not total impossibility

If exact ancient runtimes become operationally impossible in some cases, emulate the coding style and project smell of those eras while keeping containers runnable.

---

## Project Structure Requirements

Do **not** use clean structure like:

- `src/Controllers`
- `src/Services`
- `src/Domain`
- `apps/ledger-service`
- `modules/payments`
- `packages/core`

That is too modern and too organized.

Instead, create a **messy but believable** structure.

### Acceptable top-level examples

Use folders like these, with partial overlap and confusion:

- `admin/`
- `api/`
- `api2/`
- `old_api/`
- `checkout/`
- `pay/`
- `payout/`
- `payout_new/`
- `billing/`
- `settlement/`
- `reports/`
- `reports2/`
- `recon/`
- `jobs/`
- `cron/`
- `scripts/`
- `scripts_old/`
- `util/`
- `utils/`
- `common/`
- `shared/`
- `include/`
- `includes/`
- `vendor_local/`
- `ext/`
- `native/`
- `cpp/`
- `ctools/`
- `java/`
- `java_old/`
- `cs/`
- `golang/`
- `rust/`
- `py/`
- `js/`
- `web/`
- `public/`
- `dashboard/`
- `docs/`
- `docs_old/`
- `docs_outdated/`
- `sql/`
- `dumps/`
- `temp/`
- `tmp/`
- `uploads/`
- `backups/`
- `misc/`
- `test/`
- `test_old/`
- `experiments/`
- `final/`
- `final2/`
- `final_working/`

The exact list can vary, but the spirit must match: **organic sprawl, duplicates, dead ends, abandoned rewrites, unclear ownership**.

### File naming should also be chaotic

Examples:

- `charge.php`
- `refund_now.php`
- `merchant_edit.php`
- `payment_submit.php`
- `manual_payout.php`
- `daily_settlement.php`
- `billing_final.php`
- `billing_final2.php`
- `billing_fixed.php`
- `router_v2.php`
- `bootstrap_old.php`
- `fix-final.sh`
- `fix-final-v2.sh`
- `backup_before_fix.sql`
- `TODO_REFACTOR.txt`

This codebase must feel real, not random. It should look like history, not parody.

---

## Database Philosophy

Start with a **shared database disaster**.

Use one primary relational database for v1, with poor ownership boundaries and years of accumulated confusion.

### Database smell requirements

- multiple subsystems write into the same database
- weak or inconsistent foreign keys
- duplicate tables or near-duplicate concepts
- columns with overlapping meaning
- poor indexing
- heavy reporting on the transactional database
- audit data mixed with business data
- old tables never removed
- temporary tables made permanent
- naming inconsistency everywhere

### Table naming examples

- `users`
- `user_data`
- `user_details`
- `merchant`
- `merchants`
- `merchant_info`
- `transactions`
- `payments`
- `payment_transactions`
- `ledger`
- `ledger_entries`
- `logs`
- `activity_logs`
- `audit`
- `audit_log_new`
- `temp_refunds`

### Column naming smell examples

- `status`
- `state`
- `payment_status`
- `amount`
- `total_amount`
- `final_amount`
- `real_amount`

The initial state should make people think carefully about migration, ownership, and consistency.

---

## Business Logic Smell Requirements

Business logic must be duplicated and scattered.

Examples:

- refund rules partially implemented in PHP checkout code
- payout retry behavior duplicated in Go worker and Python reconciliation script
- admin “manual correction” flow bypasses normal ledger logic
- Java settlement applies slightly different rounding than PHP
- C# reporting computes totals differently from Python export scripts

The same concept should appear in multiple places with slight differences.

This is essential. The challenge is not just fixing one bug. The challenge is realizing that the system has **multiple inconsistent sources of truth**.

---

## Brokenness Categories to Include

The repo must intentionally include problems in these categories.

### 1. Functional bugs

Examples:

- duplicate payout processing
- incorrect refund state transitions
- negative balance edge cases
- partial charge completion without proper rollback
- webhook delivery retried incorrectly
- dashboard showing stale or wrong totals

### 2. Legacy code quality problems

Examples:

- giant files
- procedural code mixed with pseudo-OOP
- copied logic in multiple folders
- global variables
- include chains no one understands
- fragile bootstrap order
- functions that do SQL, validation, rendering, and side effects in one place

### 3. Performance problems

Examples:

- N+1 style access patterns in PHP
- reporting full scans on hot tables
- large CSV imports row-by-row
- expensive reconciliation loops in Python
- retry storms in Go worker
- memory-heavy data loading
- poorly compiled native helpers

### 4. Security posture problems

Include educationally poor practices that users should detect and fix, such as:

- weak secret handling
- over-permissive admin actions
- missing authorization boundaries
- unsafe upload assumptions
- insecure internal-only assumptions
- excessive error leakage
- sloppy config defaults
- unsafe local scripts
- poor container hardening

Keep these framed for local lab use, not as public offensive examples.

### 5. DevOps and operations problems

Examples:

- outdated Ubuntu base image
- containers doing too much
- root users in containers
- broken or misleading health checks
- oversized images
- wrong startup assumptions
- `depends_on` abused as readiness
- duplicated env files
- no clear rollback path
- partial CI that nearly works
- logs that are useless or too verbose

### 6. Data and architecture problems

Examples:

- one shared relational database
- reporting on primary DB
- poor ownership of tables
- mixed transactional and analytical use
- ad hoc scripts modifying production-like data paths
- no event ownership boundaries
- “v2” rewrite folder that never replaced “v1”

### 7. Documentation rot

Examples:

- outdated README
- old runbooks
- conflicting docs
- environment variables missing from docs
- architecture docs that no longer match reality
- old notes that are more useful than current docs

---

## Dripe Domain Flows

Implement believable business flows for a payment platform.

### Minimum conceptual flows

1. Merchant onboarding or merchant registration
2. Customer payment initiation
3. Charge processing
4. Ledger recording
5. Refund processing
6. Payout scheduling
7. Settlement batch processing
8. Webhook delivery
9. Reconciliation job
10. Reporting and exports
11. Manual admin correction path
12. Risk or dispute flagging

These do not all need to be polished or fully correct. In fact, they should not be. They should partially work, partially fail, and partially conflict.

### Important consistency expectations

The system should feel serious enough that mistakes matter:

- duplicate payouts are bad
- ledger mismatches are bad
- refunds must not silently lose accounting intent
- admin shortcuts are dangerous
- failed webhooks create downstream drift
- reporting must not become the source of truth

---

## Docker and Infrastructure Requirements

The full lab must be runnable through Docker-based tooling.

### Required goals

- isolate ugly old runtimes from the host
- allow easy reset of the environment
- support different startup modes
- simulate bad deployments and old infra choices
- avoid destroying the user’s local machine

### Recommended startup profiles

Provide multiple startup profiles or compose variants:

- **original**: broken-ish initial state, old runtimes, minimal stabilization
- **stabilized**: enough fixes so the system can be worked on productively
- **modernized**: optional later path after users refactor and isolate components

### Infrastructure components to consider

- old PHP runtime container
- web server container
- relational DB container
- Redis container for later tasks or partial usage
- message broker for async flow if needed
- Go worker container
- Python job container
- Java/C#/Rust/native tool containers as needed

### Docker anti-patterns to intentionally include in original state

- root containers
- huge images
- unnecessary packages in runtime
- weak health checks
- partial scripts with bad assumptions
- duplicated env loading
- containers that depend on `sleep`
- unclear startup ordering

### But also include a path to improvement

Users should later be able to:

- add health checks
- reduce image sizes
- separate build/runtime
- improve readiness handling
- reduce privileges
- isolate services better
- create cleaner compose profiles

---

## Data Generation Requirements

Do not rely only on slow ORM seeders.

Use data generation that supports fast setup and large datasets.

### Preferred options

- SQL dumps
- generated CSV or JSONL
- synthetic data generator scripts
- snapshot datasets with small/medium/large variants

### Requirements

- include dirty data
- include duplicates where believable
- include nulls and edge cases
- include inconsistent history where realistic
- include large enough data to expose poor queries

### Suggested dataset modes

- **small**: laptop-friendly
- **medium**: more realistic
- **large**: stress mode

The point is not just size. The point is to expose legacy assumptions and architectural pain.

---

## Task System Requirements

The repository must be paired with a substantial task system.

The task system should simulate a real engineering backlog.

### Task philosophy

Tasks should not say things like:

- “Refactor this function”
- “Clean up the code”

Instead, tasks should look like real work tickets.

### Each task should include

- title
- context
- current symptoms
- expected outcome
- constraints
- deliverables
- optional verification signals
- tags for language, domain, difficulty, and type

### Example task categories

- bugfix
- stabilization
- refactor
- performance
- security hardening
- DevOps recovery
- data migration
- documentation rescue
- architecture rescue
- incident analysis
- no-downtime change

### Important tracks to support

- PHP legacy rescue track
- Go transition track
- Python reconciliation track
- DevOps recovery track
- data migration track
- architecture rescue track
- interview proof track

### Very important

Users must be able to focus on one area without fixing the whole universe.

For example:

- a PHP engineer can stabilize the PHP core
- a Go-focused engineer can improve payout workers
- a DevOps-focused engineer can clean container setup and deployment flow
- an architecture-focused engineer can define separation boundaries and migration plans

---

## Proof-of-Work Requirements

The repo should support users who want to show their work to employers.

Add or generate templates for:

- summary of focus area
- completed tasks
- architecture notes
- benchmark notes
- security notes
- interview narrative

### The goal

A user should be able to say:

> I worked mainly in PHP, but I used Dripe to prove I could operate in a Go-heavy reliability domain. I focused on payout processing, retry control, idempotency, logging, and health checks, and I documented the architectural follow-up work I would do next.

This should be a supported path, not an accidental side effect.

---

## Historical Story the Repo Should Tell

The repo should feel like this story happened:

1. A small payment platform started in old PHP.
2. Business grew faster than the engineering discipline.
3. Reporting was bolted on directly against the main DB.
4. Cron scripts were added for nightly jobs.
5. Go was introduced for worker throughput.
6. Python was introduced for reconciliation and imports.
7. Java was introduced for an integration or settlement sub-system.
8. C# was added by another team for reporting/exports.
9. Rust was added as a modern experiment but not fully adopted.
10. C and C++ helpers remained because nobody wanted to replace them.
11. A “v2” rewrite started and was never finished.
12. Documentation drifted badly.
13. Infra was patched repeatedly but never rationalized.

Every piece of the repo should reinforce this story.

---

## What the Agent Must Create in v1

Build an initial version of the repo with these broad outputs:

### 1. Repository scaffold

A chaotic but believable multi-language repo with the intended domain and historical sprawl.

### 2. Dockerized local lab

Enough setup to run a broken initial state locally.

### 3. Broken baseline implementation

Not everything must work.
Some parts should partially work, some should fail, some should conflict.

### 4. Shared relational database

With ugly schema and enough data to expose pain.

### 5. Multiple language touchpoints

Each required language should appear in a plausible role.

### 6. Outdated documentation

Conflicting, incomplete, and stale docs should exist.

### 7. Task scaffolding

Seed the repo with a first meaningful backlog structure.

### 8. Stabilization path

Make it possible for future users to gradually fix and modernize without rewriting everything immediately.

---

## Implementation Guidance for “Bad but Believable” Code

### PHP

Make PHP the dominant legacy language.

Use patterns such as:

- procedural files
- `include` and `require` chaos
- old-style helper files
- mixed HTML/PHP templates
- direct SQL calls
- weak separation of concerns
- duplicated validation and business rules
- poor bootstrap layering

### Go

Go should feel like a throughput or worker rescue attempt.

Include issues such as:

- retry confusion
- duplicate event handling
- weak idempotency
- partial logging discipline
- inconsistent config loading
- mixed error-handling quality

### Python

Python should feel like scripts that became critical.

Include issues such as:

- giant recon scripts
- row-by-row processing
- inconsistent exports
- direct DB assumptions
- weak test coverage
- strange one-off maintenance scripts

### Java

Java should feel like older enterprise code.

Include issues such as:

- large mutable classes
- older configuration style
- duplicated settlement logic
- partner integration weirdness

### C#

C# should feel like a separate internal toolchain.

Include issues such as:

- reporting logic that diverges from source flows
- batch export assumptions
- partial ops tooling

### Rust

Rust should feel like a modern experiment or a newer integrity tool.

Include issues such as:

- not fully integrated into the whole platform
- partially duplicated validation logic
- strong implementation but weak adoption

### C++

C++ should feel like legacy native code nobody wants to rewrite.

### C

C should feel ancient and dangerous but still depended on.

### JavaScript

JavaScript should feel like years of frontend drift:

- old admin scripts
- partial dashboard rewrite
- stale asset assumptions
- direct reliance on unstable endpoints

---

## What Not to Do

Do not turn this into:

- a clean microservices demo
- a modern DDD showcase
- a neat monolith example
- a polished portfolio app
- a feature-complete SaaS product
- a rewrite-first exercise
- a language syntax tutorial

This project must stay focused on:

- historical mess
- rescue work
- stabilization under constraints
- safe refactoring
- practical modernization later

---

## Deliverable Style for the Agent

The agent should produce:

- a repository structure
- starter code in the required languages
- Docker-based setup
- dirty datasets and setup scripts
- baseline docs including stale docs
- a first backlog or task definition structure
- clear explanation of what is intentionally broken
- enough runnable behavior to support iterative fixes

The agent must prefer **believable chaos over random nonsense**.

Every ugly decision should feel like something that might actually exist in a long-lived company system.

---

## Final Success Criteria

The output is successful if:

- the repo feels like a real, broken payment company codebase
- the codebase is painful but understandable
- the environment is Dockerized and locally reproducible
- the system contains meaningful multi-language history
- the database is clearly a shared legacy disaster
- the domain is serious enough for production-like reasoning
- users can choose rescue, refactor, migration, or modernization paths
- the repo can support interview-quality proof of engineering skill

The output is unsuccessful if:

- it is too clean
- it is too fake
- it is too random
- it is too impossible to run
- it becomes a meme instead of a believable engineering lab

---

## Instruction to the Agent

Create Dripe as a **deliberately broken, legacy-first, multi-language, Dockerized payment disaster lab**.

Preserve the following priority order:

1. believable historical chaos
2. local reproducibility
3. serious payment-domain logic
4. broken but fixable behavior
5. room for stabilization and later modernization

Do not optimize for elegance.
Optimize for **realistic legacy pain with educational value**.

