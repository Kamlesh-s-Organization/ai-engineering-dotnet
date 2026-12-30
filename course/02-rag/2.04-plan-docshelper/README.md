# 2.4 Pick your documents and plan DocsHelper
Time: 45 min

## Goal

Choose the documents your app will search, and plan the app you build in lessons 2.6 and 2.7.

## At a glance

```mermaid
flowchart LR
    A[Pick 20 to 30 public documents] --> B[Copy them to data/docs]
    B --> C[Write 5 test questions]
    C --> D[Draw your DocsHelper plan]
```

Where to find each part:

- **Documents:** the lesson pages of [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet), MIT licensed, already on your laptop
- **Plan:** the diagram below, copied into your notes
- **Notes:** [notes template](../../../templates/lesson-notes.md)

What DocsHelper will do:

```mermaid
flowchart TD
    subgraph Ingest [Ingest mode]
        F[data/docs/*.md] --> CH[Chunks of about 800 characters]
        CH --> EM[all-minilm embeddings]
        EM --> DB[(data/docshelper.db)]
    end
    subgraph Ask [Ask mode]
        Q[Question] --> QE[Question embedding]
        QE --> TOP[Top 3 chunks from the store]
        DB --> TOP
        TOP --> ANS[phi4-mini answer<br/>with file names]
    end
```

## Before you start

- Lesson 2.3 is done.
- Use only public documents. Never put work or client files in this repo.

## Steps

1. Copy the course's lesson pages into your repo. Run this from your ai-engineering-dotnet folder, and change the first path if your course code is somewhere else.

   ```powershell
   $course = "C:\code\Generative-AI-for-beginners-dotnet"
   New-Item -ItemType Directory -Force data\docs | Out-Null
   Get-ChildItem "$course\0[1-5]-*\*.md" | ForEach-Object {
       Copy-Item $_.FullName ("data\docs\" + $_.Directory.Name + "-" + $_.Name)
   }
   Get-ChildItem data\docs\*.md | Measure-Object
   ```

   The last line prints a **Count**. You want about 20 to 30 files. You can also add your own public notes as .md files.

2. Open three of the files and check they are plain text you can read.
3. Write 5 questions in your notes that these documents answer, with the file that holds each answer. For example: "Which model does the Ollama route use for function calling?" You will reuse these in chapter 3.
4. Copy the DocsHelper diagram above into your notes, and add one line under each box saying what it does.
5. Commit the documents.

   ```powershell
   git add data\docs
   git commit -m "Add documents for DocsHelper"
   ```

## Done when

- [ ] data/docs has 20 to 30 .md files.
- [ ] Your notes have 5 questions, each with the file that answers it.
- [ ] Your notes have the DocsHelper plan.

## If something goes wrong

- **Count is 0:** the `$course` path is wrong. Run `Get-ChildItem $course` to check it.
- **A file name repeats:** the copy command adds the folder name to each file, so files called readme.md stay apart.

## Resources

- [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet), MIT licence
- [Microsoft lesson 3 overview](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/readme.md)

---

[← Previous: 2.3 Build the .NET vector search quickstart](../../02-rag/2.03-vector-search-quickstart/README.md) | [Next: 2.5 Read RAG in Agent Framework →](../../02-rag/2.05-rag-agent-framework/README.md)
