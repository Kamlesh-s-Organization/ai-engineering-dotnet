# 3.6 Write test questions, part 2
Time: 75 min

## Goal

Grow the test set to 20 questions, and run DocsHelper on all of them by hand once, so you know where it is weak.

## At a glance

```mermaid
flowchart LR
    A[Add 10 more questions] --> B[Run DocsHelper on all 20]
    B --> C[Mark right file and right answer]
    C --> D[Find the weak spots]
```

Where to find each part:

- **Your file:** data/evals/questions.json from lesson 3.5
- **Your app:** the ask mode from lesson 2.7
- **Notes:** [notes template](../../../templates/lesson-notes.md)

## Before you start

- Lesson 3.5 is done.

## Steps

1. Add 10 more questions to **data/evals/questions.json**, using the same mix as lesson 3.5. You need 20 in total, with at least 2 that the documents can't answer.
2. Check the count.

   ```powershell
   Get-Content data\evals\questions.json -Raw | ConvertFrom-Json | Measure-Object
   ```

   You should see **Count : 20**.

3. Run DocsHelper on every question with this loop. It prints each question, the files found and the answer.

   ```powershell
   $questions = Get-Content data\evals\questions.json -Raw | ConvertFrom-Json
   foreach ($q in $questions) {
       Write-Host "=== $($q.question)  (expected file: $($q.source))"
       dotnet run --project src\DocsHelper -- ask $q.question
   }
   ```

4. In your notes, make a table with one row per question and two columns: **right file found** (yes or no) and **right answer** (yes or no).
5. Write the two kinds of question where DocsHelper does worst. These are what your evals will watch.
6. Commit.

   ```powershell
   git add data\evals
   git commit -m "Test questions: 20 in total"
   ```

## Done when

- [ ] questions.json has 20 questions.
- [ ] Your notes have a yes or no table for all 20.
- [ ] Your notes name the 2 weakest kinds of question.

## If something goes wrong

- **The loop is slow:** each question takes a few seconds. 20 questions take a few minutes. Let it run.

## Resources

- [Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/)

---

[← Previous: 3.5 Write test questions, part 1](../../03-evals/3.05-test-questions-1/README.md) | [Next: 3.7 Add DocsHelper.Evals →](../../03-evals/3.07-docshelper-evals/README.md)
