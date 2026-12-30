# 5.5 Human-in-the-loop in workflows
Time: 75 min

## Goal

Learn how a workflow can stop and wait for a person to approve something, and how several agents can work in sequence.

## At a glance

```mermaid
flowchart LR
    A[Read multi-agent workflows] --> B[Run the workflow sample]
    B --> C[Read human-in-the-loop]
    C --> D[Write your notes]
```

Where to find each part:

- **Read:** [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md), Microsoft lesson 4 part 3
- **Run:** [MAF-Ollama-01 in workflow mode](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/MAF/MAF-Ollama-01)
- **Read:** [Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop), Microsoft Learn
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How a workflow waits for a person:

```mermaid
sequenceDiagram
    participant W as Workflow
    participant P as RequestPort
    participant You as Your code
    participant H as Person
    W->>P: Send a request
    P-->>You: RequestInfoEvent
    You->>H: Show it and ask
    H-->>You: Yes or no
    You->>W: SendResponseAsync(answer)
    W->>W: Carries on from where it stopped
```

## Before you start

- Lesson 5.4 is done.

## Steps

1. Read **[Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)**, parts 1 and 2: the patterns, and the sequential workflow.
2. In your Generative-AI-for-beginners-dotnet folder, run the writer and editor workflow.

   ```powershell
   dotnet run --project .\samples\MAF\MAF-Ollama-01 -- workflow
   ```

   You should see `Writer:` with a story, then `Editor:` with an edited version.

3. Read **[Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop)**, the C# parts.
4. In your notes, explain in your own words: `RequestPort`, `RequestInfoEvent`, and `SendResponseAsync`.
5. Write one sentence on why approvals matter for agents that change things, such as saving files, sending mail or calling APIs.

## Done when

- [ ] The workflow sample printed the writer and editor output.
- [ ] Your notes explain the three workflow types in your own words.

## If something goes wrong

- **The page uses a number-guessing example:** that is fine. The same pause and resume works for any approval.

## Resources

- [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)
- [Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop)
- [Microsoft.Agents.AI.Workflows on NuGet](https://www.nuget.org/packages/Microsoft.Agents.AI.Workflows)

---

[← Previous: 5.4 Add an MCP server as a tool](../../05-agent-orchestration/5.04-mcp-tool/README.md) | [Next: 5.6 Design the two-step workflow →](../../05-agent-orchestration/5.06-design-workflow/README.md)
