# 2.2 Run the lesson 3 RAG sample on Ollama
Time: 45 min

## Goal

Run a complete RAG app on your laptop and read its code, so you know every step before you build your own.

## At a glance

```mermaid
flowchart LR
    A[Pull the course code] --> B[Run Ollama-02RAG]
    B --> C[Ask a question it can't answer]
    C --> D[Read Program.cs]
    D --> E[Write your notes]
```

Where to find each part:

- **Run:** [Ollama-02RAG sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-02RAG), with the commands in [Steps](#steps)
- **Read:** [sample README](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-02RAG/README.md) and [Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Program.cs)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

What the sample does, in order:

```mermaid
sequenceDiagram
    participant App as Ollama-02RAG
    participant E as all-minilm
    participant DB as sqlite-vec store
    participant M as phi4-mini
    App->>E: Embed 3 short documents
    App->>DB: Save documents and embeddings
    App->>E: Embed the question
    App->>DB: Find the 2 closest documents
    DB-->>App: library, pool
    App->>M: Answer only from these sources
    M-->>App: 9 AM [library]
```

## Before you start

- Lesson 2.1 is done.
- Ollama is running, and `ollama list` shows **all-minilm** and **phi4-mini**.
- Open a terminal in your Generative-AI-for-beginners-dotnet folder.

## Steps

1. Get the newest course code, so the sample matches this lesson.

   ```powershell
   git pull
   ```

2. Run the sample with its default question.

   ```powershell
   dotnet run --project .\samples\CoreSamples\Ollama-02RAG
   ```

   You should see `Embedding dimensions: 384`, two `Retrieved:` lines with **library** first, and an answer that says **9 AM** and cites `[library]`.

3. Ask a question the documents can't answer.

   ```powershell
   dotnet run --project .\samples\CoreSamples\Ollama-02RAG -- "What is the library director's name?"
   ```

   The model should say it does not know from these sources. This is the grounding prompt at work.

4. Open [Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Program.cs) in your editor. Find these five parts and write the line numbers in your notes:
   1. Where the two `OllamaApiClient` objects are made, one for chat and one for embeddings.
   2. The `CourseDocument` class with the `[VectorStoreVector(384)]` attribute.
   3. The loop that calls `GenerateVectorAsync` and `UpsertAsync`.
   4. The call to `SearchAsync` with `top: 2`.
   5. The system prompt that says to answer only from the sources.

## Done when

- [ ] The default run answered 9 AM and cited [library].
- [ ] The second question got a "don't know" answer.
- [ ] Your notes list the five parts of Program.cs.

## If something goes wrong

- **Expected 384 embedding dimensions:** the embedding model is not all-minilm. Run `ollama pull all-minilm` and clear any `OLLAMA_EMBEDDING_MODEL` setting.
- **Connection refused:** Ollama is not running. Open the Ollama app or run `ollama serve`.
- **The first run is slow:** NuGet packages download first. Later runs are faster.

## Resources

- [Ollama-02RAG sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-02RAG)
- [Ollama-only learning path](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/docs/ollama-learning-path.md), lesson 3 row
- [RAG lesson](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/02-retrieval-augmented-generation.md)

---

[← Previous: 2.1 What RAG and embeddings are](../../02-rag/2.01-rag-and-embeddings/README.md) | [Next: 2.3 Build the .NET vector search quickstart →](../../02-rag/2.03-vector-search-quickstart/README.md)
