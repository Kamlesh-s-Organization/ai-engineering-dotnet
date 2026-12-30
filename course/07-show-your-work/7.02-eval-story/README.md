# 7.2 Add your eval story
Time: 75 min

## Goal

Turn your eval results from chapters 3 to 5 into one table that shows how each change moved the scores. Real numbers are what make a portfolio project stand out.

## At a glance

```mermaid
flowchart LR
    A[Collect your labs files] --> B[Build one score table]
    B --> C[Write what you learned]
    C --> D[Add it to the README]
```

Where to find each part:

- **Your results:** the files in labs: evals-baseline.txt, evals-500.txt, evals-1200.txt, baseline-ch4.md, evals-tool.txt and evals-5.8.txt
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The story your table tells:

```mermaid
flowchart LR
    B[Baseline<br/>chapter 3] --> C[Best chunk size<br/>lesson 3.8]
    C --> T[Best top<br/>lesson 4.4]
    T --> H[Chat history<br/>lesson 4.7]
    H --> S[Search as a tool<br/>lesson 4.8]
    S --> A[Agent with checker<br/>chapter 5]
```

## Before you start

- Lesson 7.1 is done.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. Count the passed tests in each results file.

   ```powershell
   Get-ChildItem labs\evals-*.txt | ForEach-Object {
       $passed = (Select-String "SCORE" $_.FullName).Count
       Write-Host "$($_.Name): $passed scored questions"
       Select-String "Passed:|Failed:" $_.FullName | Select-Object -Last 1
   }
   ```

2. Under **What I measured** in **src/DocsHelper/README.md**, add a table like this, one row per change:

   ```markdown
   | Change | Tests passed of 20 | Avg groundedness | Avg relevance | Right file found |
   | --- | --- | --- | --- | --- |
   | Baseline, 800 characters, top 3 | | | | |
   | Chunk size | | | | |
   | Top | | | | |
   | Search as a tool | | | | |
   ```

3. Under the table, write 3 sentences: which change helped most, which did not help, and one surprise.
4. Under **What I would do next**, write 2 ideas, such as a bigger judge model or more test questions.
5. Commit and push to the ch07 branch from lesson 7.1.

   ```powershell
   git add src\DocsHelper\README.md
   git commit -m "DocsHelper README: eval results"
   git push
   ```

## Done when

- [ ] The README has a score table with one row per change.
- [ ] The README says which change helped most.

## If something goes wrong

- **A results file is missing:** run that eval again with the setting from its lesson, or leave the row out and say why.

## Resources

- [Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/)

---

[← Previous: 7.1 Write the DocsHelper README](../../07-show-your-work/7.01-readme/README.md) | [Next: 7.3 Record a 2 minute demo video →](../../07-show-your-work/7.03-demo-video/README.md)
