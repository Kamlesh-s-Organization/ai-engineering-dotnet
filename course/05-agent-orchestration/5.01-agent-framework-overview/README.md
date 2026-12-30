# 5.1 Microsoft Agent Framework overview
Time: 75 min

## Goal

Understand what an agent is in Microsoft Agent Framework, and run your first local agent.

## At a glance

```mermaid
flowchart LR
    A[Read the overview] --> B[Read Microsoft lesson 4, part 1]
    B --> C[Run MAF-Ollama-01]
    C --> D[Write your notes]
```

Where to find each part:

- **Read:** [Microsoft Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/), Microsoft Learn
- **Read:** [Building your first agent](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/01-building-first-agent.md), Microsoft lesson 4 part 1
- **Run:** [MAF-Ollama-01 sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/MAF/MAF-Ollama-01), with the command in [Steps](#steps)
- **Package:** [Microsoft.Agents.AI](https://www.nuget.org/packages/Microsoft.Agents.AI)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

Chat client or agent:

```mermaid
flowchart LR
    subgraph Chat [IChatClient]
        C1[You build every prompt] --> C2[One model call]
    end
    subgraph Agent [AIAgent]
        A1[Name + instructions + tools] --> A2[RunAsync]
        A2 --> A3[Model calls tools<br/>as many times as it needs]
        A3 --> A4[Final answer]
    end
```

## Before you start

- Chapter 4 is done.
- llama3.2 is downloaded.
- Open a terminal in your Generative-AI-for-beginners-dotnet folder, and run `git pull` to get the newest samples.

## Steps

1. Read the **[Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/)**. Write one sentence on what it replaces. (It is the next step after Semantic Kernel and AutoGen.)
2. Read **[Building your first agent](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/01-building-first-agent.md)**. Skip the Azure parts and read the Ollama part.
3. Run the first agent sample.

   ```powershell
   dotnet run --project .\samples\MAF\MAF-Ollama-01
   ```

   You should see `Writer:` and a short story in Spanish.

4. Open [Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/MAF/MAF-Ollama-01/Program.cs) and find the line with `AsAIAgent`. Write in your notes the three things it takes: a name, instructions, and (in tools mode) tools.
5. Answer the self-check questions at the end of part 1 in your notes.

## Done when

- [ ] The sample printed a story.
- [ ] Your notes explain chat client versus agent.
- [ ] Your notes list what AsAIAgent takes.

## If something goes wrong

- **The project does not build:** run `git pull` in the course folder. The agent samples changed when Agent Framework reached version 1.
- **The model is slow:** llama3.2 is 3 billion parameters. Close other heavy apps.

## Resources

- [Microsoft Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/)
- [Building your first agent](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/01-building-first-agent.md)
- [MAF-Ollama-01 sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/MAF/MAF-Ollama-01)

---

[← Previous: 4.8 Make search a tool the model calls](../../04-context-engineering/4.08-search-as-tool/README.md) | [Next: 5.2 Plan the DocsHelper agent →](../../05-agent-orchestration/5.02-plan-agent/README.md)
