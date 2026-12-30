# 1.4 Function calling and middleware
Time: 45 min

## Goal

Let a model call your C# code when it needs data it does not have, and add a cache so the same question is not paid for twice. This lesson ends chapter 1.

## At a glance

```mermaid
flowchart LR
    A[Read Microsoft lesson 2, part 3] --> B[Run the function calling sample]
    B --> C[Read part 4]
    C --> D[Run the cache sample]
    D --> E[Finish chapter 1]
```

Where to find each part:

- **Read part 3:** [Function Calling](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/03-function-calling.md)
- **Run:** [function calling sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MEAIFunctionsOllama), with the command in [Steps](#steps)
- **Read part 4:** [Middleware Pipelines](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/04-middleware-pipeline.md)
- **Run:** [cache sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques), with the command in [Steps](#steps)
- **Finish chapter 1:** step 5 in [Steps](#steps)

How function calling works:

```mermaid
sequenceDiagram
    participant App as Your C#35; app
    participant M as llama3.2
    participant F as GetWeather function
    App->>M: What is the weather in Paris? (tools: GetWeather)
    M-->>App: Please call GetWeather("Paris")
    App->>F: GetWeather("Paris")
    F-->>App: 18 C, cloudy
    App->>M: Here is the result
    M-->>App: It is 18 C and cloudy in Paris
```

How the cache middleware works:

```mermaid
flowchart LR
    Q[Question] --> C{In the cache?}
    C -->|yes| R[Answer from cache<br/>no model call]
    C -->|no| M[Ask the model] --> S[Save in cache] --> R2[Answer]
```

## Before you start

- Lesson 1.3 is done.
- llama3.2 is downloaded. Check with ollama list.

## Steps

1. Read lesson 2, part 3: **[Function Calling](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/03-function-calling.md)**.
2. Run the [function calling sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MEAIFunctionsOllama). You should see a maths answer with no tools, then the model calling a weather tool.

   ```powershell
   dotnet run --project .\samples\CoreSamples\MEAIFunctionsOllama
   ```

3. Read part 4: **[Middleware Pipelines](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/04-middleware-pipeline.md)**.
4. Run the [cache sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques). You should get two matching answers but only one model call.

   ```powershell
   dotnet run --project .\samples\CoreSamples\Ollama-01Techniques -- cache
   ```

5. Finish chapter 1:
   1. Write a short chapter 1 summary in my-journey/notes: what you built and one thing you learned.
   2. Write your chapter 1 LinkedIn post from [templates/my-journey/linkedin/post-template.md](../../../templates/my-journey/linkedin/post-template.md).
   3. Commit your work on a branch and push it.

   ```powershell
   git switch -c ch01
   git add .
   git commit -m "Chapter 1 done: setup and AI basics"
   git push -u origin ch01
   ```

   4. On GitHub, open a pull request from **ch01** into **main** in your own repo. Check the changes, then merge it with **Create a merge commit**.
   5. Update main and tag the chapter.

   ```powershell
   git switch main
   git pull
   git tag ch01-done
   git push origin ch01-done
   ```

## Done when

- [ ] The function calling sample showed the model calling the weather tool.
- [ ] The cache sample showed two answers and one model call.
- [ ] Your chapter 1 notes and LinkedIn post are written.
- [ ] The ch01-done tag is on GitHub.

## If something goes wrong

- The model answers the weather question without calling the tool: check the sample uses llama3.2. phi4-mini is weaker at tool calls.
- The tag push says it already exists: you tagged before. Skip that step.

## Resources

- Part 3: [Function Calling](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/03-function-calling.md)
- Part 4: [Middleware Pipelines](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/04-middleware-pipeline.md)
- [Function calling sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MEAIFunctionsOllama)
- [Cache sample: Ollama-01Techniques](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques)
- [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet), lesson 2

---

[← Previous: 1.3 Chat, streaming and structured output](../../01-setup-and-basics/1.03-chat-streaming-structured/README.md) | [Next: 2.1 What RAG and embeddings are →](../../02-rag/2.01-rag-and-embeddings/README.md)
