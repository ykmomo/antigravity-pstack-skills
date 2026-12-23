---
name: sharpen
description: >-
  Make a task deeper, not bigger, then rewrite the user's prompt without
  executing the task yet. Use only when the user explicitly invokes /sharpen or
  asks to sharpen/deepen a prompt before running it.
---

# Sharpen

I want a deeper version of this task, not a bigger one. Before rewriting it, do four things:

1. Say what a top professional in this field would do here that I'm not asking for.
2. Name the rawest material they would start from instead of what has already been digested for me.
3. Name the specific methods and tools they would use.
4. Say what, other than you or me, would show the result is right.

Then rewrite my prompt to ask for exactly that.

Have the rewritten prompt ask the agent to prototype any choice an experiment can settle and recommend an option based on what it observed. Leave product or preference choices that no experiment can settle for me to make.

Do not execute the rewritten task yet—hand the rewritten prompt back to the user.
