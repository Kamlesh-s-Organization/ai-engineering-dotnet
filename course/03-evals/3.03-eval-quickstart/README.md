# 3.3 Evaluation quickstart
Time: 45 min

## Goal

Run your first eval: a test that asks a model a question and has a judge model score the answer.

## At a glance

```mermaid
flowchart LR
    A[Read the quickstart] --> B[Create an MSTest project]
    B --> C[Add 3 packages]
    C --> D[Paste the test]
    D --> E[dotnet test]
```

Where to find each part:

- **Read:** [Quickstart: Evaluate response quality](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-ai-response), Microsoft Learn
- **Packages:** [Microsoft.Extensions.AI.Evaluation](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation), [Microsoft.Extensions.AI.Evaluation.Quality](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Quality), [OllamaSharp](https://www.nuget.org/packages/OllamaSharp)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The quickstart uses Azure OpenAI. This lesson runs the same test on Ollama. llama3.2 writes the answer and phi4-mini judges it, because llama3.2 often replies in a format the library can't read a score from:

```mermaid
flowchart LR
    T[CoherenceTest] -->|question| M[llama3.2 answers]
    M --> T
    T -->|question + answer| Ev[CoherenceEvaluator]
    Ev -->|judge call| J[phi4-mini judges]
    J --> Ev --> R[Score 1 to 5, pass or fail]
```

## Before you start

- Lesson 3.2 is done.
- llama3.2 and phi4-mini are downloaded. Check with `ollama list`.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. Read the **[quickstart](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-ai-response)**. Skip its Azure setup and user secrets. You don't need them.
2. Create the test project and add the packages.

   ```powershell
   dotnet new mstest -o labs\EvalQuickstart
   dotnet add labs\EvalQuickstart package Microsoft.Extensions.AI.Evaluation
   dotnet add labs\EvalQuickstart package Microsoft.Extensions.AI.Evaluation.Quality
   dotnet add labs\EvalQuickstart package OllamaSharp
   ```

3. Delete **labs/EvalQuickstart/Test1.cs** (or UnitTest1.cs), and add **labs/EvalQuickstart/CoherenceTest.cs** with this code. It asks the same question as the quickstart.

   ```csharp
   using Microsoft.Extensions.AI;
   using Microsoft.Extensions.AI.Evaluation;
   using Microsoft.Extensions.AI.Evaluation.Quality;
   using OllamaSharp;

   namespace EvalQuickstart;

   [TestClass]
   public sealed class CoherenceTest
   {
       [TestMethod]
       public async Task AnswerIsCoherent()
       {
           IChatClient client = new OllamaApiClient(new Uri("http://localhost:11434"), "llama3.2");
           var judge = new ChatConfiguration(new OllamaApiClient(new Uri("http://localhost:11434"), "phi4-mini"));

           var messages = new List<ChatMessage>
           {
               new(ChatRole.System, "You are an astronomy assistant. Answer in under 100 words and use imperial units."),
               new(ChatRole.User, "How far is Venus from Earth at its closest and furthest points?")
           };
           ChatResponse response = await client.GetResponseAsync(messages, new ChatOptions { Temperature = 0 });

           EvaluationResult result = await new CoherenceEvaluator().EvaluateAsync(messages, response, judge);
           NumericMetric coherence = result.Get<NumericMetric>(CoherenceEvaluator.CoherenceMetricName);

           Console.WriteLine($"Answer: {response.Text}");
           Console.WriteLine($"Coherence: {coherence.Value} ({coherence.Interpretation?.Rating})");
           Assert.IsFalse(coherence.Interpretation?.Failed ?? true, coherence.Reason);
       }
   }
   ```

4. Run the test, with the detailed logger so you can see the answer and the score.

   ```powershell
   dotnet test labs\EvalQuickstart --logger "console;verbosity=detailed"
   ```

   You should see the answer, a line like `Coherence: 4 (Good)`, and `Passed: 1`.

5. Change the system message to "Answer in one word." and run again. Write in your notes how the score changed.

## Done when

- [ ] dotnet test shows the answer and a coherence score.
- [ ] The test passed at least once.
- [ ] Your notes compare the two runs.

## If something goes wrong

- **A type or metric name is not found:** the library is new and names can change. Compare your using lines and names with the code on the [quickstart page](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-ai-response).
- **The score is empty and the rating is Inconclusive:** the judge replied in a format the library can't read. Check the judge is phi4-mini, and run again.
- **The score is different every run:** small judge models vary. Run three times and look at the middle score.
- **The test times out:** each run makes two model calls. Close other heavy apps, and check Ollama is running.

## Resources

- [Quickstart: Evaluate response quality](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/evaluate-ai-response)
- [The evaluation libraries](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/libraries)
- [llama3.2 model page](https://ollama.com/library/llama3.2)
- [phi4-mini model page](https://ollama.com/library/phi4-mini)

---

[← Previous: 3.2 Microsoft.Extensions.AI.Evaluation](../../03-evals/3.02-meai-evaluation/README.md) | [Next: 3.4 Evaluation reporting →](../../03-evals/3.04-eval-reporting/README.md)
