# 2.1 What RAG and embeddings are
Time: 45 min

## Goal

Understand how an app can make a model answer from your own documents, and what an embedding is.

## At a glance

```mermaid
flowchart LR
    A[Read the embeddings lesson] --> B[Read the RAG lesson]
    B --> C[Write 3 definitions in your notes]
    C --> D[Answer the self-check questions]
```

Where to find each part:

- **Read:** [Embeddings and semantic search](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/01-embeddings-semantic-search.md), part 1 of Microsoft lesson 3
- **Read:** [Retrieval-augmented generation (RAG)](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/02-retrieval-augmented-generation.md), part 2 of Microsoft lesson 3
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How RAG works. You build every box in this picture during this chapter:

```mermaid
flowchart LR
    D[Your documents] --> C[Split into chunks]
    C --> E[Turn each chunk into an embedding<br/>all-minilm, 384 numbers]
    E --> V[(Vector store)]
    Q[Your question] --> QE[Embedding of the question]
    QE --> S{Find the closest chunks}
    V --> S
    S --> P[Prompt: question + closest chunks]
    P --> M[phi4-mini answers<br/>and cites the source]
```

## Before you start

- Chapter 1 is done.
- No code today. This is a reading lesson.

## Steps

1. Read **[Embeddings and semantic search](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/01-embeddings-semantic-search.md)**. Skip any Azure setup. You will use Ollama.
2. Read **[Retrieval-augmented generation (RAG)](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/02-retrieval-augmented-generation.md)**.
3. In your notes, write one plain sentence for each word:
   - **Chunk:** a small piece of a document.
   - **Embedding:** a list of numbers that stands for the meaning of a piece of text. Texts with close meaning get close numbers.
   - **Vector store:** a database that finds the embeddings closest to a question's embedding.
   Use your own words, not these.
4. Answer the self-check questions at the end of each part in your notes.
5. Write one question about your own documents that RAG could answer. You will use it in lesson 2.4.

## Done when

- [ ] Both parts of Microsoft lesson 3 are read.
- [ ] Your notes have your own definitions of chunk, embedding and vector store.
- [ ] Your notes have one question RAG could answer for you.

## If something goes wrong

- The lesson shows Azure code: that is one way to run it. The Ollama route in lesson 2.2 uses the same ideas with local models.

## Resources

- [Embeddings and semantic search](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/01-embeddings-semantic-search.md)
- [Retrieval-augmented generation (RAG)](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/02-retrieval-augmented-generation.md)
- [Microsoft lesson 3 overview](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/readme.md)

---

[← Previous: 1.4 Function calling and middleware](../../01-setup-and-basics/1.04-function-calling-middleware/README.md) | [Next: 2.2 Run the lesson 3 RAG sample on Ollama →](../../02-rag/2.02-lesson3-rag-sample/README.md)
