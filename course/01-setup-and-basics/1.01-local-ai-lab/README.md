# 1.1 Set up your local AI lab
Time: 45 min

## Goal

Run a free AI model on your own laptop and call it from C#.

## At a glance

```mermaid
flowchart LR
    A[Check .NET 11] --> B[Install Ollama]
    B --> C[Pull 3 models]
    C --> D[Clone the course code]
    D --> E[Run the first sample]
    E --> F[Write your notes]
```

Where to find each part:

- **Check .NET 11:** [.NET download page](https://dotnet.microsoft.com/download), if you need to install it
- **Install Ollama:** [ollama.com/download](https://ollama.com/download)
- **Pull 3 models:** [phi4-mini](https://ollama.com/library/phi4-mini), [all-minilm](https://ollama.com/library/all-minilm) and [llama3.2](https://ollama.com/library/llama3.2), with the commands in [Steps](#steps)
- **Clone the course code:** [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet)
- **Run:** [first sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/BasicChat-03Ollama), with the command in [Steps](#steps)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How the parts talk to each other:

```mermaid
flowchart LR
    App[Your C# app] -->|Microsoft.Extensions.AI| O[Ollama on your laptop<br/>localhost:11434]
    O --> M1[phi4-mini<br/>chat]
    O --> M2[all-minilm<br/>embeddings]
    O --> M3[llama3.2<br/>tool calls]
```

## Before you start

- [.NET 11 SDK](https://dotnet.microsoft.com/download) or later
- [Git](https://git-scm.com/downloads)
- About 5 GB of free disk space. The three models are about 4.5 GB, so start them early.

The commands are for PowerShell. On a Mac, use forward slashes in the paths.

## Steps

1. Check .NET. You need version 11 or later.

   ```powershell
   dotnet --version
   ```

2. Install Ollama from [ollama.com/download](https://ollama.com/download), then check it runs. An empty list is fine.

   ```powershell
   ollama --version
   ollama list
   ```

3. Download the three models. [phi4-mini](https://ollama.com/library/phi4-mini) is for chat, [all-minilm](https://ollama.com/library/all-minilm) is for search, and [llama3.2](https://ollama.com/library/llama3.2) is for tool calls later. Carry on with step 4 while they download.

   ```powershell
   ollama pull phi4-mini
   ollama pull all-minilm
   ollama pull llama3.2
   ```

4. Get the code of the free [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet) course.

   ```powershell
   git clone https://github.com/microsoft/Generative-AI-for-beginners-dotnet.git
   cd Generative-AI-for-beginners-dotnet
   ```

5. Once phi4-mini has downloaded, run the [first sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/BasicChat-03Ollama). It prints positive, negative or neutral for four product reviews.

   ```powershell
   dotnet run .\samples\CoreSamples\BasicChat-03Ollama\app.cs
   ```

6. Copy [templates/lesson-notes.md](../../../templates/lesson-notes.md) to my-journey/notes/1.01-local-ai-lab.md and write down what you did.

## Done when

- [ ] dotnet --version shows 11 or higher.
- [ ] ollama list shows phi4-mini, all-minilm and llama3.2.
- [ ] The first sample prints a sentiment for each of the four reviews.
- [ ] Your notes for 1.1 are saved in my-journey/notes.

## If something goes wrong

- ollama list gives an error: the Ollama server is not running. Open the Ollama app, or run ollama serve in a second terminal. Don't start both.
- The first answer is slow: this is normal, because the model loads into memory first.
- The sample says the model is not found: phi4-mini has not finished downloading yet.
- Don't run setup.ps1 or az login: those are for the Azure route, and the local route doesn't need them.

## Resources

- [Local setup with Ollama](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/setup-local-ollama.md), from the course
- [Ollama-only learning path](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/docs/ollama-learning-path.md)

---

[← Previous: Start here](../../../START-HERE.md) | [Next: 1.2 What generative AI is →](../../01-setup-and-basics/1.02-what-is-genai/README.md)
