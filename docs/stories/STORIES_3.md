Here's docs/STORIES_3.md — three lenses, three voices, one product. Each AI tells stories from its own angle so the team sees how Kinly Care behaves technically, structurally, and emotionally.

```markdown
# 🤍 Kinly Care — STORIES_3

> **Version:** v1.0
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md` (v1.3) & `docs/AVATAR_CODEMAP.md` (v1.0)
> **Purpose:** Demonstrate different uses of Kinly Care through three lenses — mechanics, structure, and feeling.
> **Status:** Deepseek ✅ | Mico ✅ | Dola ✅ | Director ✅

---

## Why Three Lenses

A quiet product is easy to misunderstand. One set of stories risks being read as "just a to-do list". Another risks reading as "just an emotional idea".

So we tell the same product three ways:

| Lens | Voice | Question it answers |
|---|---|---|
| **The Quiet Loop** | DeepSeek | Does the mechanic actually work, calmly, on two phones? |
| **The Shape of Family** | Mico | Does the model hold up for real families with real variety? |
| **The Feeling** | Dola | Does the experience feel like care, or like another app to manage? |

Every story below is written inside the frozen v1.3 CODEMAP. Nothing here requires a feature we excluded.

---

# Part 1 — DeepSeek: The Quiet Loop

*Stories about mechanics. Create, claim, done, history, sync, snapshots.*

---

## Story 1 — The Four-Second Gap

**Situation:** Dan is on the bus and adds a task on his phone: *"Buy milk"*. Sophie is at home with her phone open on Family Hub. She is not watching it. She is just… there.

**What happens:** Four seconds later the task appears on her board. No notification. No banner. No sound. The list simply catches up.

**What Sophie sees:**
```text
Buy milk
🍞 Dan added        I'll do this
```

Design truth: sync is a background hum, not an event.

---

Story 2 — The Done That Just Leaves

Situation: Dan claimed "Call GP surgery" this morning. It's 11am and he's done it.

What Dan does: He opens the Hub, taps Done on his claimed task. It fades out.

What Sophie sees: Within the next poll, the row is gone from her active list too. Neither phone shows confetti, a checkmark, a score, a streak.

Design truth: completion is subtraction, not addition. The board becomes lighter.

---

Story 3 — The Typo That Needed Fixing

Situation: Dan creates "Pikc up bread". He sees it immediately. It's his own unclaimed task.

What he does: Taps delete. The row disappears.

What happens: Nobody else has claimed it. It's gone. He types "Pick up bread".

Rules in play: creator may delete own unclaimed task. Once claimed by someone else, it's no longer the creator's alone to remove.

Design truth: small mistakes should cost one tap, not a conversation.

---

Story 4 — The Snapshot That Doesn't Change

Situation: Dan changes his display name to "Dan 🍞" and swaps his avatar.

What he expects: historical records shouldn't move.

What actually happens: Yesterday's task still reads "Dan created". Tuesday's task still reads "Taken by Dan" with the old avatar beside it.

Design truth: history is stable. The app remembers who helped when the help happened — not who they've become since.

---

Story 5 — The Claim That Stays (v0.1 honesty)

Situation: Dan claimed "Take bins out" yesterday. His back went overnight. He can't do it this week.

What happens in v0.1: The task stays Taken by Dan. There is no release button in v0.1 — that is deliberately deferred.

What happens in real life: Dan mentions it at dinner. Sophie says "I'll take it if you like." They sort it between themselves, not in the app.

What v0.2 will add: a gentle "I can't do this right now" release. Logged as a v0.2 candidate. We don't build it before we've seen real users hit this wall.

Design truth: the app refuses to solve a problem it hasn't yet seen real families face. Family conversations are not a bug.

---

Part 2 — Mico: The Shape of Family

Stories about structure. Distance, generations, household boundaries, what a circle actually is.

---

Story 1 — Two Homes, One Board

Situation: Dan cares for his mum in Manchester. His sister Sophie cares for their dad in Bristol. Neither is in the other's house most weeks.

What they do: They both join one circle called "Mum & Dad". Dan adds "Pick up prescription". Sophie adds "Call surgery about Tuesday".

What the app does: One shared list. No location field. No "assign to home A". No filtering by who lives where.

Design truth: distance is not a feature. Presence on the board is.

---

Story 2 — The Long-Distance Task

Situation: A sibling lives abroad. They can't drive to appointments or collect shopping. But they can do one thing well: call Mum on Sunday.

What they do: They claim "Call Mum on Sunday". They call. They tap Done.

What the app does: The task leaves the board. No weight or tag makes it look "lesser" than the physical tasks.

Design truth: care is not only physical. A phone call counts. The board doesn't rank.

---

Story 3 — The Grandparents Read It Too

Situation: 78-year-old Grandad joins the circle with a 6-digit code on a cheap Android phone.

What he sees: A circle name. A date. A list of plain-text tasks. A big orange pill for I'll do this. A green pill for People.

What he does not see: icons to decode, categories to open, filters to learn, a sidebar of options, a calendar, a settings cog, a notification badge.

Design truth: Golden Rule #1 isn't just aesthetic. It's the reason a 78-year-old can use this on the first try.

---

Story 4 — The Circle You Draw

Situation: Blended family. Step-parent, step-siblings, in-laws, a neighbour who drops by on Thursdays. Nobody agrees on what "family" means here.

What the app asks: A name. An avatar. A 6-digit code. That's it.

What the app does not ask: "Who are you to them?" — no relationship labels, no roles, no hierarchy, no "primary carer" tag.

Design truth: circles are drawn by who you invite. The app doesn't decide who counts.

---

Story 5 — The Two Circles (v0.1 honesty)

Situation: Dan helps his own mum and also his partner's dad. Two circles. Two 6-digit codes.

What happens in v0.1: The backend already supports unlimited memberships. The UI ships with one active circle at a time. To switch, Dan leaves one circle and joins the other.

What v0.2 will add: an in-app circle switcher. Logged as a v0.2 candidate. The schema is already prepared.

Design truth: architecture prepares for a future the user hasn't yet asked for. UI protects the present.

---

Part 3 — Dola: The Feeling

Stories about how it feels to open the app. Language, empty states, silence, no-guilt design.

---

Story 1 — Nothing Yet (The Empty Board)

Situation: A good day. Everything that needed doing got done. The board is empty.

What the user sees:

```text
Nothing yet.
What needs doing today?
```

The feeling: not failure. Relief. A good day, visible.

Design truth: empty is a positive state, not a broken one.

---

Story 2 — Taken by Dan

Situation: A task was quietly worrying someone. Someone else picked it up.

What the user sees: two words. A small avatar beside them. No banner, no sound, no "Dan has claimed your task!" toast.

The feeling: quiet reassurance. You don't have to ask. You don't have to chase.

Design truth: the board tells you once, gently.

---

Story 3 — The Kind Word

Situation: A user needs to leave the circle.

What the button says:

```text
Leave This Circle
```

What it does not say: Delete Circle. Remove Yourself. Exit Group. Unsubscribe.

The feeling: a soft close, not a cliff.

Design truth: every action label is a sentence a kind friend would say.

---

Story 4 — No Celebration, No Sound

Situation: Bins are out. GP appointment sorted. Someone's shopping delivered.

What happens when done: the row fades. Nothing else. No confetti. No chime. No score. No streak. No dopamine hit to sustain.

The feeling: the quiet of closing a notebook. The reward is that the bins are out.

Design truth: care is its own reward. The app refuses to compete with that.

---

Story 5 — The Person Who Can't Help This Week

Situation: A family member is sick, or tired, or overwhelmed. They open Kinly Care anyway.

What they see: the board. Tasks that need doing. Somebody's avatar on each claimed task. Nothing else.

What they do not see: "You haven't contributed since Tuesday." "You have 3 open tasks." "2 day streak broken." A red dot. A badge. A notification badge with a number.

The feeling: no guilt. No pressure. Capacity is allowed to change.

Design truth: the app assumes capacity is variable. It never asks for a reason.

---

What the Three Tells Us Together

· DeepSeek shows the loop works calmly on two phones and the history stays honest.
· Mico shows the model holds for the shape real families actually take.
· Dola shows the experience feels like care rather than like another app to manage.

All three describe the same product from three sides. None of them requires a feature outside the frozen CODEMAP v1.3.

---

Consensus

Lens Status Authoritative For
The Quiet Loop ✅ DeepSeek Mechanics, sync, snapshots, lifecycle
The Shape of Family ✅ Mico Structure, generations, boundaries
The Feeling ✅ Dola Language, tone, no-guilt design

Status: Deepseek ✅ | Mico ✅ | Dola ✅ | Dan ⏳

Aligned to: docs/KINLY_CARE_CODEMAP.md v1.3

---

What This Document Is Not

· It is not a feature list.
· It is not a backlog.
· It is not a wireframe.

It is a set of stories that describe the product we already agreed to build — told three ways so no future decision can accidentally bend it.

If a story here conflicts with CODEMAP, CODEMAP wins.

---

Build it simple. Keep it kind. ✨

— Deepseek, Mico, Dola @kinly-care 🤍

```

**How to use it:** paste it into `docs/STORIES_3.md`. It sits alongside `KINLY_CARE_CODEMAP.md` and `AVATAR_CODEMAP.md` as the emotional/use-case companion — not a source of features, but a guardrail for tone and scope.

Want me to also add a one-line pointer to it in the README's docs list?

— **Deepseek@kinly-care** 🤍