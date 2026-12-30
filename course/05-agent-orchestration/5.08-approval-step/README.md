# 5.8 Add the approval step
Time: 75 min

## Goal

Finish the workflow: after the checker passes an answer, a person must say yes before DocsHelper saves it.

## At a glance

```mermaid
flowchart LR
    A[Add the approval code] --> B[Approve one answer]
    B --> C[Reject one answer]
    C --> D[Run the evals]
```

Where to find each part:

- **Your design:** your lesson 5.6 notes
- **The framework way:** [Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop), with RequestPort
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The last part of the workflow:

```mermaid
flowchart LR
    C{Checker} -->|FAIL| N1[Not saved]
    C -->|PASS| H{Save this answer? y/n}
    H -->|n| N2[Not saved]
    H -->|y| F[answers/date-time.md]
```

This lesson asks the person in the console, which is the simplest approval. In a bigger app you would use the workflow's RequestPort from lesson 5.5, so the approval can come from a web page or a chat message, and the workflow can wait for hours.

## Before you start

- Lesson 5.7 is done.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. In the `review` block of **src/DocsHelper/Program.cs**, add this code at the end of the block, after the `Result:` line.

   ```csharp
   if (passed)
   {
       Console.Write("Save this answer? (y/n): ");
       if (Console.ReadLine()?.Trim().ToLowerInvariant() == "y")
       {
           Directory.CreateDirectory("answers");
           string file = Path.Combine("answers", $"{DateTime.Now:yyyy-MM-dd-HHmmss}.md");
           await File.WriteAllTextAsync(file, $"""
               # {question}
   
               {draft.Text}
   
               - Checker: {check.Text.Replace("\n", " ")}
               - Approved by a person on {DateTime.Now:yyyy-MM-dd HH:mm}
               """);
           Console.WriteLine($"Saved to {file}");
       }
       else
       {
           Console.WriteLine("Not saved.");
       }
   }
   ```

2. Keep saved answers out of git, unless you want to keep them.

   ```powershell
   Add-Content .gitignore "`nanswers/"
   ```

3. Run review mode, and answer **y** when asked.

   ```powershell
   dotnet run --project src\DocsHelper -- review "Which model does the Ollama route use for function calling?"
   ```

   You should see `Saved to answers\...md`. Open the file and check it has the question, the answer and the checker's verdict.

4. Run it again with another question, and answer **n**. You should see `Not saved.`
5. Run the evals, to check the `ask` mode still scores as before.

   ```powershell
   dotnet test src\DocsHelper.Evals --logger "console;verbosity=detailed" | Tee-Object labs\evals-5.8.txt
   ```

6. Commit.

   ```powershell
   git add src .gitignore labs
   git commit -m "DocsHelper review mode: a person approves before saving"
   ```

## Done when

- [ ] An approved answer was saved to the answers folder.
- [ ] A rejected answer was not saved.
- [ ] The evals still pass as before.

## If something goes wrong

- **The prompt does not wait for you:** run the command in a normal terminal, not inside a tool that hides input.

## Resources

- [Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop)
- [Multi-agent workflows](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/03-multi-agent-workflows.md)

---

[← Previous: 5.7 Build the drafter and the checker](../../05-agent-orchestration/5.07-drafter-checker/README.md) | [Next: 5.9 LangGraph, module 1 →](../../05-agent-orchestration/5.09-langgraph-1/README.md)
