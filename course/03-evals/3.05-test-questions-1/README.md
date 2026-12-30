# 3.5 Write test questions, part 1
Time: 75 min

## Goal

Write the first 10 test questions for DocsHelper, each with its expected answer and the file that holds it.

## At a glance

```mermaid
flowchart LR
    A[Start from your 5 questions] --> B[Add 5 more]
    B --> C[Check each answer in the file]
    C --> D[Save questions.json]
```

Where to find each part:

- **Your questions:** your lesson 2.4 and 2.7 notes
- **Your documents:** the data/docs folder in your repo
- **Notes:** [notes template](../../../templates/lesson-notes.md)

A good test set has different kinds of questions:

```mermaid
mindmap
  root((10 test questions))
    Easy facts
      One file holds the answer
    Hard facts
      The answer is in a long file
    Two files
      The answer needs two sources
    Not in the documents
      Expected answer is I don't know
```

## Before you start

- Lesson 3.4 is done.
- Open your ai-engineering-dotnet folder in your editor.

## Steps

1. Create the file **data/evals/questions.json**.

   ```powershell
   New-Item -ItemType Directory -Force data\evals | Out-Null
   New-Item data\evals\questions.json
   ```

2. Put your 5 questions from lesson 2.4 in it, in this format. One object per question:

   ```json
   [
     {
       "question": "What is IChatClient and why is it useful?",
       "expected": "One interface for talking to any AI provider, so you can switch models without changing your code",
       "source": "02-GenerativeAITechniques-01-text-completions-chat.md"
     }
   ]
   ```

3. For each question, open the source file and check the expected answer is really there. Fix any that are wrong.
4. Add 5 more questions, so you have 10:
   - 2 questions whose answer is in a long file.
   - 2 questions that need two files. Put both file names in source, with a comma.
   - 1 question your documents can't answer. Set expected to `I don't know from these sources.` and source to an empty string.
5. Check the file is valid JSON.

   ```powershell
   Get-Content data\evals\questions.json -Raw | ConvertFrom-Json | Measure-Object
   ```

   You should see **Count : 10**.

6. Commit.

   ```powershell
   git add data\evals
   git commit -m "Add 10 test questions"
   ```

## Done when

- [ ] data/evals/questions.json has 10 questions.
- [ ] You checked every expected answer against its file.
- [ ] The PowerShell check shows Count 10.

## If something goes wrong

- **ConvertFrom-Json gives an error:** a comma or a quote is missing. The error message names the line.

## Resources

- [Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/), the part on writing test cases

---

[← Previous: 3.4 Evaluation reporting](../../03-evals/3.04-eval-reporting/README.md) | [Next: 3.6 Write test questions, part 2 →](../../03-evals/3.06-test-questions-2/README.md)
