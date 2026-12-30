# 2.3 Build the .NET vector search quickstart
Time: 45 min

## Goal

Build a small search app yourself, from an empty folder, using Microsoft's vector search quickstart with a local Ollama model instead of Azure.

## At a glance

```mermaid
flowchart LR
    A[Read the quickstart] --> B[Create a console app]
    B --> C[Add 3 packages]
    C --> D[Paste the code]
    D --> E[Run a search]
```

Where to find each part:

- **Read:** [Build a .NET AI vector search app](https://learn.microsoft.com/en-us/dotnet/ai/quickstarts/build-vector-search-app), Microsoft Learn
- **Packages:** [OllamaSharp](https://www.nuget.org/packages/OllamaSharp), [Microsoft.Extensions.AI](https://www.nuget.org/packages/Microsoft.Extensions.AI), [CommunityToolkit.VectorData.InMemory](https://www.nuget.org/packages/CommunityToolkit.VectorData.InMemory)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The only change from the quickstart is where the embeddings come from:

```mermaid
flowchart LR
    subgraph QS [Quickstart]
        Q1[Azure OpenAI embeddings]
    end
    subgraph TL [This lesson]
        Q2[Ollama all-minilm<br/>384 numbers, free, local]
    end
    Q1 -.replaced by.-> Q2
    Q2 --> S[(InMemoryVectorStore)]
```

## Before you start

- Lesson 2.2 is done.
- Open a terminal in your course repo folder, ai-engineering-dotnet.

## Steps

1. Read the **[quickstart](https://learn.microsoft.com/en-us/dotnet/ai/quickstarts/build-vector-search-app)** once from top to bottom. Skip its Azure and OpenAI setup sections. You don't need any keys.
2. Create a practice app in a labs folder.

   ```powershell
   dotnet new console -o labs\VectorSearchLab
   cd labs\VectorSearchLab
   dotnet add package Microsoft.Extensions.AI
   dotnet add package OllamaSharp
   dotnet add package CommunityToolkit.VectorData.InMemory
   ```

3. Replace everything in **Program.cs** with this code. It follows the quickstart, with Ollama for the embeddings.

   ```csharp
   using CommunityToolkit.VectorData.InMemory;
   using Microsoft.Extensions.AI;
   using Microsoft.Extensions.VectorData;
   using OllamaSharp;

   IEmbeddingGenerator<string, Embedding<float>> generator =
       new OllamaApiClient(new Uri("http://localhost:11434"), "all-minilm");

   var services = new List<CloudService>
   {
       new() { Key = 0, Name = "Blob Storage", Description = "Stores files such as documents, pictures and backups." },
       new() { Key = 1, Name = "SQL Database", Description = "A managed relational database for structured data." },
       new() { Key = 2, Name = "Functions", Description = "Runs small pieces of code when an event happens, without managing servers." },
       new() { Key = 3, Name = "App Service", Description = "Hosts web apps and APIs." },
       new() { Key = 4, Name = "Service Bus", Description = "Sends messages between apps reliably, using queues and topics." },
       new() { Key = 5, Name = "Key Vault", Description = "Keeps secrets, keys and certificates safe." }
   };

   var store = new InMemoryVectorStore();
   var collection = store.GetCollection<int, CloudService>("cloudservices");
   await collection.EnsureCollectionExistsAsync();

   foreach (var service in services)
   {
       service.Vector = await generator.GenerateVectorAsync(service.Description);
       await collection.UpsertAsync(service);
   }

   string query = "Which service should I use to store my Word documents?";
   var queryVector = await generator.GenerateVectorAsync(query);

   await foreach (var result in collection.SearchAsync(queryVector, top: 1))
   {
       Console.WriteLine($"Name: {result.Record.Name}");
       Console.WriteLine($"Description: {result.Record.Description}");
       Console.WriteLine($"Score: {result.Score}");
   }

   internal sealed class CloudService
   {
       [VectorStoreKey]
       public int Key { get; set; }

       [VectorStoreData]
       public string Name { get; set; } = "";

       [VectorStoreData]
       public string Description { get; set; } = "";

       [VectorStoreVector(384, DistanceFunction = DistanceFunction.CosineSimilarity)]
       public ReadOnlyMemory<float> Vector { get; set; }
   }
   ```

4. Run it.

   ```powershell
   dotnet run
   ```

   You should see **Blob Storage** with a score between 0 and 1.

5. Change the query to "I need to run code when a file arrives" and run again. You should see **Functions**.
6. Change `top: 1` to `top: 3` and run again. Write in your notes how the scores drop from the first result to the third.
7. Go back to the repo folder: `cd ..\..`

## Done when

- [ ] The first run printed Blob Storage.
- [ ] The second query printed Functions.
- [ ] Your notes say what top does and how the scores changed.

## If something goes wrong

- **A build error on a vector store method name:** these names changed during 2025. Compare with the code on the [quickstart page](https://learn.microsoft.com/en-us/dotnet/ai/quickstarts/build-vector-search-app) and use its current names. Only the embedding generator line should differ.
- **The vector has the wrong length:** the attribute says 384, which matches all-minilm. Another embedding model needs another number.

## Resources

- [Build a .NET AI vector search app](https://learn.microsoft.com/en-us/dotnet/ai/quickstarts/build-vector-search-app)
- [CommunityToolkit.VectorData.InMemory on NuGet](https://www.nuget.org/packages/CommunityToolkit.VectorData.InMemory)
- [OllamaSharp on NuGet](https://www.nuget.org/packages/OllamaSharp)
- [all-minilm model page](https://ollama.com/library/all-minilm)

---

[← Previous: 2.2 Run the lesson 3 RAG sample on Ollama](../../02-rag/2.02-lesson3-rag-sample/README.md) | [Next: 2.4 Pick your documents and plan DocsHelper →](../../02-rag/2.04-plan-docshelper/README.md)
