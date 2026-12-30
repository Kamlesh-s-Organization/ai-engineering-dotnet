# 1.3 Chat, streaming and structured output
Time: 45 min

## Goal

Get answers from a model in three ways: all at once, word by word as they arrive, and as JSON your C# code can read.

## At a glance

```mermaid
flowchart LR
    A[Read Microsoft lesson 2, part 1] --> B[Read part 2]
    B --> C[Run the streaming sample]
    C --> D[Run the structured output sample]
    D --> E[Write your notes]
```

Where to find each part:

- **Read part 1:** [Text Completions and Chat Conversations](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/01-text-completions-chat.md)
- **Read part 2:** [Streaming and Structured Output](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/02-streaming-structured-output.md)
- **Run:** [streaming and structured output samples](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques), with the commands in [Steps](#steps)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The three ways an answer can come back:

```mermaid
flowchart TD
    Q[Your prompt] --> M[phi4-mini]
    M --> A1[Whole answer at once<br/>simple, but you wait]
    M --> A2[Streaming<br/>words appear as they arrive]
    M --> A3[Structured output<br/>JSON that maps to a C# class]
```

## Before you start

- Lesson 1.2 is done.
- Open a terminal in the Generative-AI-for-beginners-dotnet folder.

## Steps

1. Read lesson 2, part 1: **[Text Completions and Chat Conversations](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/01-text-completions-chat.md)**.
2. Read part 2: **[Streaming and Structured Output](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/02-streaming-structured-output.md)**.
3. Run the [streaming sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques). Watch the text print as it arrives.

   ```powershell
   dotnet run --project .\samples\CoreSamples\Ollama-01Techniques -- stream
   ```

4. Run the [structured output sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques). It should print JSON with Sentiment set to Positive and Rating set to 5.

   ```powershell
   dotnet run --project .\samples\CoreSamples\Ollama-01Techniques -- structured
   ```

5. In your notes, write one place in your own work where streaming would help, and one where structured output would help.

## Done when

- [ ] Both parts of lesson 2 are read.
- [ ] The streaming sample printed text as it arrived.
- [ ] The structured sample printed JSON with Sentiment and Rating.
- [ ] Your notes have one use for each.

## If something goes wrong

- The JSON has different values: that is fine. Small models can vary. Check the shape, Sentiment and Rating, not the exact values.
- The first run is slow: the project builds first, then the model loads.

## Resources

- Part 1: [Text Completions and Chat Conversations](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/01-text-completions-chat.md)
- [Part 1 video](https://aka.ms/genainnet/videos/lesson3-chat)
- Part 2: [Streaming and Structured Output](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/02-GenerativeAITechniques/02-streaming-structured-output.md)
- [Sample code: Ollama-01Techniques](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/Ollama-01Techniques)
- [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet), lesson 2

---

[← Previous: 1.2 What generative AI is](../../01-setup-and-basics/1.02-what-is-genai/README.md) | [Next: 1.4 Function calling and middleware →](../../01-setup-and-basics/1.04-function-calling-middleware/README.md)
