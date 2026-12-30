# 2.5 Read RAG in Agent Framework
Time: 45 min

## Goal

See how Microsoft Agent Framework adds search results to an agent, so you know where your own RAG code fits later.

## At a glance

```mermaid
flowchart LR
    A[Read the RAG page] --> B[Note the TextSearchProvider options]
    B --> C[Compare with Ollama-02RAG]
    C --> D[Write your notes]
```

Where to find each part:

- **Read:** [RAG in Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/agents/rag), Microsoft Learn
- **Compare with:** [Ollama-02RAG Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Program.cs)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

Two ways to search, which the page calls SearchTime:

```mermaid
flowchart TD
    subgraph BeforeAIInvoke [Search every time]
        U1[User message] --> S1[Search runs first] --> M1[Model sees results]
    end
    subgraph OnDemand [Search as a tool]
        U2[User message] --> M2[Model decides] -->|needs facts| S2[Calls the Search tool] --> M2
    end
```

## Before you start

- Lesson 2.4 is done.
- No code today. This is a reading lesson.

## Steps

1. Read **[RAG in Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/agents/rag)**, the C# parts.
2. In your notes, write what each of these options does, in your own words:
   - **SearchTime:** search before every model call, or only when the model asks.
   - **RecentMessageMemoryLimit:** how many recent messages are used to build the search.
   - **ContextPrompt** and **CitationsPrompt:** the text put before and after the results.
3. Look at the code on the page that builds a `TextSearchProvider` with a search function. Write one sentence on how your DocsHelper search could become that search function.
4. Compare with [Ollama-02RAG](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Program.cs): which of the two search times does that sample use? Write the answer in your notes. (It searches every time, before it calls the model.)

## Done when

- [ ] The page is read.
- [ ] Your notes explain SearchTime, RecentMessageMemoryLimit and the two prompts.
- [ ] Your notes say which search time Ollama-02RAG uses.

## If something goes wrong

- **The page only shows Azure clients:** the agent code works with any `IChatClient`, including Ollama. You will see this in chapter 5.

## Resources

- [RAG in Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/agents/rag)
- [Microsoft Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/)

---

[← Previous: 2.4 Pick your documents and plan DocsHelper](../../02-rag/2.04-plan-docshelper/README.md) | [Next: 2.6 DocsHelper part 1: load, chunk and store →](../../02-rag/2.06-docshelper-load-chunk-store/README.md)
