# 5.4 Add an MCP server as a tool
Time: 75 min

## Goal

Build a small MCP server of your own, and give its tool to the DocsHelper agent, so the agent has two tools from two places.

## At a glance

```mermaid
flowchart LR
    A[Read the MCP lesson] --> B[Run MCP-04-LocalTools]
    B --> C[Build DocsTools.McpServer]
    C --> D[Connect it to the agent]
    D --> E[Ask a list question]
```

Where to find each part:

- **Read:** [Model Context Protocol](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/04-model-context-protocol.md), Microsoft lesson 4 part 4
- **Run and copy:** [MCP-04-LocalTools sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MCP-04-LocalTools) and its [Program.cs](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/samples/CoreSamples/MCP-04-LocalTools/Program.cs)
- **Packages:** [ModelContextProtocol](https://www.nuget.org/packages/ModelContextProtocol), [Microsoft.Extensions.Hosting](https://www.nuget.org/packages/Microsoft.Extensions.Hosting)
- **Notes:** [notes template](../../../templates/lesson-notes.md)

How the agent reaches the MCP tool:

```mermaid
flowchart LR
    AG[DocsHelper agent] -->|search_docs| SD[SearchDocs method<br/>inside DocsHelper]
    AG -->|list_documents| C[MCP client]
    C <-->|stdio, JSON messages| S[DocsTools.McpServer<br/>child process]
    S --> F[data/docs]
```

## Before you start

- Lesson 5.3 is done.
- Open a terminal in your ai-engineering-dotnet folder.

## Steps

1. Read **[Model Context Protocol](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/04-model-context-protocol.md)**. Read the Ollama route note at the top.
2. In your Generative-AI-for-beginners-dotnet folder, run the local MCP sample.

   ```powershell
   dotnet run --project .\samples\CoreSamples\MCP-04-LocalTools
   ```

   You should see the tool name, `Local MCP GetLibraryHours invoked.`, an answer with **9 AM** and a positive `MCP tool calls` count.

3. Back in your ai-engineering-dotnet folder, create the server project.

   ```powershell
   dotnet new console -o src\DocsTools.McpServer
   dotnet add src\DocsTools.McpServer package ModelContextProtocol
   dotnet add src\DocsTools.McpServer package Microsoft.Extensions.Hosting
   ```

4. Replace everything in **src/DocsTools.McpServer/Program.cs** with this code. It follows the server part of MCP-04-LocalTools.

   ```csharp
   using Microsoft.Extensions.DependencyInjection;
   using Microsoft.Extensions.Hosting;
   using Microsoft.Extensions.Logging;
   using ModelContextProtocol.Server;
   using System.ComponentModel;
   
   // stdout carries the MCP messages, so logs go to stderr.
   var builder = Host.CreateApplicationBuilder(new HostApplicationBuilderSettings { Args = [], DisableDefaults = true });
   builder.Logging.AddConsole(options => options.LogToStandardErrorThreshold = LogLevel.Trace);
   builder.Logging.SetMinimumLevel(LogLevel.Warning);
   builder.Services.AddMcpServer().WithStdioServerTransport().WithTools<DocsTools>();
   await builder.Build().RunAsync();
   
   [McpServerToolType]
   public sealed class DocsTools
   {
       [McpServerTool, Description("List the documents DocsHelper can search, with their size in characters.")]
       public static string ListDocuments()
       {
           Console.Error.WriteLine("list_documents called");
           var files = Directory.EnumerateFiles(Path.Combine("data", "docs"), "*.md");
           return string.Join("\n", files.Select(f => $"{Path.GetFileName(f)} ({new FileInfo(f).Length} characters)"));
       }
   }
   ```

5. Build it, and check the name of the folder it builds into.

   ```powershell
   dotnet build src\DocsTools.McpServer
   Get-ChildItem src\DocsTools.McpServer\bin\Debug
   ```

   You should see one folder such as **net11.0**. If yours has another name, use it in the next step.

6. Add the MCP package to DocsHelper, and add `using ModelContextProtocol.Client;` at the top of **src/DocsHelper/Program.cs**.

   ```powershell
   dotnet add src\DocsHelper package ModelContextProtocol
   ```

7. In the `agent` block of **src/DocsHelper/Program.cs**, add this code before the line that creates the agent.

   ```csharp
   var transport = new StdioClientTransport(new StdioClientTransportOptions
   {
       Name = "DocsTools",
       Command = "dotnet",
       Arguments = [Path.GetFullPath(Path.Combine("src", "DocsTools.McpServer", "bin", "Debug", "net11.0", "DocsTools.McpServer.dll"))],
       StandardErrorLines = line => Console.Error.WriteLine(line)
   });
   await using var mcp = await McpClient.CreateAsync(transport);
   var mcpTools = await mcp.ListToolsAsync();
   Console.Error.WriteLine($"MCP tools: {string.Join(", ", mcpTools.Select(t => t.Name))}");
   ```

8. In the same block, change the tools line so the agent gets both tools:

   ```csharp
   tools: [AIFunctionFactory.Create(answerer.SearchDocs, "search_docs"), .. mcpTools]);
   ```

   Add one sentence to the instructions: "Use list_documents when the user asks which documents you have."

9. Ask a question that needs the new tool.

   ```powershell
   dotnet run --project src\DocsHelper -- agent "Which documents do you have about agents?"
   ```

   You should see `MCP tools: list_documents`, then `list_documents called`, then an answer naming files.

10. Commit.

    ```powershell
    git add src
    git commit -m "DocsTools MCP server and a second agent tool"
    ```

## Done when

- [ ] The MCP-04-LocalTools sample worked.
- [ ] DocsHelper prints `MCP tools: list_documents`.
- [ ] A list question makes the agent call list_documents.

## If something goes wrong

- **The DLL is not found:** build the server first (step 5), and check the folder name in the path.
- **The tool name is ListDocuments, not list_documents:** that is fine. Use the name your run prints in the instructions.
- **The server writes to the console and breaks:** only write to stderr in the server, as the code does. stdout is for MCP messages.

## Resources

- [Model Context Protocol](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/blob/main/04-AgentsWithMAF/04-model-context-protocol.md)
- [MCP-04-LocalTools sample](https://github.com/microsoft/Generative-AI-for-beginners-dotnet/tree/main/samples/CoreSamples/MCP-04-LocalTools)
- [ModelContextProtocol on NuGet](https://www.nuget.org/packages/ModelContextProtocol)

---

[← Previous: 5.3 Turn DocsHelper into an agent](../../05-agent-orchestration/5.03-docshelper-agent/README.md) | [Next: 5.5 Human-in-the-loop in workflows →](../../05-agent-orchestration/5.05-human-in-the-loop/README.md)
