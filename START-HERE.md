# Start here

This is the one page to read first. It shows the whole course on one screen, then sends you to lesson 1.1.

## 1. What you will build

By the end you have DocsHelper, a C# app that answers questions from a folder of documents, shows where each answer came from, checks itself, and asks a person before saving.

```mermaid
flowchart LR
    Q[Your question] --> A[DocsHelper agent]
    A -->|search tool| V[(Vector store of your documents)]
    V --> A
    A --> C[Checker agent]
    C --> H{Person approves?}
    H -->|yes| S[Saved answer with sources]
    H -->|no| A
    E[Eval tests] -.score every change.-> A
```

## 2. The plan at a glance

```mermaid
mindmap
  root((AI engineering with .NET))
    1 Setup and AI basics
      Local AI lab with Ollama
      Chat and streaming
      Function calling
    2 RAG
      Embeddings
      Vector search
      DocsHelper answers with sources
    3 Evals
      Why evals matter
      Test questions
      Groundedness and Relevance scores
    4 Context engineering
      Less but better context
      Chat history limits
      Search as a tool
    5 Agent orchestration
      Microsoft Agent Framework
      MCP tools
      Human approval
      LangGraph compared
    6 Know-about topics
      Inference, Hugging Face
      AI SDK, AutoGen
      Coding and voice agents
      AlphaEvolve, fraud detection
    7 Show your work
      README and diagram
      Demo video
      CV line
```

## 3. The path, in order

Each box is a chapter. Do them left to right, and the lessons inside each one in number order.

```mermaid
flowchart LR
    C1[1 Setup and basics<br/>4 lessons, 45 min] --> C2[2 RAG<br/>7 lessons, 45 min]
    C2 --> C3[3 Evals<br/>8 lessons]
    C3 --> C4[4 Context engineering<br/>8 lessons, 75 min]
    C4 --> C5[5 Agent orchestration<br/>12 lessons, 75 min]
    C5 --> C6[6 Know-about topics<br/>4 lessons, 75 min]
    C6 --> C7[7 Show your work<br/>4 lessons, 75 min]
```

## 4. How every lesson works

```mermaid
flowchart TD
    R[Open the lesson README] --> D[Look at its diagram]
    D --> S[Do the steps]
    S --> K{Done when checks pass?}
    K -->|no| F[See If something goes wrong] --> S
    K -->|yes| N[Write your notes in my-journey/notes]
    N --> L{Last lesson of the chapter?}
    L -->|no| X[Next lesson]
    L -->|yes| P[Commit, tag chNN-done, write your LinkedIn post] --> X
```

## 5. Set up your journey folder (5 minutes)

1. Fork this repo on GitHub.
2. Copy templates/my-journey to a new folder called my-journey.
3. Open my-journey/schedule.md and write a date next to each lesson. Four evenings a week works well.

## 6. Your first step

Go to [lesson 1.1: Set up your local AI lab](course/01-setup-and-basics/1.01-local-ai-lab/README.md).

The full list of lessons is in the [README](README.md).

## 7. All lessons, in order

Every lesson name is a link. Each lesson page ends with a Previous and a Next link.


**[Chapter 1: Setup and AI basics](course/01-setup-and-basics/README.md)**

- [1.1 Set up your local AI lab](course/01-setup-and-basics/1.01-local-ai-lab/README.md)
- [1.2 What generative AI is](course/01-setup-and-basics/1.02-what-is-genai/README.md)
- [1.3 Chat, streaming and structured output](course/01-setup-and-basics/1.03-chat-streaming-structured/README.md)
- [1.4 Function calling and middleware](course/01-setup-and-basics/1.04-function-calling-middleware/README.md)

**[Chapter 2: RAG](course/02-rag/README.md)**

- [2.1 What RAG and embeddings are](course/02-rag/2.01-rag-and-embeddings/README.md)
- [2.2 Run the lesson 3 RAG sample on Ollama](course/02-rag/2.02-lesson3-rag-sample/README.md)
- [2.3 Build the .NET vector search quickstart](course/02-rag/2.03-vector-search-quickstart/README.md)
- [2.4 Pick your documents and plan DocsHelper](course/02-rag/2.04-plan-docshelper/README.md)
- [2.5 Read RAG in Agent Framework](course/02-rag/2.05-rag-agent-framework/README.md)
- [2.6 DocsHelper part 1: load, chunk and store](course/02-rag/2.06-docshelper-load-chunk-store/README.md)
- [2.7 DocsHelper part 2: answer with sources](course/02-rag/2.07-docshelper-answer-with-sources/README.md)

**[Chapter 3: Evals](course/03-evals/README.md)**

- [3.1 Why evals matter](course/03-evals/3.01-why-evals/README.md)
- [3.2 Microsoft.Extensions.AI.Evaluation](course/03-evals/3.02-meai-evaluation/README.md)
- [3.3 Evaluation quickstart](course/03-evals/3.03-eval-quickstart/README.md)
- [3.4 Evaluation reporting](course/03-evals/3.04-eval-reporting/README.md)
- [3.5 Write test questions, part 1](course/03-evals/3.05-test-questions-1/README.md)
- [3.6 Write test questions, part 2](course/03-evals/3.06-test-questions-2/README.md)
- [3.7 Add DocsHelper.Evals](course/03-evals/3.07-docshelper-evals/README.md)
- [3.8 Compare two chunk sizes](course/03-evals/3.08-chunk-size-compare/README.md)

**[Chapter 4: Context engineering](course/04-context-engineering/README.md)**

- [4.1 Context engineering, first read](course/04-context-engineering/4.01-context-eng-read-1/README.md)
- [4.2 Context engineering, second read](course/04-context-engineering/4.02-context-eng-read-2/README.md)
- [4.3 Measure your starting point](course/04-context-engineering/4.03-baseline/README.md)
- [4.4 Try TextSearchProvider options](course/04-context-engineering/4.04-textsearchprovider-options/README.md)
- [4.5 Plan the three changes](course/04-context-engineering/4.05-plan-changes/README.md)
- [4.6 Design the search tool](course/04-context-engineering/4.06-search-tool-design/README.md)
- [4.7 Chat history with a limit and a summary](course/04-context-engineering/4.07-history-limit-summary/README.md)
- [4.8 Make search a tool the model calls](course/04-context-engineering/4.08-search-as-tool/README.md)

**[Chapter 5: Agent orchestration](course/05-agent-orchestration/README.md)**

- [5.1 Microsoft Agent Framework overview](course/05-agent-orchestration/5.01-agent-framework-overview/README.md)
- [5.2 Plan the DocsHelper agent](course/05-agent-orchestration/5.02-plan-agent/README.md)
- [5.3 Turn DocsHelper into an agent](course/05-agent-orchestration/5.03-docshelper-agent/README.md)
- [5.4 Add an MCP server as a tool](course/05-agent-orchestration/5.04-mcp-tool/README.md)
- [5.5 Human-in-the-loop in workflows](course/05-agent-orchestration/5.05-human-in-the-loop/README.md)
- [5.6 Design the two-step workflow](course/05-agent-orchestration/5.06-design-workflow/README.md)
- [5.7 Build the drafter and the checker](course/05-agent-orchestration/5.07-drafter-checker/README.md)
- [5.8 Add the approval step](course/05-agent-orchestration/5.08-approval-step/README.md)
- [5.9 LangGraph, module 1](course/05-agent-orchestration/5.09-langgraph-1/README.md)
- [5.10 LangGraph, module 2](course/05-agent-orchestration/5.10-langgraph-2/README.md)
- [5.11 LangGraph, module 3](course/05-agent-orchestration/5.11-langgraph-3/README.md)
- [5.12 Compare LangGraph and Agent Framework](course/05-agent-orchestration/5.12-compare-frameworks/README.md)

**[Chapter 6: Know-about topics](course/06-know-about-topics/README.md)**

- [6.1 Inference optimization and Hugging Face](course/06-know-about-topics/6.01-inference-huggingface/README.md)
- [6.2 AI SDK and AutoGen](course/06-know-about-topics/6.02-ai-sdk-autogen/README.md)
- [6.3 AI coding agents and voice agents](course/06-know-about-topics/6.03-coding-voice-agents/README.md)
- [6.4 AlphaEvolve and fraud detection](course/06-know-about-topics/6.04-alphaevolve-fraud/README.md)

**[Chapter 7: Finish and show your work](course/07-show-your-work/README.md)**

- [7.1 Write the DocsHelper README](course/07-show-your-work/7.01-readme/README.md)
- [7.2 Add your eval story](course/07-show-your-work/7.02-eval-story/README.md)
- [7.3 Record a 2 minute demo video](course/07-show-your-work/7.03-demo-video/README.md)
- [7.4 Update your CV](course/07-show-your-work/7.04-cv/README.md)
