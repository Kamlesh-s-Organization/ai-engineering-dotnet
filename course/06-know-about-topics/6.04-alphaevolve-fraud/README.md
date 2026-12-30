# 6.4 AlphaEvolve and fraud detection
Time: 75 min

## Goal

Understand AlphaEvolve and fraud detection well enough to explain each in two minutes. No project today. This lesson ends chapter 6.

## At a glance

```mermaid
flowchart LR
    A[Read about AlphaEvolve] --> B[Read about fraud detection]
    B --> C[One paragraph each]
    C --> D[Add to labs/know-about.md]
```

Where to find each part:

- **Read:** [AlphaEvolve is available for everyone](https://cloud.google.com/blog/products/ai-machine-learning/alphaevolve-is-available-for-everyone), for AlphaEvolve
- **Read:** [A primer on machine learning for fraud detection](https://stripe.com/in/blog/a-primer-on-machine-learning-for-fraud-detection), for fraud detection
- **Notes:** [notes template](../../../templates/lesson-notes.md)

```mermaid
mindmap
  root((AlphaEvolve and fraud detection))
    AlphaEvolve
    fraud detection
```

## Before you start

- Lesson 6.3 is done.
- About 35 minutes for each topic.

## Steps

1. Read **[AlphaEvolve is available for everyone](https://cloud.google.com/blog/products/ai-machine-learning/alphaevolve-is-available-for-everyone)**, about 30 minutes. An AI from Google DeepMind that improves code by writing many versions, testing them and keeping the best. Note how this is like your evals in chapter 3, run in a loop.
2. Read **[A primer on machine learning for fraud detection](https://stripe.com/in/blog/a-primer-on-machine-learning-for-fraud-detection)**, about 30 minutes. Classic machine learning that scores each payment for risk in real time. Note how this differs from a language model.
3. For each topic, write one paragraph in your notes with three parts: what it is, when a C# developer would use it, and one question an interviewer might ask about it.
4. Add one line to **labs/know-about.md** for each topic, so all 8 topics end up in one file:

   ```markdown
   | Topic | In one sentence | Worth going deeper? |
   | --- | --- | --- |
   ```

5. Finish chapter 6:
   1. Write a short chapter 6 summary in my-journey/notes: what you built and one thing you learned.
   2. Write your chapter 6 LinkedIn post from [templates/my-journey/linkedin/post-template.md](../../../templates/my-journey/linkedin/post-template.md).
   3. Commit your work on a branch and push it.

   ```powershell
   git switch -c ch06
   git add .
   git commit -m "Chapter 6 done: know-about topics"
   git push -u origin ch06
   ```

   4. On GitHub, open a pull request from **ch06** into **main** in your own repo. Check the changes, then merge it with **Create a merge commit**.
   5. Update main and tag the chapter.

   ```powershell
   git switch main
   git pull
   git tag ch06-done
   git push origin ch06-done
   ```

## Done when

- [ ] Both pages are read.
- [ ] Your notes have one paragraph for each topic.
- [ ] labs/know-about.md has a line for each topic.
- [ ] The ch06-done tag is on GitHub.

## If something goes wrong

- **A page goes deeper than you need:** stop when you can explain the topic in two minutes. Note it as "worth going deeper" if a job asks for it.

## Resources

- **Read:** [AlphaEvolve is available for everyone](https://cloud.google.com/blog/products/ai-machine-learning/alphaevolve-is-available-for-everyone), for AlphaEvolve
- **Read:** [A primer on machine learning for fraud detection](https://stripe.com/in/blog/a-primer-on-machine-learning-for-fraud-detection), for fraud detection

---

[← Previous: 6.3 AI coding agents and voice agents](../../06-know-about-topics/6.03-coding-voice-agents/README.md) | [Next: 7.1 Write the DocsHelper README →](../../07-show-your-work/7.01-readme/README.md)
