# 4.1 Context engineering, first read
Time: 75 min

## Goal

Understand what context engineering means: choosing what the model sees at each step, so it gets less but better information.

## At a glance

```mermaid
flowchart LR
    A[Read the article once] --> B[Write a summary in your own words]
    B --> C[Map it onto DocsHelper]
```

Where to find each part:

- **Read:** [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents), Anthropic
- **Notes:** [notes template](../../../templates/lesson-notes.md)

Everything the model sees on one call is its context. In DocsHelper today:

```mermaid
flowchart TD
    subgraph Context [What phi4-mini sees on each ask]
        S[System message<br/>answer only from sources]
        R[3 retrieved chunks<br/>about 2,400 characters]
        Q[Your question]
    end
    Context --> M[phi4-mini] --> A[Answer]
```

## Before you start

- Chapter 3 is done.
- No code today. This is a reading lesson.

## Steps

1. Read **[Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)** from start to end, without taking notes.
2. Close the article. Write a summary of it in your notes, in 5 to 8 sentences, from memory.
3. Open the article again and check your summary. Add anything important you missed.
4. Look at the diagram above. Write which parts of DocsHelper's context you choose today, and which parts you don't control yet.

## Done when

- [ ] The article is read.
- [ ] Your notes have a summary in your own words.
- [ ] Your notes say which parts of DocsHelper's context you choose.

## If something goes wrong

- **The article talks about large agents:** the same ideas apply to a small app like DocsHelper. You will try them in lessons 4.3 to 4.8.

## Resources

- [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)

---

[← Previous: 3.8 Compare two chunk sizes](../../03-evals/3.08-chunk-size-compare/README.md) | [Next: 4.2 Context engineering, second read →](../../04-context-engineering/4.02-context-eng-read-2/README.md)
