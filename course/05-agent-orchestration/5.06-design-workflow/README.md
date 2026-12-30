# 5.6 Design the two-step workflow
Time: 75 min

## Goal

Design a workflow where one agent drafts an answer, a second agent checks it against the sources, and a person approves it before it is saved.

## At a glance

```mermaid
flowchart LR
    A[Draw the workflow] --> B[Write the checker's instructions]
    B --> C[Decide what gets saved]
```

Where to find each part:

- **Ideas:** your lesson 5.5 notes and [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The workflow you build in lessons 5.7 and 5.8:

```mermaid
flowchart TD
    Q[Question] --> D[Drafter agent<br/>DocsHelper with tools]
    D --> A[Draft answer]
    Q --> S[Search the same question]
    A & S --> C[Checker agent<br/>compares answer and sources]
    C -->|FAIL| X[Show the reason, nothing saved]
    C -->|PASS| H{Person approves?}
    H -->|no| X2[Nothing saved]
    H -->|yes| F[Save to answers/date-time.md]
```

## Before you start

- Lesson 5.5 is done.
- No code today. This is a design lesson.

## Steps

1. Copy the diagram above into your notes.
2. Write the checker agent's instructions. It must reply in a fixed format, so your code can read it. For example:

   ```text
   You check an answer against source excerpts.
   Reply with PASS or FAIL on the first line.
   On the second line, give one sentence of reason.
   FAIL if the answer states anything the sources do not say.
   ```

3. Decide what the saved file holds: the question, the answer, the checker's verdict, the source keys and the date.
4. Write one reason the checker uses its own search instead of trusting the drafter. (A second, independent look catches answers the drafter made up.)
5. Write one risk: the checker is a small model too, so it can be wrong. Write how you would notice. (Your evals, and the person who approves.)

## Done when

- [ ] Your notes have the workflow diagram.
- [ ] Your notes have the checker's instructions.
- [ ] Your notes list what gets saved.

## Resources

- [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)
- [Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop)

---

[← Previous: 5.5 Human-in-the-loop in workflows](../../05-agent-orchestration/5.05-human-in-the-loop/README.md) | [Next: 5.7 Build the drafter and the checker →](../../05-agent-orchestration/5.07-drafter-checker/README.md)
