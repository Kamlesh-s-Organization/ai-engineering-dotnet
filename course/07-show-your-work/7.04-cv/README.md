# 7.4 Update your CV
Time: 75 min

## Goal

Add DocsHelper to your CV and LinkedIn profile in a way that shows real AI engineering skills. This lesson ends the course.

## At a glance

```mermaid
flowchart LR
    A[Write one CV line] --> B[Add skills]
    B --> C[Write the course post]
    C --> D[Tag the course done]
```

Where to find each part:

- **Your results:** the score table in src/DocsHelper/README.md
- **Post template:** [templates/my-journey/linkedin/post-template.md](../../../templates/my-journey/linkedin/post-template.md)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

Everything you built:

```mermaid
mindmap
  root((DocsHelper))
    RAG
      Local embeddings
      Answers with sources
    Evals
      20 test questions
      Groundedness and relevance
    Context engineering
      History limit and summary
      Search as a tool
    Agents
      Two tools, one over MCP
      Checker agent
      Human approval
```

## Before you start

- Lesson 7.3 is done.

## Steps

1. Write one CV line in your notes. Use real numbers from your README. For example: "Built DocsHelper, a RAG and agent app in C# with Microsoft Agent Framework and local models, with automated evals over 20 questions that guided chunk size and search choices."
2. Add these skills to your CV and LinkedIn profile, if you are happy to talk about each one in an interview: RAG, embeddings and vector search, LLM evaluation, context engineering, Microsoft Agent Framework, Model Context Protocol, Microsoft.Extensions.AI.
3. Write your last LinkedIn post from the post template, about the whole course. Lead with one number from your score table.
4. Finish the course:
   1. Write a short summary of the whole course in my-journey/notes: what you built and the three things you learned.
   2. Commit your work on the ch07 branch from lesson 7.1 and push it.

   ```powershell
   git add .
   git commit -m "Course done: AI engineering with .NET"
   git push
   ```

   3. On GitHub, open a pull request from **ch07** into **main** in your own repo. Check the changes, then merge it with **Create a merge commit**.
   4. Update main and tag the end of the course.

   ```powershell
   git switch main
   git pull
   git tag ch07-done
   git push origin ch07-done
   ```

## Done when

- [ ] Your CV has the DocsHelper line and the new skills.
- [ ] Your course post is written.
- [ ] The ch07-done tag is on GitHub.

## If something goes wrong

- **You are not sure about a skill:** leave it off. Add only what you can explain with an example from DocsHelper.

## Resources

- Your DocsHelper README and score table
- [Start here](../../../START-HERE.md), to look back over the whole course

---

[← Previous: 7.3 Record a 2 minute demo video](../../07-show-your-work/7.03-demo-video/README.md) | [Next: Course complete, back to Start here →](../../../START-HERE.md)
