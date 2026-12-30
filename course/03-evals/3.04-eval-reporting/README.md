# 3.4 Evaluation reporting
Time: 45 min

## Goal

Save eval results to disk and open them as an HTML report, so you can compare runs over time.

## At a glance

```mermaid
flowchart LR
    A[Read the reporting tutorial] --> B[Add the Reporting package]
    B --> C[Add a reporting test]
    C --> D[Run it twice]
    D --> E[Open report.html]
```

Where to find each part:

- **Read:** [Tutorial: Evaluate a response with response caching and reporting](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-with-reporting), Microsoft Learn
- **Package:** [Microsoft.Extensions.AI.Evaluation.Reporting](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Reporting)
- **Report tool:** [Microsoft.Extensions.AI.Evaluation.Console](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Console)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

Where the results go:

```mermaid
flowchart LR
    T[Reporting test] --> SR[ScenarioRun]
    SR --> Ev[Coherence + Relevance]
    SR --> D[(EvalReports in your TEMP folder<br/>results and cached answers)]
    D --> TOOL[dotnet tool run aieval report]
    TOOL --> H[report.html]
```

## Before you start

- Lesson 3.3 is done, and its test passes.

## Steps

1. Read the **[reporting tutorial](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-with-reporting)**. Skip its Azure setup.
2. Add the package to your lab project.

   ```powershell
   dotnet add labs\EvalQuickstart package Microsoft.Extensions.AI.Evaluation.Reporting
   ```

3. Add **labs/EvalQuickstart/ReportingTest.cs** with this code.

   ```csharp
   using Microsoft.Extensions.AI;
   using Microsoft.Extensions.AI.Evaluation;
   using Microsoft.Extensions.AI.Evaluation.Quality;
   using Microsoft.Extensions.AI.Evaluation.Reporting;
   using Microsoft.Extensions.AI.Evaluation.Reporting.Storage;
   using OllamaSharp;

   namespace EvalQuickstart;

   [TestClass]
   public sealed class ReportingTest
   {
       private static readonly ReportingConfiguration Reporting = DiskBasedReportingConfiguration.Create(
           storageRootPath: Path.Combine(Path.GetTempPath(), "EvalReports"),
           evaluators: [new CoherenceEvaluator(), new RelevanceEvaluator()],
           chatConfiguration: new ChatConfiguration(
               new OllamaApiClient(new Uri("http://localhost:11434"), "phi4-mini")),
           enableResponseCaching: true,
           executionName: DateTime.Now.ToString("yyyyMMddTHHmmss"));

       [TestMethod]
       public async Task VenusAnswerReport()
       {
           await using ScenarioRun run = await Reporting.CreateScenarioRunAsync("Venus distance");
           var messages = new List<ChatMessage>
           {
               new(ChatRole.System, "You are an astronomy assistant. Answer in under 100 words and use imperial units."),
               new(ChatRole.User, "How far is Venus from Earth at its closest and furthest points?")
           };
           ChatResponse response = await run.ChatConfiguration!.ChatClient.GetResponseAsync(messages);
           EvaluationResult result = await run.EvaluateAsync(messages, response);
           Assert.IsNotNull(result);
       }
   }
   ```

4. Run only this test, twice. The second run is faster, because answers are cached.

   ```powershell
   dotnet test labs\EvalQuickstart --filter VenusAnswerReport
   dotnet test labs\EvalQuickstart --filter VenusAnswerReport
   ```

5. Install the report tool and build the report.

   ```powershell
   dotnet tool install --create-manifest-if-needed Microsoft.Extensions.AI.Evaluation.Console
   dotnet tool run aieval report --path "$env:TEMP\EvalReports" --output report.html
   start report.html
   ```

   Your browser opens a page with the question, the answer, and the Coherence and Relevance scores for both runs.

6. Write in your notes why caching matters when you run 20 questions after every change.

## Done when

- [ ] The reporting test passed twice.
- [ ] report.html opened and shows two runs with scores.
- [ ] Your notes explain why caching helps.

## If something goes wrong

- **DiskBasedReportingConfiguration is not found:** check the using lines at the top of the [tutorial's code](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-with-reporting). The namespace may have changed.
- **aieval is not found:** run the install command again from the ai-engineering-dotnet folder. It creates a .config/dotnet-tools.json file there.
- **report.html is empty:** check the `--path` points to the same folder as `storageRootPath`.

## Resources

- [Tutorial: Evaluate with response caching and reporting](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-with-reporting)
- [Microsoft.Extensions.AI.Evaluation.Console on NuGet](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Console)

---

[← Previous: 3.3 Evaluation quickstart](../../03-evals/3.03-eval-quickstart/README.md) | [Next: 3.5 Write test questions, part 1 →](../../03-evals/3.05-test-questions-1/README.md)
