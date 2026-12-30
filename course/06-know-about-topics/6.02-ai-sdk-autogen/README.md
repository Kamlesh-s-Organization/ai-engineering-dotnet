# 6.2 AI SDK and AutoGen
Time: 75 min

## Goal

Understand the AI SDK and AutoGen well enough to explain each in two minutes. No project today.

## At a glance

```mermaid
flowchart LR
    A[Read about the AI SDK] --> B[Read about AutoGen]
    B --> C[One paragraph each]
    C --> D[Add to labs/know-about.md]
```

Where to find each part:

- **Read:** [AI SDK 7 introduction](https://ai-sdk.dev/v7/docs/introduction), for the AI SDK
- **Read:** [Moving from AutoGen to Agent Framework](https://learn.microsoft.com/en-us/agent-framework/migration-guide/from-autogen), for AutoGen
- **Notes:** [notes template](../../../templates/lesson-notes.md)

```mermaid
mindmap
  root((AI SDK and AutoGen))
    the AI SDK
    AutoGen
```

## Before you start

- Lesson 6.1 is done.
- About 35 minutes for each topic.

## Steps

1. Read **[AI SDK 7 introduction](https://ai-sdk.dev/v7/docs/introduction)**, about 30 minutes. It is a TypeScript toolkit from Vercel for chat, streaming and agents in web apps. Compare it with Microsoft.Extensions.AI.
2. Read **[Moving from AutoGen to Agent Framework](https://learn.microsoft.com/en-us/agent-framework/migration-guide/from-autogen)**, about 30 minutes. AutoGen runs several agents that talk to each other. Microsoft now sends new users to Agent Framework, which you used in chapter 5.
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

- **Read:** [AI SDK 7 introduction](https://ai-sdk.dev/v7/docs/introduction), for the AI SDK
- **Read:** [Moving from AutoGen to Agent Framework](https://learn.microsoft.com/en-us/agent-framework/migration-guide/from-autogen), for AutoGen

---

[← Previous: 6.1 Inference optimization and Hugging Face](../../06-know-about-topics/6.01-inference-huggingface/README.md) | [Next: 6.3 AI coding agents and voice agents →](../../06-know-about-topics/6.03-coding-voice-agents/README.md)
