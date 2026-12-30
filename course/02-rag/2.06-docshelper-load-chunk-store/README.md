# 2.6 DocsHelper part 1: load, chunk and store
Time: 45 min

## Goal

Start DocsHelper: read every document in data/docs, split it into chunks, turn each chunk into an embedding and save it in a local database.

## At a glance

```mermaid
flowchart LR
    A[Create src/DocsHelper] --> B[Add 4 packages]
    B --> C[Paste the ingest code]
    C --> D[Run ingest]
    D --> E[Check the chunk count]
```

Where to find each part:

- **Model to copy:** [Ollama-02RAG Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Program.cs), which uses the same packages
- **Packages:** [Microsoft.Extensions.AI](https://www.nuget.org/packages/Microsoft.Extensions.AI), [OllamaSharp](https://www.nuget.org/packages/OllamaSharp), [ElBruno.Connectors.SqliteVec](https://www.nuget.org/packages/ElBruno.Connectors.SqliteVec), [SQLitePCLRaw.lib.e_sqlite3](https://www.nuget.org/packages/SQLitePCLRaw.lib.e_sqlite3)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How a document becomes chunks:

```mermaid
flowchart LR
    F[one .md file] --> P[Split on blank lines<br/>into paragraphs]
    P --> J[Join paragraphs until<br/>about 800 characters]
    J --> K1[chunk 0]
    J --> K2[chunk 1]
    J --> K3[chunk 2]
    K1 & K2 & K3 --> E[all-minilm<br/>384 numbers each]
    E --> DB[(data/docshelper.db)]
```

## Before you start

- Lesson 2.5 is done, and data/docs has your documents from lesson 2.4.
- Open a terminal in your ai-engineering-dotnet folder. Run every command in this lesson from there.

## Steps

1. Create the project and add the packages. These are the same packages the Ollama-02RAG sample uses.

   ```powershell
   dotnet new console -o src\DocsHelper
   dotnet add src\DocsHelper package Microsoft.Extensions.AI
   dotnet add src\DocsHelper package OllamaSharp
   dotnet add src\DocsHelper package ElBruno.Connectors.SqliteVec
   dotnet add src\DocsHelper package SQLitePCLRaw.lib.e_sqlite3
   ```

2. Keep the database out of git.

   ```powershell
   Add-Content .gitignore "`n*.db"
   ```

3. Add a file **src/DocsHelper/DocChunk.cs** with this record class.

   ```csharp
   using Microsoft.Extensions.VectorData;

   public sealed class DocChunk
   {
       [VectorStoreKey]
       public string Key { get; set; } = "";

       [VectorStoreData]
       public string Source { get; set; } = "";

       [VectorStoreData]
       public string Text { get; set; } = "";

       [VectorStoreVector(384, DistanceFunction = DistanceFunction.CosineSimilarity)]
       public ReadOnlyMemory<float> Embedding { get; set; }
   }
   ```

4. Replace everything in **src/DocsHelper/Program.cs** with this code.

   ```csharp
   using ElBruno.Connectors.SqliteVec;
   using Microsoft.Extensions.AI;
   using OllamaSharp;
   using System.Text;

   string mode = args.FirstOrDefault() ?? "ingest";
   int chunkSize = 800;

   using var http = new HttpClient
   {
       BaseAddress = new Uri("http://localhost:11434"),
       Timeout = TimeSpan.FromMinutes(2)
   };
   using IEmbeddingGenerator<string, Embedding<float>> embeddings =
       new OllamaApiClient(http, "all-minilm");

   string database = Path.GetFullPath(Path.Combine("data", "docshelper.db"));
   using var chunks = new SqliteVecVectorStoreCollection<string, DocChunk>(
       "chunks", $"Data Source={database}", embeddings);
   await chunks.EnsureCollectionExistsAsync();

   if (mode == "ingest")
   {
       int count = 0;
       foreach (string file in Directory.EnumerateFiles(Path.Combine("data", "docs"), "*.md"))
       {
           string name = Path.GetFileName(file);
           int part = 0;
           foreach (string piece in Split(await File.ReadAllTextAsync(file), chunkSize))
           {
               var chunk = new DocChunk { Key = $"{name}#{part++}", Source = name, Text = piece };
               chunk.Embedding = await embeddings.GenerateVectorAsync(piece);
               await chunks.UpsertAsync(chunk);
               count++;
           }
       }
       Console.WriteLine($"Stored {count} chunks in {database}");
   }

   static IEnumerable<string> Split(string text, int maxChars)
   {
       var current = new StringBuilder();
       var paragraphs = text.Replace("\r\n", "\n")
           .Split("\n\n", StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
       foreach (string paragraph in paragraphs)
       {
           if (current.Length > 0 && current.Length + paragraph.Length > maxChars)
           {
               yield return current.ToString();
               current.Clear();
           }
           current.AppendLine(paragraph);
       }
       if (current.Length > 0) yield return current.ToString();
   }
   ```

5. Run the ingest. It takes a minute or two the first time.

   ```powershell
   dotnet run --project src\DocsHelper -- ingest
   ```

   You should see `Stored N chunks in ...\data\docshelper.db`, where N is a few hundred for 20 to 30 files.

6. Run it a second time. N should be the same, because `UpsertAsync` replaces chunks with the same key instead of adding copies.
7. Commit.

   ```powershell
   git add src .gitignore
   git commit -m "DocsHelper part 1: ingest documents"
   ```

## Done when

- [ ] The ingest printed a chunk count.
- [ ] A second run printed the same count.
- [ ] data/docshelper.db exists and is not in git.

## If something goes wrong

- **Could not find a part of the path data\docs:** you ran the command from inside src. Go back to the ai-engineering-dotnet folder.
- **A build error in SqliteVecVectorStoreCollection:** compare with [Ollama-02RAG Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Program.cs) and the package versions in its [project file](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/Ollama-02RAG/Ollama-02RAG.csproj). Your code uses the same calls.
- **The ingest is slow:** each chunk is one call to all-minilm. A few hundred chunks take a minute or two on a laptop.

## Resources

- [Ollama-02RAG sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-02RAG)
- [ElBruno.Connectors.SqliteVec on NuGet](https://www.nuget.org/packages/ElBruno.Connectors.SqliteVec)
- [Embeddings lesson](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/01-embeddings-semantic-search.md)

---

[← Previous: 2.5 Read RAG in Agent Framework](../../02-rag/2.05-rag-agent-framework/README.md) | [Next: 2.7 DocsHelper part 2: answer with sources →](../../02-rag/2.07-docshelper-answer-with-sources/README.md)
