# 1.2 What generative AI is
Time: 45 min

## Goal

Understand what a large language model does, and see a model remember a conversation from C#.

## At a glance

```mermaid
flowchart LR
    A[Read Microsoft lesson 1] --> B[Watch its intro video]
    B --> C[Answer 3 self-check questions]
    C --> D[Run the chat history sample]
    D --> E[Write your notes]
```

Where to find each part:

- **Read:** [Microsoft lesson 1, Introduction to Generative AI](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/readme.md)
- **Watch:** [intro video](https://aka.ms/genainnet/videos/lesson1-genaireview), about 10 minutes
- **Answer:** [3 self-check questions](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/readme.md#quick-self-check), at the end of Microsoft lesson 1
- **Run:** [chat history sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/BasicChat-10ConversationHistory), with the command in [Steps](#steps)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

Why the model remembers: your app sends the whole conversation every time, not only the newest message.

```mermaid
sequenceDiagram
    participant You
    participant App as Your C#35; app
    participant M as phi4-mini
    You->>App: My project is called Atlas
    App->>M: [message 1]
    M-->>App: Nice, tell me more
    You->>App: What is my project called?
    App->>M: [message 1, reply 1, message 2]
    M-->>App: It is called Atlas
```

## The intro video in short

A summary in our own words of Microsoft's [intro video](https://aka.ms/genainnet/videos/lesson1-genaireview). It introduces the Microsoft course through a few demos:

- **Search by meaning:** in a demo online shop, a keyword search only finds products with that word in the name. Semantic search takes "something for rainy days" and suggests a rain jacket.
- **How that search works:** each product is stored with a vector, a list of numbers that represents its meaning. The demo keeps the vectors either in memory or in Azure AI Search. You learn this in [lesson 2.1](../../02-rag/2.01-rag-and-embeddings/README.md).
- **Chat over your documents:** the same idea lets a chat app answer from a set of documents. This is RAG, and you build it in chapter 2.
- **Questions about images:** a model reads a traffic camera photo and returns the camera name, the date and a traffic score from 0 to 100 as JSON. You try JSON output in [lesson 1.3](../1.03-chat-streaming-structured/README.md).
- **Local models:** the traffic app also runs on local models with Ollama, the same tool you set up in lesson 1.1.

You don't need to run these demos for this course.

## Before you start

- Lesson 1.1 is done: Ollama runs and phi4-mini is downloaded.
- Open a terminal in the Generative-AI-for-beginners-dotnet folder.

## Steps

1. Read lesson 1 of the course, **[Introduction to Generative AI](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/readme.md)**, in the folder 01-IntroductionToGenerativeAI, and watch its [intro video](https://aka.ms/genainnet/videos/lesson1-genaireview). Skip the Azure setup part, since you set up Ollama in lesson 1.1.
2. Answer the three [self-check questions](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/readme.md#quick-self-check) at the end of the lesson in your notes.
3. Run the [conversation history sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/BasicChat-10ConversationHistory). Tell it a project name, then ask for the name back. An empty line exits.

   ```powershell
   dotnet run .\samples\CoreSamples\BasicChat-10ConversationHistory\app.cs -- --ollama
   ```

4. Write in your notes, in one sentence each: what a token is, what a prompt is, and why the sample remembered your project name.

## Done when

- [ ] Lesson 1 is read and the video watched.
- [ ] Your 3 self-check answers are in your notes.
- [ ] The sample gave your project name back to you.
- [ ] Your notes explain why it remembered.

## If something goes wrong

- The sample says it can't connect: Ollama is not running. Open the Ollama app or run ollama serve.
- The model forgets the name: check you are running BasicChat-10ConversationHistory, not another sample.

## Resources

- [Intro video](https://aka.ms/genainnet/videos/lesson1-genaireview), about 10 minutes
- [Lesson 1: Introduction to Generative AI](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/readme.md)
- [Self-check questions](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/01-IntroductionToGenerativeAI/readme.md#quick-self-check)
- [Conversation history sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/BasicChat-10ConversationHistory)
- [Generative AI for Beginners .NET](https://github.com/microsoft/Generative-AI-for-beginners-dotnet), lesson 1

---

[← Previous: 1.1 Set up your local AI lab](../../01-setup-and-basics/1.01-local-ai-lab/README.md) | [Next: 1.3 Chat, streaming and structured output →](../../01-setup-and-basics/1.03-chat-streaming-structured/README.md)
