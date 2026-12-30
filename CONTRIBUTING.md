# Contributing

Thank you for helping other .NET developers learn AI engineering. Small fixes are as welcome as big ones.

By taking part, you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to help

- **Report a problem:** [open an issue](https://github.com/Kamlesh-s-Organization/ai-engineering-dotnet/issues/new/choose) if a step fails or a link is broken.
- **Ask a question:** use [Discussions](https://github.com/Kamlesh-s-Organization/ai-engineering-dotnet/discussions).
- **Fix something small:** for a typo, a broken link or a clearer sentence, open a pull request directly.
- **Suggest something bigger:** open an issue before you write a new lesson, change the order or add a tool, so we can agree on it first.

Report security problems privately, as described in [SECURITY.md](SECURITY.md).

## Make a change

1. Fork this repo and clone your fork.
2. Create a branch from `main`. If your fork also holds your own course work, branch from this repo's `main` so that work stays out of the pull request:

   ```powershell
   git remote add upstream https://github.com/Kamlesh-s-Organization/ai-engineering-dotnet.git
   git fetch upstream
   git switch -c fix-lesson-2.6 --no-track upstream/main
   ```

3. Make your change and check it. If you changed commands or code, run them.
4. Commit with a short message that names the lesson, such as `Lesson 2.6: fix the package name`.
5. Push the branch to your fork and open a pull request against `main`. Fill in the template.

## Lesson style

- Start a new lesson from [templates/lesson-template.md](templates/lesson-template.md).
- Write short sentences in plain English. Many readers don't have English as their first language.
- Explain a new term the first time you use it.
- Keep every lesson free to follow, with local models through Ollama.
- Make each "Done when" item something the reader can check.
- If you add, move or rename a lesson, update the lists in [README.md](README.md) and [START-HERE.md](START-HERE.md), and the Previous and Next links.

## What to leave out

- Your `my-journey` folder, your own DocsHelper code and your lab output. They belong in your fork.
- Secrets, and work or client files.
- Text or code copied from someone else, unless its license allows it. Credit the source, and add any notice its license needs to [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

AI tools are fine to use. You are responsible for checking what they wrote.

## Review

A [code owner](.github/CODEOWNERS) reviews each pull request, and the link check has to pass. The maintainer does this in their spare time, so a reply can take a while.

Your contribution is shared under this repo's [MIT License](LICENSE).
