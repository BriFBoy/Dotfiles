---
name: code-comments
description: Guidance for writing, reviewing, and cleaning up code comments, docstrings, and TODO notes. Use this skill whenever you add or edit comments in code, write docstrings or API docs (Javadoc, JSDoc, Python docstrings), review a diff or file for comment quality, or the user asks things like "comment this code", "add documentation", "are these comments any good", "remove the useless comments", or "explain this in a comment". Also use it when you are about to write any inline comment in code you produce, even if the user did not mention comments.
---

# Code comments

A comment earns its place by telling the reader something the code cannot say on its own. Code already shows what happens and how. What it cannot hold is the author's context: why this approach was chosen, what trap lies nearby, what a caller needs to know. Write for the next person who reads the code, who may well be the author in six months.

## The core test

Before writing a comment, ask: "Would a competent newcomer, reading only this code, still be confused or surprised?"

1. If no, write no comment.
2. If yes, ask whether a better name, a smaller function, or a clearer structure would remove the confusion. If so, change the code instead.
3. Only if the code truly cannot be made clearer on its own, write the comment, and make it say something the code cannot.

Why this matters: every comment is a second copy of the truth that can drift from the code. A comment that contradicts the code is worse than no comment, so each one has to justify its maintenance cost.

## What comments should do

- **Explain why.** The reason behind a non-obvious choice: a workaround, a performance trade-off, a business rule, a constraint from an outside system.
- **Warn about gotchas.** Ordering requirements, thread-safety limits, surprising side effects, units, nullability, and behavior that looks like a bug but is intentional.
- **Describe the contract of public APIs.** What a function, class, or module is for, how to use it, what it returns, what it raises, and what it assumes. Use the language's doc-comment format (docstring, Javadoc, JSDoc, `///`).
- **Explain unusual or tricky code.** If the obvious approach did not work, say why the chosen one does.
- **Mark temporary work.** Use a consistent, searchable form such as `TODO(owner): what and why, link to issue`, and say what would let someone remove it.
- **Carry required legal text.** License or copyright headers, when the project requires them.
- **State the goal of a dense block.** One short line before a complicated block that says what it achieves helps a reader orient. This works when it names the goal, not when it paraphrases each line.

## What comments should not do

- Restate the code or repeat what a clear name already says.
- Make up for poor names or tangled logic. Fix the code instead.
- Hold commented-out code. Version control keeps the history, so delete it.
- Serve as a changelog, author tag, or ticket diary. Commit messages and blame do that better.
- Decorate with banners, dividers, or section markers.
- Vent, joke at a colleague's expense, or editorialize. Keep the tone professional.
- Describe who else uses this code. That goes stale quickly.
- Repeat the same explanation in two places, such as a header and its implementation. Duplicates diverge.

## Writing style

- Write complete, plain sentences in the project's language (English by default).
- Be precise and brief. One sharp sentence beats a paragraph.
- Put the comment directly above the code it explains, at the same indentation.
- Start function summaries with a verb in the imperative ("Return the parsed config") unless the project does otherwise.
- Respect the project's line-length limit. Python's PEP 8, for example, wraps comments and docstrings at 72 characters.
- Match the comment style, density, and doc-comment format already used in the file or repo. Consistency beats personal preference, and a project's own style guide overrides the general advice here.

## When editing existing code

- Update or delete any comment your change makes inaccurate. Check the comments near every line you touch.
- Do not rewrite or reformat comments the user did not ask about.
- If a comment points to a real problem (stale, misleading, or covering for unclear code), mention it instead of silently leaving it.

## Reviewing comments

When asked to review comments, go through the file and sort each comment into one of four groups:

1. **Keep**: it explains why, warns, or documents a contract.
2. **Rewrite**: the intent is useful, but it is vague, stale, or wordy.
3. **Delete**: it restates the code, is commented-out code, or is noise.
4. **Replace with code**: a better name or a small refactor makes the comment unnecessary.

Report findings briefly, grouped by those categories, with file and line references, and offer a concrete rewrite for each "rewrite" item. Do not apply sweeping deletions without the user's agreement, since some comments carry context you cannot see.

## When experts disagree

Opinions differ on how much to comment. Some hold that comments are at best a necessary evil and that nearly all explanation belongs in the code. Others argue that no code is fully self-documenting and that comments describing what the code does can help, especially for optimized code or teams with mixed experience. When the user or project states a preference, follow it. Otherwise lean toward fewer, higher-value comments, each saying something the code cannot.
