# 4.3 Measure your starting point
Time: 75 min

## Goal

Record how DocsHelper scores and how big its prompts are today, so you can tell if later changes help.

## At a glance

```mermaid
flowchart LR
    A[Print prompt size] --> B[Ask 3 questions]
    B --> C[Run the evals]
    C --> D[Save the baseline]
```

Where to find each part:

- **Your evals:** src/DocsHelper.Evals from lesson 3.7
- **Usage numbers:** the `Usage` property of a `ChatResponse`, from [Microsoft.Extensions.AI](https://www.nuget.org/packages/Microsoft.Extensions.AI)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

What you record:

```mermaid
flowchart LR
    A[DocsHelper today] --> T[Prompt tokens per question]
    A --> E[Eval scores<br/>groundedness, relevance, file found]
    T & E --> B[labs/baseline-ch4.md]
```

## Before you start

- Lesson 4.2 is done.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. In **src/DocsHelper/DocsAnswerer.cs**, find the line in `AskAsync` that calls `GetResponseAsync`. Add this line straight after it:

   ```csharp
   Console.Error.WriteLine($"Prompt tokens: {response.Usage?.InputTokenCount}, answer tokens: {response.Usage?.OutputTokenCount}");
   ```

2. Ask three of your test questions and write down the prompt tokens for each.

   ```powershell
   dotnet run --project src\DocsHelper -- ask "Which model does the Ollama route use for function calling?"
   ```

   You should see a line such as `Prompt tokens: 700, answer tokens: 40` before the answer.

3. Run the evals and save the result.

   ```powershell
   dotnet test src\DocsHelper.Evals --logger "console;verbosity=detailed" | Tee-Object labs\evals-ch4-baseline.txt
   ```

4. Create **labs/baseline-ch4.md** with your numbers:

   ```markdown
   # Chapter 4 baseline
   - Chunk size:
   - Chunks per question: 3
   - Average prompt tokens:
   - Tests passed: of 20
   - Average groundedness:
   - Average relevance:
   - Right file found: of 20
   ```

5. Commit.

   ```powershell
   git add src labs
   git commit -m "Chapter 4 baseline"
   ```

## Done when

- [ ] Each ask prints its prompt and answer tokens.
- [ ] labs/baseline-ch4.md has every number filled in.

## If something goes wrong

- **The token numbers are empty:** the model server did not send usage. Count characters instead: add `Console.Error.WriteLine(messages.Sum(m => m.Text.Length));` before the call, and note that 4 characters is about 1 token.

## Resources

- [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents), the part on keeping context small
- [Microsoft.Extensions.AI on NuGet](https://www.nuget.org/packages/Microsoft.Extensions.AI)

---

[← Previous: 4.2 Context engineering, second read](../../04-context-engineering/4.02-context-eng-read-2/README.md) | [Next: 4.4 Try TextSearchProvider options →](../../04-context-engineering/4.04-textsearchprovider-options/README.md)
