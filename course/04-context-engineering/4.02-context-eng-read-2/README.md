# 4.2 Context engineering, second read
Time: 75 min

## Goal

Read the article again and pick 5 ideas you can try in DocsHelper.

## At a glance

```mermaid
flowchart LR
    A[Read again, slowly] --> B[List 5 ideas]
    B --> C[Rank them for DocsHelper]
```

Where to find each part:

- **Read:** [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents), Anthropic
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The ideas this chapter tries, so you can look out for them:

```mermaid
mindmap
  root((Context engineering))
    Keep it small
      Fewer, better chunks
    Load when needed
      Search as a tool
    Long chats
      Keep recent turns
      Summarise old turns
    Measure
      Evals before and after
```

## Before you start

- Lesson 4.1 is done.

## Steps

1. Read **[the article](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)** again, slowly. Stop at each section and write one line about it.
2. Pick 5 ideas you could try in DocsHelper. Write each one as "If I do X, I expect Y". For example: "If I send 1 chunk instead of 3, I expect shorter prompts but more wrong answers."
3. Rank the 5 ideas by how much you think they will help, and how hard they are.
4. Check your list has these three, because lessons 4.7 and 4.8 build them: limit the chat history, summarise old turns, and search only when the model asks.

## Done when

- [ ] Your notes have 5 ideas, each as "If I do X, I expect Y".
- [ ] The ideas are ranked.

## If something goes wrong

- **You can't find 5:** start with the three in step 4, then add "fewer chunks" and "shorter chunks".

## Resources

- [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)

---

[← Previous: 4.1 Context engineering, first read](../../04-context-engineering/4.01-context-eng-read-1/README.md) | [Next: 4.3 Measure your starting point →](../../04-context-engineering/4.03-baseline/README.md)
