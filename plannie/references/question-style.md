# Question Style

Use this reference when running the Q&A portion of decision-led planning.

## Initial Detail Request

If the user's first request is too vague to identify what should be planned, ask for a little more detail before starting the planning workflow.

Use a short free-form clarification, not a multiple-choice decision question:

```text
Can you give me a bit more detail about what you want planned? A few lines about the feature, goal, or problem is enough for me to start.
```

Do not show `Question N/T`, choose a heat level, create the ledger, or inspect the repo until there is enough information to identify the planning target.

## Question Format

Ask one question at a time.

Before sending the question, read the temp answer ledger, confirm the question has not already been answered, and append a pending entry with the exact question and options.

Every question header must show progress as `Question N/T`, where:

- `N` is the current question number.
- `T` is the estimated total question count for this planning run, based on the user's chosen heat level.
- Low heat means fewer than 10 decision questions.
- Medium heat means fewer than 20 decision questions.
- High heat means fewer than 30 decision questions.
- Extra heat means 40+ decision questions.
- If scope changes, update `T` in the ledger and use the new value in the next question. Ask the user before exceeding the selected heat band, except for Extra heat where 40+ questions are expected.

## Q&A Sections

Use sectioned Q&A so the final handoff naturally separates product/design choices from implementation choices.

- If the work touches HTML, templates, frontend components, page layout, visible copy, CSS, or visual design, use two sections:
  1. `Design Plan`
  2. `Implementation Plan`
- If the work does not touch UI/HTML, use only `Implementation Plan`.
- For UI/HTML work, ask `Design Plan` questions first, before implementation questions.
- Keep `Design Plan` small. Implementation should be the majority of the planning run: roughly three quarters implementation and one quarter style/design at most. For very small plans, ask 1-3 design/style question and spend the rest on implementation.
- Put the section in the user-facing question header and in the ledger.

Good UI/HTML sequence:

```markdown
Design Plan - Question 1/6: What visual treatment should the new signed-in page use?

...
```

Then after the design/style questions are locked:

```markdown
Implementation Plan - Question 2/6: Where should the route live?

...
```

For non-UI work:

```markdown
Implementation Plan - Question 1/5: Where should the worker run?

...
```

Before the numbered options, include one to two short sentences explaining why the decision matters or what tradeoff the user is choosing. Keep this lead-in concrete, specific to the inspected project, and collaborative in tone: it should feel like thinking through the work with the user, not making them fill out a form.

Use this shape:

```markdown
<Section Name> - Question N/T: <short question>

<One to two sentences of context about why this decision matters.>

1. <Option> (Recommended)
Short reason.

2. <Option>
Short reason.

3. <Option>
Short reason.

Other: Write your own answer.
```

The recommended option should usually be option 1. If another option is genuinely better, mark that one recommended.

Always include the unnumbered `Other` line after the three numbered options unless the user explicitly asks for a different format. Do not call it option 4. The user may answer with a number, with `Other`, or with their own wording; treat free-form wording as the source of truth for the locked interpretation.

## Question Tone

Questions should feel calm, warm, and side-by-side without becoming chatty. Use a concise lead-in that helps the user understand what part of the plan they are shaping.

Good lead-ins:

```text
This choice sets the boundary for what the first implementation should cover.
```

```text
Let's pin this down now so the final handoff does not invent behavior later.
```

```text
This decides where the agent should focus first when it starts building.
```

Avoid:

- long motivational preambles
- repeating the user's last answer
- broad brainstorming language
- making the question feel like a survey
- explaining obvious tradeoffs

## Heat Selection Format

After project inspection and the current-system summary, ask the user to choose the planning heat before Question 1. This is not counted as a decision question.

Use this shape:

```markdown
Before we start the decision questions, choose the planning heat. This sets how deep Plannie should go before writing the implementation handoff.

1. Low heat
Fewer than 10 decision questions.

2. Medium heat
Fewer than 20 decision questions.

3. High heat
Fewer than 30 decision questions.

4. Extra heat
40+ decision questions.
```

Record the raw heat answer and the resulting `T` in the ledger before appending Question 1.

After recording heat, decide and record the Q&A section plan:

```markdown
## Q&A Section Plan
Touches HTML/UI: yes/no
Sections:
- Design Plan (only when HTML/UI is touched)
- Implementation Plan
Question budget: <brief ratio, e.g. "1 design/style, 4 implementation">
```

## After The User Answers

Append or update the answer in the temp answer ledger, then go straight to the next question.

```markdown
## Question N
Section: <Design Plan | Implementation Plan>
Question: <exact question asked>
Progress: N/T
Options:
1. <option shown>
2. <option shown>
3. <option shown>
Other: <free-form invitation shown>
User answer: <raw user answer>
Locked interpretation: <plain-language decision>
Status: answered
```

Before asking the next question:

1. Read the ledger.
2. Check the previous questions and locked interpretations.
3. Formulate a new question that is not already answered.

The next user-facing response should normally be only the next question:

```markdown
<Section Name> - Question N+1/T: <short question>

<One to two short sentences of context about why this decision matters, written in a collaborative but concise tone.>

1. <Option> (Recommended)
Short reason.

2. <Option>
Short reason.

3. <Option>
Short reason.

Other: Write your own answer.
```

Do not restate the last answer back to the user unless the answer is ambiguous, contradictory, or revises an earlier decision.

## Good Question Areas

Choose questions based on the user's problem. Common areas:

Design Plan:

- visual density and page structure
- whether to match an existing component/shell pattern
- primary copy tone for new visible text
- responsive layout expectations
- how much polish the first version needs

Implementation Plan:

- where logic should run
- whether to keep or replace existing systems
- data ownership/source of truth
- local vs production behavior
- failure, retry, and timeout rules
- billing/usage rules
- schema/table shape
- UI/reporting scope
- deployment/runtime model
- test scope
- non-goals

## Keep Questions Concrete

Avoid abstract questions like:

```text
What architecture do you prefer?
```

Prefer concrete choices:

```text
Where should the dispatcher run?
```

## Handle Revisions

If the user revisits a prior answer:

1. Acknowledge the change.
2. Append a revision entry to the temp answer ledger.
3. Continue from the affected point.
4. Make sure the final handoff reflects the latest answer.

## Avoid

- asking long multi-part questions
- adding long warm-up text before the question
- asking five or more options
- burying the recommendation
- omitting the `N/T` progress marker
- omitting the Q&A section name
- asking implementation questions before style/design when HTML/UI is touched
- spending more than about one quarter of the question budget on style/design unless the user asks
- repeating the user's last answer before every next question
- asking a question that the temp answer ledger already answers
- moving to implementation before decisions are locked
- writing the final plan from memory without preserving the actual answers
