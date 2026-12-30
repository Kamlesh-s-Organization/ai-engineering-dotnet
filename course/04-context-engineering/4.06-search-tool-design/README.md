# 4.6 Design the search tool
Time: 75 min

## Goal

Refresh how function calling works, then design the `search_docs` tool that DocsHelper will give the model in lesson 4.8.

## At a glance

```mermaid
flowchart LR
    A[Re-read function calling] --> B[Run the sample again]
    B --> C[Write the tool description]
    C --> D[Decide what the tool returns]
```

Where to find each part:

- **Read:** [Function Calling](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/03-function-calling.md), Microsoft lesson 2 part 3
- **Run:** [MEAIFunctionsOllama sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MEAIFunctionsOllama)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How search_docs will work:

```mermaid
sequenceDiagram
    participant D as DocsHelper
    participant M as llama3.2
    participant T as search_docs
    D->>M: Question + tool: search_docs(query)
    M-->>D: Call search_docs("function calling model")
    D->>T: Run the search
    T-->>D: 3 chunks with keys
    D->>M: Here are the results
    M-->>D: Answer with [file.md#35;2]
```

## Before you start

- Lesson 4.5 is done.
- llama3.2 is downloaded. It handles tool calls better than phi4-mini.

## Steps

1. Read **[Function Calling](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/03-function-calling.md)** again, the part about `AIFunctionFactory` and `UseFunctionInvocation`.
2. In your Generative-AI-for-beginners-dotnet folder, run the sample again and watch for the tool call.

   ```powershell
   dotnet run --project .\samples\CoreSamples\MEAIFunctionsOllama
   ```

3. Write the tool's design in your notes:
   - **Name:** search_docs
   - **Description the model reads:** "Search the documents. Returns excerpts, each with its source key in square brackets."
   - **Parameter:** query, a short search phrase.
   - **Returns:** the top chunks as text, each starting with its key, such as `[file.md#2]`.
4. Write one sentence on why the description matters. (The model decides when to call a tool only from its name and description.)
5. Write one risk: the model might not call the tool at all and answer from memory. Your evals will show if that happens.

## Done when

- [ ] The sample ran and called its tool.
- [ ] Your notes have the search_docs design.

## Resources

- [Function Calling](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/03-function-calling.md)
- [MEAIFunctionsOllama sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MEAIFunctionsOllama)

---

[← Previous: 4.5 Plan the three changes](../../04-context-engineering/4.05-plan-changes/README.md) | [Next: 4.7 Chat history with a limit and a summary →](../../04-context-engineering/4.07-history-limit-summary/README.md)
