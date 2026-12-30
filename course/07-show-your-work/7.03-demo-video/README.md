# 7.3 Record a 2 minute demo video
Time: 75 min

## Goal

Record a short screen video of DocsHelper answering a question with sources and asking a person for approval.

## At a glance

```mermaid
flowchart LR
    A[Write a 6 line script] --> B[Practise once]
    B --> C[Record the screen]
    C --> D[Watch it back]
```

Where to find each part:

- **Recording on Windows:** the Snipping Tool's record button, or the Xbox Game Bar with Windows key + Alt + R
- **What to show:** the review mode from lesson 5.8
- **Notes:** [notes template](../../../templates/lesson-notes.md)

The 2 minutes, in order:

```mermaid
flowchart LR
    I[0:00 What it is<br/>15 s] --> R[0:15 review mode<br/>a real question]
    R --> C[1:00 Checker verdict<br/>and approval]
    C --> E[1:30 The score table<br/>in the README]
    E --> X[1:50 What I learned<br/>10 s]
```

## Before you start

- Lesson 7.2 is done.
- Close other windows and turn off notifications, so nothing private shows on screen.

## Steps

1. Write a 6 line script in your notes, one line for each part of the diagram above.
2. Run review mode once as practice, so the models are loaded and the first answer is fast.

   ```powershell
   dotnet run --project src\DocsHelper -- review "Which model does the Ollama route use for function calling?"
   ```

3. Start recording, follow your script, and stop at 2 minutes.
4. Watch it back. Check the text is readable and nothing private is on screen.
5. Keep the video file outside the repo, because videos are large. Add its link to your README when you upload it somewhere.

## Done when

- [ ] You have a video of about 2 minutes.
- [ ] It shows an answer with sources, the checker and an approval.
- [ ] Nothing private is on screen.

## If something goes wrong

- **The model is slow on camera:** run the question once before you record, so the model is already in memory.

## Resources

- Your DocsHelper README from lessons 7.1 and 7.2

---

[← Previous: 7.2 Add your eval story](../../07-show-your-work/7.02-eval-story/README.md) | [Next: 7.4 Update your CV →](../../07-show-your-work/7.04-cv/README.md)
