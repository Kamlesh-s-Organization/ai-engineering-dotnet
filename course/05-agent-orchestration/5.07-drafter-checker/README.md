# 5.7 Build the drafter and the checker
Time: 75 min

## Goal

Build the first two steps of your workflow: a drafter agent that answers, and a checker agent that checks the answer against the sources.

## At a glance

```mermaid
flowchart LR
    A[Add the review mode] --> B[Ask 3 questions]
    B --> C[Try to make it FAIL]
    C --> D[Write your notes]
```

Where to find each part:

- **Your design:** your lesson 5.6 notes
- **Model to copy:** the workflow mode in [MAF-Ollama-01 Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/MAF/MAF-Ollama-01/Program.cs), which passes one agent's output to the next
- **Notes:** [notes template](../../../templates/lesson-notes.md)

What happens in review mode:

```mermaid
sequenceDiagram
    participant D as Drafter agent
    participant App as DocsHelper
    participant C as Checker agent
    App->>D: RunAsync(question)
    D-->>App: Draft answer
    App->>App: SearchDocs(question)
    App->>C: Sources + question + draft
    C-->>App: PASS or FAIL + reason
```

## Before you start

- Lesson 5.6 is done.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. In **src/DocsHelper/Program.cs**, add this block after the `agent` block, before the `Split` function.

   ```csharp
   else if (mode == "review")
   {
       string question = args.ElementAtOrDefault(1)
           ?? throw new ArgumentException("Usage: dotnet run -- review \"your question\"");
       var answerer = new DocsAnswerer(database);
       IChatClient llama = new OllamaApiClient(new Uri("http://localhost:11434"), "llama3.2");
   
       AIAgent drafter = llama.AsAIAgent(
           name: "Drafter",
           instructions: """
               You answer questions about the user's documents.
               Always call search_docs first. Answer only from what it returns.
               If it has no answer, reply "I don't know from these sources."
               Cite each source key you used in square brackets.
               """,
           tools: [AIFunctionFactory.Create(answerer.SearchDocs, "search_docs")]);
   
       AIAgent checker = llama.AsAIAgent(
           name: "Checker",
           instructions: """
               You check an answer against source excerpts.
               Reply with PASS or FAIL on the first line.
               On the second line, give one sentence of reason.
               FAIL if the answer states anything the sources do not say.
               """);
   
       var draft = await drafter.RunAsync(question);
       Console.WriteLine($"Drafter: {draft.Text}");
   
       // The checker gets its own search results, so it does not just trust the drafter.
       string sources = await answerer.SearchDocs(question);
       var check = await checker.RunAsync($"Sources:\n{sources}\n\nQuestion: {question}\n\nAnswer to check:\n{draft.Text}");
       Console.WriteLine($"Checker: {check.Text}");
       bool passed = check.Text.TrimStart().StartsWith("PASS", StringComparison.OrdinalIgnoreCase);
       Console.WriteLine(passed ? "Result: PASS" : "Result: FAIL, nothing will be saved");
   }
   ```

2. Ask three of your test questions in review mode.

   ```powershell
   dotnet run --project src\DocsHelper -- review "Which model does the Ollama route use for function calling?"
   ```

   You should see `Drafter:` with an answer, `Checker:` with PASS or FAIL and a reason, then `Result:`.

3. Try to make the checker fail. Ask something the documents only half answer, or change the drafter's instructions for one run to "Add one extra fact from your own knowledge." The checker should say FAIL. Put the instructions back afterwards.
4. In your notes, write for each run: the question, the verdict, and whether you agree with the checker.
5. Commit.

   ```powershell
   git add src
   git commit -m "DocsHelper review mode: drafter and checker agents"
   ```

## Done when

- [ ] review mode prints a draft, a verdict and a result.
- [ ] You saw at least one FAIL.
- [ ] Your notes say whether you agree with each verdict.

## If something goes wrong

- **The checker never says FAIL:** make its instructions stricter: "If you are not sure, reply FAIL."
- **The checker's first line is not PASS or FAIL:** small models drift. Add "Your first word must be PASS or FAIL." to its instructions.

## Resources

- [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)
- [MAF-Ollama-01 sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/MAF/MAF-Ollama-01)

---

[← Previous: 5.6 Design the two-step workflow](../../05-agent-orchestration/5.06-design-workflow/README.md) | [Next: 5.8 Add the approval step →](../../05-agent-orchestration/5.08-approval-step/README.md)
