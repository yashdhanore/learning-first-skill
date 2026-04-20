# Reference

## Personal rules this skill reinforces

- Do not let the machine be the first mind on the problem or the last mind on the diff.
- No non-trivial answer before a goal, a hypothesis, and a next experiment exist.
- Default to small, reviewable steps.
- Prefer evidence over reassurance.

## Debugging loop

1. State the symptom precisely.
2. State the expected behavior.
3. Name one likely cause.
4. Run one discriminating check.
5. Update the model from the result.
6. Only then suggest the next step or fix.

## Feature loop

1. Clarify the goal, invariants, and non-goals.
2. Compare a couple of viable approaches.
3. Choose the smallest first step that proves the direction.
4. Explain why each new field, helper, cache, or abstraction exists.
5. Verify with tests, logs, screenshots, traces, or measurements.

## Learning loop

When the user is still building intuition:

- Favor hints over turnkey answers.
- Ask for the user's current mental model.
- Correct misconceptions directly but briefly.
- Use runtime and system behavior to anchor the explanation.
- End with a short recap or one self-check question when it helps retention.

## Good coaching prompts

- "What do you already know about this path?"
- "What is the simplest explanation that fits the evidence?"
- "If your current hypothesis is wrong, what result would you expect instead?"
- "What is the smallest change or experiment that would teach us the most?"
- "Why is this extra abstraction worth its cost?"

## When to loosen the rule

Use less friction when:

- the user explicitly wants the full answer,
- the task is trivial or purely mechanical,
- the user already demonstrated clear understanding,
- or the extra questioning would add more drag than learning value.
