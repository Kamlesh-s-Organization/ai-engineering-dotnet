# 4.5 Plan the three changes
Time: 75 min

## Goal

Plan the three context changes you build in lessons 4.7 and 4.8, with what you expect each to do to your scores.

## At a glance

```mermaid
flowchart LR
    A[Draw DocsHelper chat today] --> B[Plan history limit]
    B --> C[Plan summary of old turns]
    C --> D[Plan search as a tool]
    D --> E[Write what you expect]
```

Where to find each part:

- **Ideas:** your lesson 4.2 list, and [the article](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The plan, as a picture to copy into your notes:

```mermaid
flowchart TD
    U[New question] --> H{More than 6 messages<br/>in history?}
    H -->|yes| S[Summarise the oldest turns<br/>into 3 sentences]
    H -->|no| B[Build the prompt]
    S --> B
    B --> P[System message + summary +<br/>last 6 messages + question]
    P --> M{Model needs facts?}
    M -->|yes| T[Calls search_docs tool]
    T --> M
    M -->|no| A[Answer]
```

## Before you start

- Lesson 4.4 is done.
- No code today. This is a planning lesson.

## Steps

1. Copy the diagram above into your notes.
2. Write one paragraph for each change:
   1. **History limit:** keep only the last 6 messages, so the prompt does not grow forever.
   2. **Summary of old turns:** when messages fall out of the limit, the model writes a 3-sentence summary, so names and decisions are not lost.
   3. **Search as a tool:** instead of searching before every answer, give the model a `search_docs` tool and let it decide when to search.
3. For each change, write what you expect to happen to prompt tokens, to scores, and to speed.
4. Write two follow-up questions you will use to test the chat in lesson 4.7. For example: "Which model is used for function calling?" then "And for embeddings?"

## Done when

- [ ] Your notes have the diagram and three paragraphs.
- [ ] Each change has what you expect.
- [ ] Your notes have two follow-up questions.

## Resources

- [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)

---

[← Previous: 4.4 Try TextSearchProvider options](../../04-context-engineering/4.04-textsearchprovider-options/README.md) | [Next: 4.6 Design the search tool →](../../04-context-engineering/4.06-search-tool-design/README.md)
