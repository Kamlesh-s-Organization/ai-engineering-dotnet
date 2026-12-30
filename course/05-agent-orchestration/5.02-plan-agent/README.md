# 5.2 Plan the DocsHelper agent
Time: 75 min

## Goal

Learn how agents use tools, and plan the two tools your DocsHelper agent will have.

## At a glance

```mermaid
flowchart LR
    A[Read agents with tools] --> B[Run the tools sample]
    B --> C[Plan 2 tools]
    C --> D[Write the instructions]
```

Where to find each part:

- **Read:** [Agents with tools](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/02-agents-with-tools.md), Microsoft lesson 4 part 2
- **Run:** [MAF-Ollama-01 in tools mode](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/MAF/MAF-Ollama-01)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The DocsHelper agent you build in lessons 5.3 and 5.4:

```mermaid
flowchart TD
    U[Question] --> AG[DocsHelper agent<br/>llama3.2]
    AG -->|tool 1| S[search_docs<br/>your C# method]
    AG -->|tool 2| L[list_documents<br/>from your own MCP server]
    S --> DB[(docshelper.db)]
    L --> F[data/docs folder]
    AG --> A[Answer with sources]
```

## Before you start

- Lesson 5.1 is done.

## Steps

1. Read **[Agents with tools](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/02-agents-with-tools.md)**, especially part 8, best practices for tools.
2. In your Generative-AI-for-beginners-dotnet folder, run the tools mode.

   ```powershell
   dotnet run --project .\samples\MAF\MAF-Ollama-01 -- tools
   ```

   You should see `GetLibraryHours function invoked.` and a positive `Library tool calls` count.

3. Plan the two tools in your notes:
   - **search_docs(query):** searches the documents and returns chunks with keys. You built this as a local function in lesson 4.8.
   - **list_documents():** lists the files DocsHelper knows about. You will serve it from your own MCP server in lesson 5.4.
4. Write the agent's instructions in your notes, in 3 or 4 sentences. Say when to use each tool, and that answers must cite their sources.
5. Write one question that needs list_documents, such as "Which documents do you have about agents?"

## Done when

- [ ] The tools sample called its tool.
- [ ] Your notes describe both tools and the agent's instructions.

## Resources

- [Agents with tools](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/02-agents-with-tools.md)
- [MAF-Ollama-01 sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/MAF/MAF-Ollama-01)

---

[← Previous: 5.1 Microsoft Agent Framework overview](../../05-agent-orchestration/5.01-agent-framework-overview/README.md) | [Next: 5.3 Turn DocsHelper into an agent →](../../05-agent-orchestration/5.03-docshelper-agent/README.md)
