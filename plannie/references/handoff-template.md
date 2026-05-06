# Handoff Template

Use this reference when writing the final Markdown implementation plan.

The final document should be specific to the project. Do not copy this template mechanically if the project calls for different section names, but preserve the intent and level of detail.

The goal is to create a source-of-truth handoff that another engineer or agent can implement without needing the original planning conversation.

## Title

Use a clear title:

```markdown
# <Feature/System> Agent Plan
```

Good examples:

- `# Cloud Run Job Execution Agent Plan`
- `# Alerting System Rebuild Agent Plan`
- `# Tenant Usage Metering Agent Plan`
- `# Billing Migration Agent Plan`

## Purpose

State what the document is, why it exists, and what goal it serves.

Include:

- the system, feature, migration, or rewrite being planned
- the implementation goal
- the product/business goal when relevant
- that the document preserves actual design decisions
- that it is meant for another engineer or agent to execute
- that it should win over earlier compressed summaries if conflicts exist

Useful shape:

```markdown
## Purpose

This document is the implementation handoff for <system/feature>.

It is intentionally decision-faithful. It reflects the choices made during the design conversation, including choices that were considered and rejected.

The goal is to give another agent or engineer a spec they can execute without needing to reinterpret product intent.
```

## Mandatory Architecture References

List project files that must guide implementation.

Examples:

- architecture guidelines
- README files
- service/controller examples
- schema files
- route files
- queue/worker files
- existing related services
- existing UI feature examples
- existing tests

Use links when writing inside a repo.

After listing files, add a short “what this means in practice” section.

Example:

```markdown
## Mandatory Architecture References

The implementing agent must follow these files:

- [ARCHITECTURE_GUIDELINES.md](...)
- [queue-service.ts](...)
- [run-executor-service.ts](...)
- [schema.ts](...)

### What this means in practice

- `app.ts` remains composition-root only
- controllers stay thin
- services own business logic
- persistence uses the project’s standard abstraction by default
- long-running work stays out of request handlers
```

## Current System Rechecked

Summarize the current implementation based on repo inspection.

This section matters because it prevents the final plan from becoming generic cloud/product theory.

Include:

- runtime/process shape
- current request/worker/data flow
- current persistence model
- current queue/scheduler/job model, if relevant
- key files and what they do
- current pain point or limitation
- what should stay unchanged

Recommended subsections:

```markdown
## Current System Rechecked

### Current process shape

### Current data flow

### Current async/worker flow

### Current heavy or risky part

### What should stay unchanged
```

Keep the recap factual. If uncertain, say what was inferred from files and what still needs confirmation.

## Product Or Architecture Direction

Describe the intended new shape in plain language.

Include:

- what changes
- what stays the same
- source of truth
- runtime/deployment ownership
- important boundaries
- why this direction fits the product goal

This section should be understandable to a non-specialist stakeholder.

Useful shape:

```markdown
## Target Architecture

The new architecture keeps <existing piece> but changes <specific behavior>.

Final flow:

1. ...
2. ...
3. ...
```

## Design Plan

Include this section only when the planned work touches HTML, frontend templates, visible UI copy, CSS, layout, or visual design.

Keep it concise and decision-faithful. It should reflect the small `Design Plan` Q&A section, not invent a full design system.

Include:

- page or component surface affected
- visual density and layout direction
- existing UI pattern or shell to match
- visible copy tone
- responsive expectations
- explicit design non-goals

Useful shape:

```markdown
## Design Plan

The UI should <match existing pattern / use compact admin density / use a minimal confirmation layout>.

Locked design choices:

- ...

Rejected:

- ...
```

## Decisions Locked In

Create numbered decision sections. This is the heart of the handoff.

For each decision, include:

- final decision
- rejected options when useful
- reason
- implementation implications
- product or operational implications when relevant

Use the actual wording and intent from the user’s answers.

Example:

```markdown
### 1. Dispatcher runs on the backend VM

Final decision:

- dispatcher runs beside the backend API

Rejected:

- separate VM
- managed worker pool

Reason:

- lowest first implementation cost
- dispatcher is lightweight

Implementation implications:

- existing worker process remains the deployment unit
- heavy execution must still be offloaded elsewhere
```

Decision sections should be specific, not vague.

Good:

- `### 4. Add DISPATCHING run status`
- `### 9. Use one execution timeout`
- `### 16. Bill all completed monitor executions`

Weak:

- `### 4. Status`
- `### 9. Timeout stuff`
- `### 16. Billing`

## Final Product Model

Describe the final components and their responsibilities.

Use one subsection per major component.

Possible components:

- backend/API
- worker/queue
- database
- cache/Redis
- external cloud service
- background job/runtime
- frontend/dashboard
- billing/usage ledger
- admin tooling

For each component, say what it owns and what it must not own.

Example:

```markdown
### Backend API

Owns:

- request validation
- user-facing commands
- queue creation

Does not own:

- long-running execution
- direct billing reconciliation
```

## Data Or Schema Changes

List all expected schema changes.

Include:

- new tables
- changed tables
- enum changes
- indexes
- uniqueness constraints
- source-of-truth rules
- generated model expectations
- migration notes

If the repo uses generated models, state the model regeneration workflow.

Suggested subsections:

```markdown
## Data Or Schema Changes

### Schema workflow

### New table: <name>

### Updated table: <name>

### Enum changes

### Indexes and constraints
```

For each table, list fields and why they exist.

Example:

```markdown
### `usage_events`

Purpose:

- billing and usage ledger

Fields:

- `tenantId`
- `runId`
- `billableMinutes`
- `tenantCharge`

Rules:

- one chargeable event per run
- failed platform execution is not chargeable
```

## Backend Interface Expectations

Include this when APIs, controllers, services, or commands are affected.

Describe expected capabilities without over-prescribing method names unless the method names are part of the decision.

Include:

- new APIs
- changed APIs
- service methods
- worker entrypoints
- CLI/process entrypoints
- internal service boundaries

Keep architecture layering aligned to the project guidelines.

## Runtime And Environment

List environment variables, execution modes, credentials, deployment assumptions, and local development behavior.

Separate required and optional values.

Recommended subsections:

```markdown
## Runtime And Environment

### Execution modes

### Required env vars

### Optional env vars

### Local development behavior

### Production behavior
```

Use concrete env var names when decisions are locked.

Do not hide important runtime behavior in prose only.

## Lifecycle Or Flow

For systems with a meaningful lifecycle, describe it step by step.

Examples:

- request lifecycle
- job lifecycle
- billing lifecycle
- alert lifecycle
- deployment lifecycle
- failure/retry lifecycle

Useful shape:

```markdown
## Execution Lifecycle

### Manual run

1. ...

### Scheduled run

1. ...

### Failure path

1. ...
```

This section helps implementers avoid scattering behavior across services.

## Failure, Timeout, And Recovery Rules

Include this when the feature has jobs, external services, billing, scheduling, data migration, or async behavior.

Clarify:

- retry behavior
- no-retry behavior
- timeout values
- stale recovery
- what is user-visible
- what is billable/chargeable, if relevant
- what should be logged
- what should be ignored or deferred

Use clear distinctions:

- product failure vs platform failure
- user error vs system error
- recoverable vs terminal
- chargeable vs non-chargeable

## UI Requirements

Include this only when UI is in scope or future UI shape affects backend data.

Possible subsections:

- page/route
- tabs/views
- list behavior
- filters/search
- forms
- empty states
- permissions
- labels/statuses

If UI is not Phase 1, say what the backend must store so the UI can be built later.

## Permissions And Security

Include when roles, auth, credentials, tenant boundaries, or external cloud permissions matter.

Cover:

- user roles
- service accounts
- tenant scoping
- internal/external auth
- secret handling
- network assumptions
- operations that must be blocked

Do not leave cloud credentials or internal APIs implicit.

## Implementation Guidance

Explain ownership and layering.

Include:

- which services should own which logic
- which files are expected to change
- which existing code should be reused
- where infrastructure wrappers should live
- where not to put logic
- how to preserve local/dev behavior

This section should prevent architecture drift.

Good examples:

- “Queue service owns queue wiring only.”
- “Payment provider API calls live behind a utility service.”
- “The process entrypoint bootstraps and delegates; it does not contain domain logic.”

## Implementation Phases

Break the work into ordered phases.

Use concise phases, but include enough detail that another agent can execute them.

Common phase sequence:

1. schema and generated models
2. config/env parsing
3. core services
4. queue/worker/runtime changes
5. entrypoints/processes
6. API/controller changes
7. UI changes, if in scope
8. tests
9. deployment/docs

Each phase should state what gets built, not just the category.

Example:

```markdown
### Phase 3. Dispatch service

Create `<ServiceName>`.

It should:

- validate config
- check capacity
- create dispatch record
- call provider client
- handle provider failure
```

## Test Requirements

Group tests by behavior.

Prefer the project’s existing test style.

Include:

- happy path
- failure path
- boundary/capacity rules
- permission/tenant scoping
- local/fallback behavior
- retries/timeouts/stale recovery
- billing/usage edge cases
- regression cases for existing behavior that must remain

Useful shape:

```markdown
## Test Requirements

### Service behavior

### Queue/worker behavior

### Schema/persistence behavior

### Failure behavior

### UI behavior
```

Avoid generic test bullets like “test everything.”

## Defaults

Include defaults when the user selected or implied them.

Examples:

- default limits
- default mode
- default timeout
- default pricing
- default form values
- default sorting/filtering

Defaults should be explicit so future implementers do not invent their own.

## Non-Goals

List what must not be included in this version.

Non-goals are important because they prevent future agents from reintroducing rejected complexity.

Include rejected ideas from the Q&A when they are likely to come back.

Example:

```markdown
## Non-Goals

Do not include these in Phase 1:

- replacing the existing queue system
- dynamic autoscaling
- full dashboard UI
- provider billing export
```

## Open Questions

Only include this section if real unresolved questions remain.

Do not use it as a dumping ground for decisions that were already locked.

For each open question:

- state the question
- explain why it is unresolved
- say when it must be answered

## Plan Self-Review

Always include this section after writing and reviewing the handoff.

Before filling it in:

1. Re-read the temp answer ledger.
2. Re-read the completed Markdown handoff.
3. Check every answered question against the handoff.
4. Patch the handoff if any answer is missing, contradicted, or stale.
5. Make sure revised answers override earlier answers.

Useful shape:

```markdown
## Plan Self-Review

Reviewed against: `/tmp/plannie-<repo-or-topic>-<timestamp>.md`

Result:

- Every answered question is represented in the plan.
- Revised answers override earlier answers.
- Non-goals include rejected complexity from the Q&A.
- No contradictions found between the answer ledger and this handoff.
```

If issues were found and fixed, say that plainly:

```markdown
Result:

- Found missing testing scope from Question 12 and added it to Test Requirements.
- Found stale storage wording from Question 7 and updated Data Or Schema Changes.
- Rechecked the plan after fixes; no remaining contradictions found.
```

## Final Handoff Note

End by saying this document is the source of truth for implementation and supersedes earlier compressed summaries.

Useful shape:

```markdown
## Final Handoff Note

This document should be treated as the source-of-truth handoff for implementing <feature/system>.

If any earlier summarized plan conflicts with this document, this document wins, because it preserves the actual decisions made during the design conversation.
```

## Quality Checklist

Before finalizing the handoff, verify:

- the current system recap is based on actual files
- every user answer is represented in Decisions Locked In
- every answered question is represented somewhere appropriate in the plan
- if HTML/UI is touched, the small Design Plan Q&A is represented in a `Design Plan` section
- rejected complexity is captured in Non-Goals
- architecture references are linked
- implementation phases are ordered
- test requirements match the risky behavior
- local/dev behavior is defined
- failure behavior is explicit
- data ownership is clear
- no section quietly contradicts a locked decision
- the `Plan Self-Review` section names the ledger and reports the review result
