# 🧠 Kinly Care — TYPICAL_USER_BEHAVIOUR

> Version: v1.0
> Status: Research-Informed Development Reference
> Project: Kinly Care 2
> Authority: Director
> Purpose: Help developers anticipate realistic human behaviour.

---

## 1. Purpose

Kinly Care must work for real people, not ideal users.

People forget things, misunderstand buttons, change their minds, lose connectivity, and use applications in unexpected ways.

This document identifies behaviours worth designing and testing for.

These are hypotheses and test scenarios, not claims that every user behaves this way.

---

## 2. The Quick Visitor

### Behaviour

Opens Kinly Care briefly.

Checks available tasks.

Leaves without doing anything.

### Design Response

- Show the task board immediately.
- Avoid unnecessary loading screens.
- Remember the active circle.
- Keep navigation predictable.

### Developer Test

Can someone open the app, understand the board, and close it without unnecessary interaction?

---

## 3. The Enthusiastic Contributor

### Behaviour

Claims several tasks.

Completes them quickly.

Enjoys seeing progress.

### Design Response

- Make claiming straightforward.
- Make completion equally straightforward.
- Preserve accurate contribution history.
- Allow future motivational features to be tested.

### Developer Test

Can someone claim and complete several tasks without repeatedly navigating through menus?

---

## 4. The Occasional User

### Behaviour

Opens the application infrequently.

May forget where controls are located.

### Design Response

- Use recognisable button labels.
- Avoid hidden gestures.
- Make important actions visible.
- Preserve familiarity between visits.

### Developer Test

Can someone return after two weeks and use Kinly Care without instructions?

---

## 5. The Accidental Tapper

### Behaviour

Touches the wrong button.

Claims the wrong task.

Accidentally opens another screen.

### Design Response

- Use generous touch targets.
- Provide clear feedback.
- Allow recovery from accidental actions.
- Avoid unnecessary confirmation screens.

### Developer Test

What happens when someone claims the wrong task?

Can they correct the mistake?

---

## 6. The Overenthusiastic Task Creator

### Behaviour

Creates numerous requests.

May unintentionally overwhelm the board.

### Design Response

- Keep tasks readable.
- Avoid automatic punishment.
- Detect duplicate submissions.
- Consider gentle guidance if testing identifies problems.

### Developer Test

What happens when someone creates 30 tasks?

Does the app remain usable?

---

## 7. The Conversational User

### Behaviour

Uses the task board like a messaging application.

Example:

"Jenny, where are you?"

### Design Response

- Encourage action-oriented descriptions.
- Avoid conversations beneath tasks.
- Avoid direct messaging features.
- Follow TASK_DRIFT.md.

### Developer Test

Can task creation remain focused without complicated moderation?

---

## 8. The Competitive User

### Behaviour

Enjoys achievements, statistics, challenges, and recognition.

May be motivated by visible contributions.

### Design Response

Potential future features include:

- Contribution statistics
- Completion milestones
- Achievements
- Friendly competition
- Optional leaderboards

These remain experimental until approved.

### Developer Test

Does visible progress increase participation?

Does it improve completed tasks rather than merely increasing activity?

---

## 9. The Quiet Contributor

### Behaviour

Helps occasionally.

May complete useful work without opening the app frequently.

### Design Response

- Do not assume inactivity means unwillingness.
- Preserve completed contribution records.
- Avoid automatically labelling people.
- Make participation easy whenever they return.

### Developer Test

Can infrequent contributors participate without unnecessary barriers?

---

## 10. The Forgetful User

### Behaviour

Claims something and forgets.

Or completes something but forgets to mark it Done.

### Design Response

- Clearly distinguish claimed and completed tasks.
- Preserve task history.
- Allow users to review their commitments.
- Test whether reminders would genuinely help.

### Developer Test

What happens when a task remains claimed for several weeks?

---

## 11. The Changing-Mind User

### Behaviour

Claims a task but later cannot complete it.

### Design Response

Consider a straightforward release action:

"I can't do this right now."

The task returns to the available pool.

### Developer Test

Can a user release a task without losing its history?

Implementation depends on the approved task lifecycle.

---

## 12. The Impatient User

### Behaviour

Presses buttons repeatedly when nothing appears to happen.

### Design Response

- Give immediate visual feedback.
- Prevent accidental duplicate submissions.
- Show when an operation is pending.
- Explain failures clearly.

### Developer Test

What happens when someone taps Create Circle five times?

Only one circle should be created.

---

## 13. The Offline User

### Behaviour

Opens the app without connectivity.

May be travelling or experiencing poor reception.

### Design Response

- Preserve available local information.
- Explain synchronisation status.
- Avoid losing entered tasks.
- Synchronise when possible.

### Developer Test

Can the app recover after losing and regaining connectivity?

---

## 14. The Multi-Device User

### Behaviour

Uses more than one phone or tablet.

### Design Response

- Avoid unnecessary device restrictions.
- Preserve membership identity where supported.
- Plan recovery and pairing carefully.

### Developer Test

Can an existing member move to another device without accidentally creating a duplicate identity?

---

## 15. The Family Organiser

### Behaviour

Creates the circle.

Invites relatives.

May become the main person adding requests.

### Design Response

- Make invitations understandable.
- Explain membership limits.
- Keep circle management straightforward.
- Avoid assigning unwanted responsibility automatically.

### Developer Test

Can the organiser understand who has joined and who has not?

---

## 16. The Over-Sharer

### Behaviour

Shares an invitation code beyond the intended group.

Someone unexpected attempts to join.

### Design Response

- Explain that codes grant access.
- Enforce approved membership limits.
- Consider additional membership controls.
- Never assume a shared code remains private.

### Developer Test

What happens when the same code reaches 20 people?

---

## 17. The Curious Explorer

### Behaviour

Taps unfamiliar controls.

Changes avatars repeatedly.

Experiments with settings.

### Design Response

- Make experimentation safe.
- Preserve existing data.
- Allow profile changes.
- Avoid destructive actions without confirmation.

### Developer Test

Can someone change their avatar repeatedly without affecting historical task records?

---

## 18. The Frustrated User

### Behaviour

Encounters a failure.

May repeatedly retry or abandon the action.

### Design Response

- Explain what went wrong.
- Preserve typed information.
- Provide a clear retry action.
- Avoid technical error messages.

### Developer Test

If joining fails, does the user need to re-enter everything?

Ideally, no.

---

## 19. The Returning User

### Behaviour

Returns after several days or weeks.

Wants to understand what changed.

### Design Response

- Show current task states.
- Preserve useful history.
- Display synchronisation status when relevant.
- Avoid unnecessary re-onboarding.

### Developer Test

Can someone identify what remains available and what has been completed?

---

## 20. The Departing Member

### Behaviour

Leaves a circle.

May later wish to return.

### Design Response

- Make leaving understandable.
- Explain what data remains.
- Preserve historical task snapshots.
- Avoid accidental deletion of shared records.

### Developer Test

What happens to tasks claimed by someone who leaves?

Historical information should remain intact.

---

# 21. Common Human Behaviour Patterns

Design for these possibilities:

| Behaviour | Recommended Response |
|---|---|
| Forgetting | Visible status and history |
| Repeated tapping | Duplicate prevention |
| Accidental actions | Recovery options |
| Limited attention | Clear navigation |
| Infrequent visits | Familiar interface |
| Poor connectivity | Local preservation |
| Competitive motivation | Test optional engagement |
| Excessive requests | Maintain manageable lists |
| Confusing wording | Plain language |
| Changing circumstances | Flexible task ownership |

---

# 22. Developer Priorities

## Priority A — Essential Reliability

Test before wider release:

1. Duplicate task prevention.
2. Accidental tapping.
3. Reliable task claiming.
4. Reliable task completion.
5. Connection loss and recovery.
6. Membership identity.
7. Historical snapshot preservation.
8. Conflicting task updates.

## Priority B — Usability

Test:

1. First-time onboarding.
2. Returning after inactivity.
3. Avatar selection.
4. Finding available tasks.
5. Navigating between screens.
6. Understanding task status.
7. Recovering from errors.

## Priority C — Product Experiments

Evaluate through actual usage:

1. Contribution statistics.
2. Achievements.
3. Competition.
4. Leaderboards.
5. Circle milestones.
6. Task
