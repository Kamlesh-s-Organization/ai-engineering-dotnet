# 3.8 Compare two chunk sizes
Time: 75 min

## Goal

Use your evals to make a real decision: build DocsHelper with small and large chunks, score both, and keep the better one. This lesson ends chapter 3.

## At a glance

```mermaid
flowchart LR
    A[Ingest with 500 characters] --> B[Run evals]
    C[Ingest with 1200 characters] --> D[Run evals]
    B & D --> E[Compare with the 800 baseline]
    E --> F[Keep the winner]
    F --> G[Finish chapter 3]
```

Where to find each part:

- **Baseline:** labs/evals-baseline.txt from lesson 3.7
- **Chunking ideas:** the chunking part of the [embeddings lesson](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/01-embeddings-semantic-search.md)
- **Finish chapter 3:** step 6 in [Steps](#steps)

The experiment:

```mermaid
flowchart TD
    D[data/docs] --> S5[ingest 500] --> DB5[(docshelper-500.db)] --> E5[evals]
    D --> S8[ingest 800<br/>your baseline] --> DB8[(docshelper.db)] --> E8[evals]
    D --> S12[ingest 1200] --> DB12[(docshelper-1200.db)] --> E12[evals]
    E5 & E8 & E12 --> T[Score table in your notes]
```

## Before you start

- Lesson 3.7 is done, and you have your baseline numbers.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. Build a database with small chunks of 500 characters and score it.

   ```powershell
   $env:DOCSHELPER_DB = "$PWD\data\docshelper-500.db"
   dotnet run --project src\DocsHelper -- ingest 500
   dotnet test src\DocsHelper.Evals --logger "console;verbosity=detailed" | Tee-Object labs\evals-500.txt
   ```

2. Do the same with large chunks of 1200 characters.

   ```powershell
   $env:DOCSHELPER_DB = "$PWD\data\docshelper-1200.db"
   dotnet run --project src\DocsHelper -- ingest 1200
   dotnet test src\DocsHelper.Evals --logger "console;verbosity=detailed" | Tee-Object labs\evals-1200.txt
   ```

3. Clear the setting, so the app goes back to the normal database.

   ```powershell
   Remove-Item Env:DOCSHELPER_DB
   ```

4. Fill in this table in your notes from the three files:

   | Chunk size | Tests passed | Average groundedness | Average relevance | Right file found |
   | --- | --- | --- | --- | --- |
   | 500 | | | | |
   | 800 | | | | |
   | 1200 | | | | |

   This command shows the SCORE lines of one file, so you can count them:

   ```powershell
   Select-String "SCORE" labs\evals-500.txt
   ```

5. Keep the best size. If it is not 800, change `size : 800` in Program.cs to the winner, then delete the normal database and rebuild it. Without the delete, chunks from the old size stay in the database and show up in your searches:

   ```powershell
   Remove-Item data\docshelper.db
   dotnet run --project src\DocsHelper -- ingest
   ```

6. Finish chapter 3:
   1. Write a short chapter 3 summary in my-journey/notes: what you built and one thing you learned.
   2. Write your chapter 3 LinkedIn post from [templates/my-journey/linkedin/post-template.md](../../../templates/my-journey/linkedin/post-template.md).
   3. Commit your work on a branch and push it.

   ```powershell
   git switch -c ch03
   git add .
   git commit -m "Chapter 3 done: evals"
   git push -u origin ch03
   ```

   4. On GitHub, open a pull request from **ch03** into **main** in your own repo. Check the changes, then merge it with **Create a merge commit**.
   5. Update main and tag the chapter.

   ```powershell
   git switch main
   git pull
   git tag ch03-done
   git push origin ch03-done
   ```

## Done when

- [ ] You have eval results for 500, 800 and 1200.
- [ ] Your notes have the filled table and the size you kept.
- [ ] The ch03-done tag is on GitHub.

## If something goes wrong

- **All three score the same:** your questions may be too easy. Add two harder questions and run again.
- **Scores jump around between runs:** small judges vary. If two sizes are close, run both again and use the average.

## Resources

- [Embeddings and semantic search](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/03-AIPatternsAndApplications/01-embeddings-semantic-search.md)
- [Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/)

---

[← Previous: 3.7 Add DocsHelper.Evals](../../03-evals/3.07-docshelper-evals/README.md) | [Next: 4.1 Context engineering, first read →](../../04-context-engineering/4.01-context-eng-read-1/README.md)
