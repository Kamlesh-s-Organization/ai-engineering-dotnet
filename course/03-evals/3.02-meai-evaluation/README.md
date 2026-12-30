# 3.2 Microsoft.Extensions.AI.Evaluation
Time: 45 min

## Goal

Learn which checks Microsoft's evaluation library gives you, and pick the ones DocsHelper needs.

## At a glance

```mermaid
flowchart LR
    A[Read the libraries page] --> B[List the quality checks]
    B --> C[Pick 2 for DocsHelper]
    C --> D[Write your notes]
```

Where to find each part:

- **Read:** [The Microsoft.Extensions.AI.Evaluation libraries](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/libraries), Microsoft Learn
- **Packages:** [Microsoft.Extensions.AI.Evaluation](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation), [Microsoft.Extensions.AI.Evaluation.Quality](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Quality), [Microsoft.Extensions.AI.Evaluation.Reporting](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Reporting)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How a quality check works. The judge is a second model call:

```mermaid
sequenceDiagram
    participant T as Your test
    participant App as Your app
    participant Ev as GroundednessEvaluator
    participant J as Judge model
    T->>App: Question
    App-->>T: Answer
    T->>Ev: Question, answer, sources
    Ev->>J: Is this answer based on these sources? Score 1 to 5
    J-->>Ev: 4, with a reason
    Ev-->>T: Groundedness = 4
```

## Before you start

- Lesson 3.1 is done.
- No code today.

## Steps

1. Read **[the libraries page](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/libraries)**.
2. Copy this table into your notes and fill in the last column in your own words:

   | Check | Class | What it measures for DocsHelper |
   | --- | --- | --- |
   | Relevance | RelevanceEvaluator | |
   | Groundedness | GroundednessEvaluator | |
   | Completeness | CompletenessEvaluator | |
   | Retrieval | RetrievalEvaluator | |
   | Equivalence | EquivalenceEvaluator | |
   | Coherence | CoherenceEvaluator | |

3. Pick the two checks you will use in lesson 3.7. This course uses **Groundedness**, because DocsHelper must answer only from the documents, and **Relevance**, because it must answer the question that was asked.
4. Write one sentence on why a small local judge model, such as phi4-mini, gives rougher scores than a large cloud model, and why that is still useful for comparing two versions of your app.

## Done when

- [ ] The page is read.
- [ ] Your notes have the table filled in.
- [ ] Your notes name the 2 checks for DocsHelper.

## If something goes wrong

- **The page lists more checks than the table:** the agent checks, such as ToolCallAccuracyEvaluator, are for chapter 5. Skip them for now.

## Resources

- [The Microsoft.Extensions.AI.Evaluation libraries](https://learn.microsoft.com/en-us/dotnet/ai/evaluation/libraries)
- [Microsoft.Extensions.AI.Evaluation.Quality on NuGet](https://www.nuget.org/packages/Microsoft.Extensions.AI.Evaluation.Quality)

---

[← Previous: 3.1 Why evals matter](../../03-evals/3.01-why-evals/README.md) | [Next: 3.3 Evaluation quickstart →](../../03-evals/3.03-eval-quickstart/README.md)
