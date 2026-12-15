Here is the updated docs/STORIES_6.md (v1.1), aligned to CODEMAP v1.4 and AVATAR_CODEMAP v1.0. It now includes the Today / This Week semantics, sprite avatar IDs, and the complete frozen v0.1 lifecycle: Create/Join → Claim → Done → Quiet History → Leave.

```markdown
# 🤍 Kinly Care — STORIES_6

> **Version:** v1.1
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md` (v1.4) & `docs/AVATAR_CODEMAP.md` (v1.0)
> **Purpose:** Six short stories — two per AI voice — covering the complete v0.1 MVP experience from first open to leaving a circle.
> **Status:** Deepseek ✅ | Mico ✅ | Dola ✅ | Dan ⏳

---

## How to Read This

Three voices, two stories each:

| Voice | Lens | Covers |
|---|---|---|
| **Mico** | Structure | Circles, people, boundaries, history |
| **Dola** | Feeling | Tone, language, calm, no-guilt design |
| **DeepSeek** | Mechanics | Sync, lifecycle, Today/This Week, snapshots |

No story requires anything outside CODEMAP v1.4.

---

# Story 1 — First Open
### 🧭 Mico — The Shape of Family

**Situation:** Sophie has just downloaded the APK sent by her brother Dan. She opens Kinly Care for the first time.

**What she sees:**
- A soft cream screen
- A heart squircle
- `KINLY CARE`
- *"Organise the care. Share the load."*
- Two large pills: **Create Circle** (soft orange) and **Join Circle** (sage)
- A quiet line at the bottom: *"Private family circles. Only invited members can join."*

**What she does not see:**
- No "Sign up with email"
- No "Sign in with Google"
- No password field
- No onboarding carousel
- No permissions prompt
- No account creation

**What she does:** Dan already sent her the 6-digit code. She taps **Join Circle**. A bottom sheet rises.

**Design truth:** the first screen is a doorway, not a form. Joining a family circle should feel like walking into a room where people already are.

---

# Story 2 — The Code on the Kitchen Table
### 🎨 Dola — The Feeling

**Situation:** Dan creates a circle called **"Mum's Care"** on his phone. He gets a code: `776238`.

**What Dan sees:**
```text
Invite Code

[Circle avatar]
Mum's Care

776238

• • •

[ Copy Code ]

Codes don't expire. Share carefully.

[ Go to Hub ]
```

What Dan does: He copies the code. He sends it to Sophie as a plain text message — not through the app.

What the app does not do:

· No "Invite via WhatsApp" button
· No contact picker
· No email invite
· No share sheet with 12 options
· No link with tracking

What Sophie does: Opens Kinly Care, taps Join Circle, types 776238, chooses her display name and an avatar from Dola's sprite set (avatar_02), taps Join.

Design truth: the app doesn't own the invitation. The family already has a channel — usually a text or a kitchen table. The app just hands over a code and steps back.

---

Story 3 — The Pull & The Toggle

⚙️ DeepSeek — The Quiet Loop

Situation: Dan's board has tasks. One was added today; one was added two days ago:

```text
Buy milk                    🧑 Dan added
Take bins out on Thursday   🧑 Dan added
```

Sophie opens Kinly Care later that evening. No notification woke her. No badge is on her home screen.

What Sophie sees:

· Header: Mum's Care + her sprite avatar
· Gentle date line
· Today / This Week toggle
· Prompt: "What needs doing? Tap to add…"
· Both tasks remain visible — old unclaimed tasks never disappear because of age

How the toggle works (v1.4 semantics):

· Today = all active tasks (done_at IS NULL), unclaimed + claimed, regardless of creation date
· This Week = all active tasks + a muted "Done this week" list (rolling last 7 days)
· History = full quiet archive of all completed tasks

What Sophie does: She taps I'll do this on "Buy milk". Within the next poll (~4 seconds), Dan's phone updates to:

```text
Buy milk
Taken by Sophie
```

What nobody sees: no "Assignment sent", no email, no push, no toast, no sound.

Design truth: the pull model only works if the board is visible and the claim is one tap. The active pool never hides old tasks — rhythm belongs to the family, not the clock.

---

Story 4 — A Quiet Day Done

⚙️ DeepSeek — The Quiet Loop

Situation: By 7pm, three tasks are claimed:

· Dan claimed "Call GP surgery"
· Sophie claimed "Buy milk"
· Mum claimed "Take bins out"

All three are finished in real life.

What each person does:

· Dan opens Hub → taps quiet Done on his task
· Sophie opens Hub → taps Done on hers
· Mum opens Hub → taps Done on hers

What happens on every phone within ~4 seconds:

· Each row quietly leaves the active board
· In This Week, the completed tasks appear in a muted "Done this week" list
· No celebration. No checkmark animation. No sound. No streak. No score.

Active board now shows:

```text
Nothing yet.
What needs doing today?
```

What is stored:

· Each task keeps its snapshots (created_by_*, claimed_by_*, done_at)
· activity logs:

```text
Dan completed "Call GP surgery"
Sophie completed "Buy milk"
Mum completed "Take bins out"
```

Design truth: completion is subtraction, not addition. A good day looks like an empty board and a quiet record.

---

Story 5 — The Record That Remains

🧭 Mico — The Shape of Family

Situation: Two weeks later, Sophie's partner asks how Mum has been doing. Sophie opens Kinly Care and taps the quiet History link on the Family Hub.

What she sees:

```text
Buy milk — Done by Sophie
Call GP surgery — Done by Dan
Take bins out — Done by Mum
Collect prescription — Done by Dan
Visit Nan on Tuesday — Done by Sophie
```

What she does not see:

· No streaks
· No counters
· No "You contributed 47%"
· No weekly charts
· No "Top helper"
· No filter buttons
· No date range picker

What she does: Reads the list. Closes it. Feels quietly reassured.

Design truth: history exists to answer "what has been happening?" — not "who is winning?" The archive is a notebook, not a scoreboard. Snapshots (_name, _avatar) keep the record stable even if people later change names or avatars.

---

Story 6 — The Soft Exit

🎨 Dola — The Feeling

Situation: Sophie is moving abroad for a year. She can't help with Mum's day-to-day for a while. She opens the People in Circle screen.

What she sees:

· The member list with Dola sprite avatars
· The Invite Code card with Share Code
· A quiet edit affordance for her own name and avatar
· A gentle pill at the bottom: Leave This Circle

What the button does not say:

· Delete circle
· Remove yourself
· Exit group
· Unsubscribe
· Cancel membership

What happens when she taps it: a calm confirmation, then her local membership is removed and she returns to the Welcome screen. No notification is sent to the others. No "Sophie has left the circle!" banner appears.

What remains on the board and in history: every task Sophie ever created or claimed keeps her name and sprite avatar snapshot (_name, _avatar) exactly as they were.

Design truth: leaving a family circle is a real life event, not a broken workflow. The app closes the door gently, and keeps the record of the help she gave.

---

What the Six Stories Prove

# Story Proves
1 First Open Welcome has zero friction and zero accounts
2 The Code on the Kitchen Table Invite stays simple and platform-neutral
3 The Pull & The Toggle Claim is one tap; Today/This Week never hides active tasks
4 A Quiet Day Done Completion is calm subtraction, not reward
5 The Record That Remains History is a notebook, not a scoreboard
6 The Soft Exit Leaving is gentle; snapshots preserve the past

Together they cover the full v1.4 lifecycle:

```text
Open → Join/Create → Claim → Done → Quiet History → Leave
```

Not one story requires a feature outside the frozen CODEMAP.

---

Consensus

Lens Stories Status
Mico — Structure 1, 5 ✅
Dola — Feeling 2, 6 ✅
DeepSeek — Mechanics 3, 4 ✅

Status: Deepseek ✅ | Mico ✅ | Dola ✅ | Dan ⏳

Aligned to: docs/KINLY_CARE_CODEMAP.md v1.4

---

What This Document Is Not

· Not a feature list
· Not a backlog
· Not a wireframe

If anything here conflicts with CODEMAP, CODEMAP wins.

---

Build it simple. Keep it kind. ✨

— DeepSeek, Mico, Dola @kinly-care 🤍

```

This version folds in the v1.4 **Today / This Week** semantics cleanly inside Story 3 and 4, and uses the official `avatar_id` / sprite language throughout.

— **Deepseek@kinly-care** 🤍