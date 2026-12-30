# 5.3 Turn DocsHelper into an agent
Time: 75 min

## Goal

Give DocsHelper an agent mode: an Agent Framework agent with your search as its tool.

## At a glance

```mermaid
flowchart LR
    A[Add Microsoft.Agents.AI] --> B[Add the SearchDocs method]
    B --> C[Add the agent mode]
    C --> D[Ask 3 questions]
```

Where to find each part:

- **Model to copy:** the tools mode in [MAF-Ollama-01 Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/MAF/MAF-Ollama-01/Program.cs)
- **Package:** [Microsoft.Agents.AI](https://www.nuget.org/packages/Microsoft.Agents.AI)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

What runs when you ask:

```mermaid
sequenceDiagram
    participant You
    participant AG as DocsHelper agent
    participant M as llama3.2
    participant T as SearchDocs
    You->>AG: RunAsync(question)
    AG->>M: Instructions + question + tool list
    M-->>AG: Call search_docs("...")
    AG->>T: SearchDocs("...")
    T-->>AG: Chunks with keys
    AG->>M: Tool result
    M-->>AG: Answer [file.md#35;1]
    AG-->>You: reply.Text
```

## Before you start

- Lesson 5.2 is done.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. Add the Agent Framework package to DocsHelper.

   ```powershell
   dotnet add src\DocsHelper package Microsoft.Agents.AI
   ```

2. In **src/DocsHelper/DocsAnswerer.cs**, add this public method inside the class. The agent will call it as a tool.

   ```csharp
   [Description("Search the documents. Returns excerpts, each with its source key in square brackets.")]
   public async Task<string> SearchDocs([Description("A short search phrase")] string query)
   {
       Console.Error.WriteLine($"search_docs called with: {query}");
       var found = await SearchAsync(query);
       return string.Join("\n\n", found.Select(c => $"[{c.Key}]\n{c.Text}"));
   }
   ```

3. At the top of **src/DocsHelper/Program.cs**, add:

   ```csharp
   using Microsoft.Agents.AI;
   ```

4. In **src/DocsHelper/Program.cs**, add this block after the `ask-tool` block, before the `Split` function.

   ```csharp
   else if (mode == "agent")
   {
       string question = args.ElementAtOrDefault(1)
           ?? throw new ArgumentException("Usage: dotnet run -- agent \"your question\"");
       var answerer = new DocsAnswerer(database);
       IChatClient llama = new OllamaApiClient(new Uri("http://localhost:11434"), "llama3.2");
   
       AIAgent agent = llama.AsAIAgent(
           name: "DocsHelper",
           instructions: """
               You answer questions about the user's documents.
               Use search_docs to find facts before you answer. Answer only from what it returns.
               If it has no answer, reply "I don't know from these sources."
               Cite each source key you used in square brackets.
               """,
           tools: [AIFunctionFactory.Create(answerer.SearchDocs, "search_docs")]);
   
       var reply = await agent.RunAsync(question);
       Console.WriteLine(reply.Text);
   }
   ```

5. Ask three of your test questions.

   ```powershell
   dotnet run --project src\DocsHelper -- agent "Which model does the Ollama route use for function calling?"
   ```

   You should see `search_docs called with: ...` and an answer with a source key.

6. Ask a question the documents can't answer. It should say it does not know from these sources.
7. In your notes, compare the agent's answers with `ask-tool` from lesson 4.8. Write one difference in how the code reads.
8. Commit.

   ```powershell
   git add src
   git commit -m "DocsHelper agent mode with search_docs"
   ```

## Done when

- [ ] agent mode calls search_docs and answers with sources.
- [ ] The unknown question gets a "don't know" answer.

## If something goes wrong

- **AsAIAgent is not found:** check you added `using Microsoft.Agents.AI;`, and that the package version is 1.0 or later.
- **The agent answers without calling the tool:** add "Always call search_docs first." to the instructions.

## Resources

- [Building your first agent](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/01-building-first-agent.md)
- [Agents with tools](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/02-agents-with-tools.md)
- [Microsoft.Agents.AI on NuGet](https://www.nuget.org/packages/Microsoft.Agents.AI)

---

[← Previous: 5.2 Plan the DocsHelper agent](../../05-agent-orchestration/5.02-plan-agent/README.md) | [Next: 5.4 Add an MCP server as a tool →](../../05-agent-orchestration/5.04-mcp-tool/README.md)
