# 6.1 Inference optimization and Hugging Face
Time: 75 min

## Goal

Understand inference optimization and Hugging Face well enough to explain each in two minutes. No project today.

## At a glance

```mermaid
flowchart LR
    A[Read about inference optimization] --> B[Read about Hugging Face]
    B --> C[One paragraph each]
    C --> D[Add to labs/know-about.md]
```

Where to find each part:

- **Read:** [Mastering LLM Techniques: Inference Optimization](https://developer.nvidia.com/blog/mastering-llm-techniques-inference-optimization), for inference optimization
- **Read:** [Hugging Face LLM Course, chapter 1](https://huggingface.co/learn/llm-course/chapter1/1), for Hugging Face
- **Notes:** [notes template](../../../templates/lesson-notes.md)

```mermaid
mindmap
  root((Inference optimization and Hugging Face))
    inference optimization
    Hugging Face
```

## Before you start

- Chapter 5 is done.
- About 35 minutes for each topic.

## Steps

1. Read **[Mastering LLM Techniques: Inference Optimization](https://developer.nvidia.com/blog/mastering-llm-techniques-inference-optimization)**, about 30 minutes. It is from 2023, and still a good overview of caching, batching, smaller number formats and smaller models. Connect it to why phi4-mini runs on your laptop.
2. Read **[Hugging Face LLM Course, chapter 1](https://huggingface.co/learn/llm-course/chapter1/1)**, about 30 minutes. Chapter 1 is enough. Look up phi4-mini or llama3.2 on Hugging Face and see their model cards.
3. For each topic, write one paragraph in your notes with three parts: what it is, when a C# developer would use it, and one question an interviewer might ask about it.
4. Add one line to **labs/know-about.md** for each topic, so all 8 topics end up in one file:

   ```markdown
   | Topic | In one sentence | Worth going deeper? |
   | --- | --- | --- |
   ```

## Done when

- [ ] Both pages are read.
- [ ] Your notes have one paragraph for each topic.
- [ ] labs/know-about.md has a line for each topic.

## If something goes wrong

- **A page goes deeper than you need:** stop when you can explain the topic in two minutes. Note it as "worth going deeper" if a job asks for it.

## Resources

- **Read:** [Mastering LLM Techniques: Inference Optimization](https://developer.nvidia.com/blog/mastering-llm-techniques-inference-optimization), for inference optimization
- **Read:** [Hugging Face LLM Course, chapter 1](https://huggingface.co/learn/llm-course/chapter1/1), for Hugging Face

---

[← Previous: 5.12 Compare LangGraph and Agent Framework](../../05-agent-orchestration/5.12-compare-frameworks/README.md) | [Next: 6.2 AI SDK and AutoGen →](../../06-know-about-topics/6.02-ai-sdk-autogen/README.md)
