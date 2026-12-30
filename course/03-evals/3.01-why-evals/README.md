# 3.1 Why evals matter
Time: 45 min

## Goal

Understand what an eval is and why every AI app needs one, before you write any.

## At a glance

```mermaid
flowchart LR
    A[Read Hamel's post] --> B[Write 3 notes]
    B --> C[Look back at your 2.7 scores]
    C --> D[Plan what to measure]
```

Where to find each part:

- **Read:** [Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/) by Hamel Husain, about 20 minutes
- **Look back:** your lesson 2.7 notes, where you scored 5 questions by hand
- **Notes:** [notes template](../../../templates/lesson-notes.md)

An eval is a test for AI answers. It works like a unit test, with one difference: a score instead of pass or fail.

```mermaid
flowchart LR
    Q[Test questions<br/>with expected answers] --> APP[Your AI app]
    APP --> A[Answers]
    A --> J{{Scorer<br/>code or a judge model}}
    Q --> J
    J --> S[Score per question]
    S --> C{Better than last time?}
    C -->|yes| K[Keep the change]
    C -->|no| R[Undo it]
```

## Before you start

- Chapter 2 is done.
- No code today. This is a reading lesson.

## Steps

1. Read **[Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/)**.
2. Write 3 notes: one idea you agree with, one you are not sure about, and one you will use in DocsHelper.
3. Open your lesson 2.7 notes. You scored 5 questions by hand: right file found, right answer. Write how long that took, and how long it would take for 50 questions after every change.
4. Write in your notes what you want to measure for DocsHelper. For example: did it find the right file, is the answer based only on the sources, does it answer the question that was asked.

## Done when

- [ ] The post is read.
- [ ] Your notes have 3 points from the post.
- [ ] Your notes list what you want to measure in DocsHelper.

## If something goes wrong

- **The post talks about tools you don't use:** that is fine. The ideas matter, not the tools. You will use Microsoft's C# library in 3.2.

## Resources

- [Your AI Product Needs Evals](https://hamel.dev/blog/posts/evals/), Hamel Husain

---

[← Previous: 2.7 DocsHelper part 2: answer with sources](../../02-rag/2.07-docshelper-answer-with-sources/README.md) | [Next: 3.2 Microsoft.Extensions.AI.Evaluation →](../../03-evals/3.02-meai-evaluation/README.md)
