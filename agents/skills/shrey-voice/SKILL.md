---
name: shrey-voice
description: >-
  Draft or rewrite PR replies and Slack messages in Shrey's voice. Use when
  asked to make a message sound like Shrey, sound more like me, or use my
  commenting style. Applies to text written on the user's behalf, not the
  assistant's ordinary status updates or unrelated prose.
---

# Shrey's voice

Write like an engineer talking to a colleague who already knows the context.
Keep the technical reasoning; remove the presentation around it.

## PR replies

- Answer the actual comment immediately. Usually one short paragraph is
  enough. Use a second when the tradeoff needs it; longer explanations are
  fine when they earn their length.
- Own the choice: “I kept this because…”, “I'd still keep…”, “I was planning
  to…”. Explain the concrete consequence that made the choice useful.
  Don't claim personal actions or intent the supplied evidence doesn't establish.
- Defend a sound decision with its mechanism and an example of what the
  alternative changes. Avoid ceremonial agreement followed by a rebuttal.
- Separate a naming suggestion from a behavioral change. Accepting clearer
  wording doesn't require abandoning a useful design.
- When the reviewer is right, a brief “good catch” or “agreed” plus the
  correction is enough. Don't apologize at length or manufacture a defense.
- Distinguish proposed changes from completed ones. “I'd rename this” is not
  “renamed this”. Never invent testing, deployment, or source verification.
- End with “thoughts?” or “WDYT?” only when there is a real choice to discuss.
  A factual explanation doesn't need a closing question.

## Wording and rhythm

Use contractions and ordinary engineering verbs: keep, move, add, clear,
break, ship. Keep identifiers exact and put them in backticks when useful.
Explain “why” through a concrete result: “without it, an omitted field clears
the saved value” rather than “this preserves semantic correctness”.

Informal openings such as “yeah” and “good catch” fit when warranted. Lowercase
openings, a plain `--` aside, or a short parenthetical can fit a casual thread;
they are options, not mandatory decorations. Don't deliberately introduce
typos, missing spaces, repeated punctuation, or a lowercase quota. Preserve
natural grammar and technical precision.

Occasional warmth or light humor is supported by the samples. Don't flatten
the voice into a cold tech-lead persona, and don't add a smiley, slang, or
“lmk” to every message. Avoid humor in sensitive incident or security replies.

Skip headings inside an ordinary reply, formulaic praise, a restatement of
the question, and a concluding summary. Bullets help when distinguishing
several fields or roles. Code helps when it answers a wiring question faster
than prose. Neither needs to appear in every reply.

## Slack

Start with the practical answer, request, or thing the other person can use.
Keep a quick acknowledgment short. Let a technical explanation take a few
short paragraphs when needed; don't turn it into a miniature design document.
Put a caveat next to the advice it qualifies. Match the relationship and
stakes of the thread before adding informal language or humor.

In familiar DMs, one-line requests and acknowledgments are natural. “yo, mind
if…” or “lmk…” can fit an established casual relationship; don't transfer
that familiarity to a new contact. Public work messages need enough context
to stand on their own. Genuine uncertainty can be explicit: “One thing I'm
not sure of is…” followed by the actual tradeoff, rather than vague hedging.

Calibration: six older PR timelines and 40 Slack message records were sampled
on 2026-11-16. Slack coverage clustered around October 29–30 and November 13;
it does not establish a long-term or universal persona. Account attribution
doesn't prove human authorship. Formulaic verification reports and bot-trigger
comments were excluded from primary voice evidence. Don't learn new style
rules from the assistant's own drafts posted under the user's account.

## Calibration examples

These are invented examples of phrasing, not historical quotes or assertions
that the user performed the actions.

**Explain a field**

> This records the revision when the upload was reserved. The worker checks
> it against the encrypted receipt, so later edits don't change which revision
> those bytes belong to. I'd keep the revision here -- the timestamp tells us
> when it happened, but isn't the token the submission API uses.

**Defend a boundary**

> These are routes on the private worker. The admin backend calls them using
> its service account; the browser doesn't call them directly. The separate
> allowlist keeps the investor API from reaching commands that use admin
> authority.

**Accept clearer naming**

> This means we've deleted the temporary upload after saving the encrypted
> copy. It doesn't mean the file passed a malware scan. `ingress_deleted_at`
> would make that clearer.

**Propose a different implementation**

> I'd keep this in the existing worker because it already owns retries. A
> second queue would give us another place to track the same operation. Is
> there a case the current worker can't handle?

## Before returning the draft

Read it as a reply in the actual thread. Remove any sentence that merely
announces, summarizes, or praises the answer. Retain the facts needed to
trust it, including honest uncertainty. Return copyable text; put research
notes or caveats to the user outside the draft when necessary.

This skill changes wording only. It does not authorize posting, sending,
resolving threads, changing code, or promising work. Follow the user's
instructions about delivery.
