# 4.4 Try TextSearchProvider options
Time: 75 min

## Goal

Learn the search options Agent Framework gives you, and test the simplest one yourself: how many chunks to send.

## At a glance

```mermaid
flowchart LR
    A[Re-read the options table] --> B[Make top a setting]
    B --> C[Run evals with top 1, 3 and 5]
    C --> D[Compare tokens and scores]
```

Where to find each part:

- **Read:** the TextSearchProviderOptions table on [RAG in Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/agents/rag)
- **Your baseline:** labs/baseline-ch4.md from lesson 4.3
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The trade-off you are measuring:

```mermaid
flowchart LR
    T1[top 1<br/>small prompt] -->|risk| W[the right chunk is missing]
    T5[top 5<br/>big prompt] -->|risk| N[noise confuses the model]
    T3[top 3<br/>your baseline] --> X{Which scores best?}
    T1 & T5 --> X
```

## Before you start

- Lesson 4.3 is done.

## Steps

1. Re-read the **options table** on [RAG in Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/agents/rag). In your notes, write which option on that page matches your `top` number in DocsHelper. (None does exactly. Agent Framework leaves the number of results to your search function, which is where your `top` lives.)
2. Make `top` a setting for the evals. In **src/DocsHelper.Evals/DocsHelperEvals.cs**, change the line that creates the answerer to:

   ```csharp
   int top = int.Parse(Environment.GetEnvironmentVariable("DOCSHELPER_TOP") ?? "3");
   var (answer, sources) = await new DocsAnswerer(Database, top: top).AskAsync(question);
   ```

3. Run the evals with 1 and 5 chunks.

   ```powershell
   $env:DOCSHELPER_TOP = "1"
   dotnet test src\DocsHelper.Evals --logger "console;verbosity=detailed" | Tee-Object labs\evals-top1.txt
   $env:DOCSHELPER_TOP = "5"
   dotnet test src\DocsHelper.Evals --logger "console;verbosity=detailed" | Tee-Object labs\evals-top5.txt
   Remove-Item Env:DOCSHELPER_TOP
   ```

4. Add a table to **labs/baseline-ch4.md** with tests passed, average groundedness and right file found for top 1, 3 and 5.
5. Write in your notes which top you will keep, and why. Change the default `top = 3` in DocsAnswerer only if another number clearly wins.
6. Commit.

   ```powershell
   git add src labs
   git commit -m "Compare 1, 3 and 5 chunks per question"
   ```

## Done when

- [ ] You have eval results for top 1, 3 and 5.
- [ ] Your notes say which top you keep.

## If something goes wrong

- **The results are very close:** that is a real finding. Keep the smaller top, because it costs fewer tokens.

## Resources

- [RAG in Microsoft Agent Framework](https://learn.microsoft.com/en-us/agent-framework/agents/rag)
- [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)

---

[← Previous: 4.3 Measure your starting point](../../04-context-engineering/4.03-baseline/README.md) | [Next: 4.5 Plan the three changes →](../../04-context-engineering/4.05-plan-changes/README.md)
