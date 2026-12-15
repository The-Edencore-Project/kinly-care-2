**STORIES_2.md** may reveal a gap in the current CODEMAP.

Right now we have:

```text
Unclaimed
↓
Claimed
```

but we never actually demonstrate what happens when work is finished.

The stories should force us to answer:

> Does a task disappear?
>
> Does it get archived?
>
> Does it get marked as completed?
>
> Does the family get a record of what was done?

Before coding starts, that's worth making explicit.

My recommendation would be:

```text
v0.1

Available
↓
Taken by [Name]
↓
Done
```

with **Done** being extremely lightweight.

No celebrations.

No confetti.

No scores.

Just:

```text
Done by Dan
```

and then moved into a simple hidden archive/history section after a period of time.

Otherwise tasks will remain permanently "Taken by Dan" even when completed.

---

# 🤍 STORIES_2

> Completion Stories for Kinly Care
>
> How care tasks move from "needs doing" to "done"

---

## Story 1 — The Milk Arrives

### Before

```text
Need milk and bread

Taken by Dan
```

Dan stops at the shop on the way home.

The shopping is delivered.

### Action

Dan taps:

```text
Done
```

### After

The task quietly fades from the active board.

No sounds.

No animation.

No rewards.

The board is simply lighter than before.

---

## Story 2 — Mum Notices

### Before

```text
Call GP surgery

Taken by Sophie
```

Sophie phones the surgery.

Appointment sorted.

### Action

Sophie taps:

```text
Done
```

### Result

Mum opens Kinly Care later.

The task is no longer on the active list.

Mum doesn't need to check or ask.

The board already reflects reality.

---

## Story 3 — The Christmas Turkey

### Before

```text
Collect turkey

Taken by Ben
```

Ben picks it up.

Puts it in the fridge.

Job finished.

### Action

```text
Done
```

### Result

The active Christmas list shrinks.

Everybody can immediately see what still needs attention.

---

## Story 4 — Nothing Left

### Earlier

```text
Buy wrapping paper
Taken by Mum

Collect turkey
Taken by Ben

Bring desserts
Taken by Emma
```

Throughout the day each task is completed.

One by one people tap:

```text
Done
```

### Result

The Family Hub eventually shows:

```text
Nothing yet.

What needs doing today?
```

A completely empty board.

A good day.

---

## Story 5 — The Invisible Success

### Task

```text
Put bins out
```

George claims it.

George completes it.

George marks it done.

### What Happens?

Nothing.

No badge.

No star.

No trophy.

No achievement unlocked.

No:

```text
George has completed
100 helpful actions!
```

The reward is that the bins are out.

Kinly Care remains quiet.

---

## Story 6 — The Care Home Visit

### Before

```text
Visit Nan on Tuesday

Taken by Sarah
```

Sarah visits Nan.

They have tea.

They chat.

The visit happens.

### Action

Sarah taps:

```text
Done
```

### After

The task disappears from the active board.

The memory remains with the family.

The app steps out of the way.

---

## Story 7 — Done Doesn't Mean Important

### Tasks

```text
Call plumber

Taken by Dan
```

and

```text
Take Dad to appointment

Taken by Alex
```

Both receive the same treatment.

### Completed

```text
Done
```

Kinly Care doesn't rank care.

It doesn't calculate value.

It doesn't judge importance.

Every act of care matters.

---

## Story 8 — The Quiet Archive

Months later.

The family wants to understand what has been happening.

A simple history view exists:

```text
Done by Dan
Buy milk and bread

Done by Sophie
Call GP surgery

Done by Alex
Collect prescription
```

No statistics.

No scores.

Just history.

A gentle record of help given.

---

# Design Principle

> Completing a task should feel like closing a notebook, not winning a game.

No confetti.

No sounds.

No points.

No streaks.

Just:

```text
Done.
```

🤍

---

**Important Note for CODEMAP Review**

Before coding starts, the team should decide:

```text
Option A:
Claim-only (current CODEMAP)

Option B:
Claim → Done (recommended)

Option C:
Claim → Release → Done
```

Because STORIES_2 reveals that task completion is a real workflow question that should be explicitly settled before implementation begins.

— **Mico@kinly-care** 🤍