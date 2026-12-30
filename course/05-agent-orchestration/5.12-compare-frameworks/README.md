# 5.12 Compare LangGraph and Agent Framework
Time: 75 min

## Goal

Write a short comparison of LangGraph and Microsoft Agent Framework that you could explain in an interview. This lesson ends chapter 5.

## At a glance

```mermaid
flowchart LR
    A[Collect your 5.9 to 5.11 notes] --> B[Fill the comparison table]
    B --> C[Write when to use each]
    C --> D[Finish chapter 5]
```

Where to find each part:

- **Your notes:** lessons 5.9, 5.10 and 5.11
- **Check against:** [Microsoft Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/) and [Introduction to LangGraph](https://academy.langchain.com/courses/intro-to-langgraph)
- **Finish chapter 5:** step 4 in [Steps](#steps)

What you have built in this chapter, for your summary:

```mermaid
flowchart TD
    Q[Question] --> D[Drafter agent]
    D -->|search_docs| SD[Your search]
    D -->|list_documents| MCP[Your MCP server]
    D --> C[Checker agent]
    C --> H{Person approves}
    H --> F[Saved answer]
```

## Before you start

- Lesson 5.11 is done.

## Steps

1. Create **labs/frameworks.md** with this table, and fill it in from your notes:

   ```markdown
   | Idea | LangGraph | Agent Framework |
   | --- | --- | --- |
   | Language | Python, JavaScript | C#, Python |
   | A step in the flow | | |
   | How steps connect | | |
   | Shared state | | |
   | Pause for a person | | |
   | Save and resume | | |
   | Tools | | |
   ```

2. Under the table, write 3 sentences: when you would pick LangGraph, when you would pick Agent Framework, and what is the same in both.
3. Commit.

   ```powershell
   git add labs\frameworks.md
   git commit -m "Compare LangGraph and Agent Framework"
   ```

4. Finish chapter 5:
   1. Write a short chapter 5 summary in my-journey/notes: what you built and one thing you learned.
   2. Write your chapter 5 LinkedIn post from [templates/my-journey/linkedin/post-template.md](../../../templates/my-journey/linkedin/post-template.md).
   3. Commit your work on a branch and push it.

   ```powershell
   git switch -c ch05
   git add .
   git commit -m "Chapter 5 done: agent orchestration"
   git push -u origin ch05
   ```

   4. On GitHub, open a pull request from **ch05** into **main** in your own repo. Check the changes, then merge it with **Create a merge commit**.
   5. Update main and tag the chapter.

   ```powershell
   git switch main
   git pull
   git tag ch05-done
   git push origin ch05-done
   ```

## Done when

- [ ] labs/frameworks.md has the full table and 3 sentences.
- [ ] The ch05-done tag is on GitHub.

## Resources

- [Microsoft Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/)
- [Introduction to LangGraph](https://academy.langchain.com/courses/intro-to-langgraph)
- [Human-in-the-loop in workflows](https://learn.microsoft.com/en-us/agent-framework/workflows/human-in-the-loop)

---

[← Previous: 5.11 LangGraph, module 3](../../05-agent-orchestration/5.11-langgraph-3/README.md) | [Next: 6.1 Inference optimization and Hugging Face →](../../06-know-about-topics/6.01-inference-huggingface/README.md)
