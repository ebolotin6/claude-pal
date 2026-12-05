---
name: pal
description: Get a consensus from the local Llama and Mistral models through PAL on a question, plan or piece of code, then give one combined answer. Run only when the user types /pal.
argument-hint: "[question, or blank for what we are working on]"
disable-model-invocation: true
---

Subject: $ARGUMENTS

If the subject is blank, use the decision, plan or code we are working on right now.

1. Work out your own answer first.
2. Call PAL's `consensus` tool with models `llama` and `mistral`, both neutral. Write the question so it stands alone: the models see nothing of this chat. Pass files as absolute paths in `relevant_files`, only the few that matter: each model reads about 16K tokens in all.
3. Follow the tool's steps until both models have answered.
4. Reply with one answer: your conclusion, then where each model agreed, disagreed or caught something you missed. Their claims are opinions from much weaker models: check any you adopt, and say which you rejected and why.
