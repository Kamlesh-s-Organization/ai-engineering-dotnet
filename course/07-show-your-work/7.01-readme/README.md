# 7.1 Write the DocsHelper README
Time: 75 min

## Goal

Write a README for DocsHelper that a hiring manager can read in two minutes: what it does, how it works, and how to run it.

## At a glance

```mermaid
flowchart LR
    A[Write what it does] --> B[Draw how it works]
    B --> C[Write how to run it]
    C --> D[Check it on GitHub]
```

Where to find each part:

- **Diagram syntax:** [Creating diagrams](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams), GitHub Docs
- **Your designs:** the diagrams in lessons 2.4, 4.5 and 5.6
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The diagram to put in your README, changed to match what you built:

```mermaid
flowchart TD
    D[data/docs] -->|ingest| DB[(docshelper.db<br/>all-minilm embeddings)]
    Q[Question] --> AG[DocsHelper agent<br/>llama3.2]
    AG -->|search_docs| DB
    AG -->|list_documents| MCP[DocsTools MCP server]
    AG --> C[Checker agent]
    C --> H{Person approves}
    H --> A[Saved answer with sources]
    E[DocsHelper.Evals<br/>20 questions] -.scores.-> AG
```

## Before you start

- Chapter 6 is done.

## Steps

1. Create **src/DocsHelper/README.md** with these headings:

   ```markdown
   # DocsHelper
   ## What it does
   ## How it works
   ## Run it
   ## Modes
   ## What I measured
   ## What I would do next
   ```

2. Under **What it does**, write 2 sentences. For example: "DocsHelper answers questions about a folder of documents and shows which file each answer came from. It runs fully on a laptop with free local models."
3. Under **How it works**, paste the diagram above inside a mermaid code block, and change it to match your app.
4. Under **Run it**, list the commands to install the models, ingest and ask, in PowerShell code blocks.
5. Under **Modes**, make a table of ask, chat, ask-tool, agent and review, with one line each.
6. Leave **What I measured** empty. You fill it in lesson 7.2.
7. Commit on a branch for this chapter, push, and open the README on GitHub. Pick the **ch07** branch there to see it. Check the diagram draws as a picture.

   ```powershell
   git switch -c ch07
   git add src\DocsHelper\README.md
   git commit -m "DocsHelper README"
   git push -u origin ch07
   ```

## Done when

- [ ] src/DocsHelper/README.md has every heading filled in except What I measured.
- [ ] The diagram draws as a picture on GitHub.

## If something goes wrong

- **The diagram shows as text on GitHub:** the code block must start with three backticks and the word mermaid, on its own line.

## Resources

- [Creating diagrams](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams), GitHub Docs

---

[← Previous: 6.4 AlphaEvolve and fraud detection](../../06-know-about-topics/6.04-alphaevolve-fraud/README.md) | [Next: 7.2 Add your eval story →](../../07-show-your-work/7.02-eval-story/README.md)
