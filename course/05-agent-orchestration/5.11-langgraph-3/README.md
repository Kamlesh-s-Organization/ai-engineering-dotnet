# 5.11 LangGraph, module 3
Time: 75 min

## Goal

Watch module 3 of the free Introduction to LangGraph course, and map its ideas onto Microsoft Agent Framework. Focus on how a graph stops for a person, and carries on after their answer.

## At a glance

```mermaid
flowchart LR
    A[Watch module 3] --> B[Write down new words]
    B --> C[Map each to Agent Framework]
```

Where to find each part:

- **Watch:** [Introduction to LangGraph](https://academy.langchain.com/courses/intro-to-langgraph), LangChain Academy, module 3
- **Compare with:** [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How the two frameworks line up, to fill in as you watch:

```mermaid
flowchart LR
    subgraph LangGraph [LangGraph, Python]
        N[Node] --- E[Edge] --- S[State]
    end
    subgraph MAF [Agent Framework, C#]
        X[Executor or agent] --- W[Workflow edge] --- R[Messages and checkpoints]
    end
    N -.like.-> X
    E -.like.-> W
    S -.like.-> R
```

## Before you start

- Lesson 5.10 is done.
- The course is in Python. Watch for ideas. Don't code along.

## Steps

1. Open **[Introduction to LangGraph](https://academy.langchain.com/courses/intro-to-langgraph)** and watch module 3. Pause after each video.
2. Write every new word in your notes, with one plain sentence on what it means.
3. For each word, write the closest thing in Agent Framework, or "no match".
4. Write one idea from this module you could use in DocsHelper.

## Done when

- [ ] Module 3 is watched.
- [ ] Your notes have the new words and their Agent Framework match.

## If something goes wrong

- **The module names are different from this lesson:** the course may have changed. Watch the next module in order.

## Resources

- [Introduction to LangGraph](https://academy.langchain.com/courses/intro-to-langgraph)
- [Microsoft Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/)

---

[← Previous: 5.10 LangGraph, module 2](../../05-agent-orchestration/5.10-langgraph-2/README.md) | [Next: 5.12 Compare LangGraph and Agent Framework →](../../05-agent-orchestration/5.12-compare-frameworks/README.md)
