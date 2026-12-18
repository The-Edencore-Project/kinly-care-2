# 🤍 Kinly Care — FAMILY_SIZE

> Version: v1.0
> Status: Proposal for Director Approval
> Project: Kinly Care 2

---

## 1. Purpose

Protect family circles from uncontrolled membership growth while supporting genuine family, friendship and community coordination.

## 2. Membership Limit

Recommended starting limit:

**12 members per circle.**

The creator counts towards this limit.

Review the limit after real-world testing.

## 3. Joining Rules

- Members join using a six-digit invite code.
- New memberships require creator approval.
- Existing members cannot approve newcomers unless explicitly authorised.
- Full circles cannot accept additional members.

## 4. Creator Controls

The circle creator can:

- Approve membership requests.
- Reject membership requests.
- Remove members.
- View current membership.
- Manage access to the circle.

These controls require secure membership verification.

## 5. Privacy

Sharing an invite code does not automatically guarantee membership.

Adding people must never expose existing circle information before approval.

## 6. Friendly Messages

When full:

"This circle has reached its 12-member limit."

When awaiting approval:

"Your request to join has been sent."

When declined:

"Unable to join this circle."

## 7. Technical Requirements

- Enforce membership limits server-side.
- Prevent concurrent joins exceeding the limit.
- Verify creator permissions.
- Prevent members approving themselves.
- Protect against repeated unwanted requests.
- Allow members to leave voluntarily.

## 8. Testing

Evaluate:

- Whether 12 members is sufficient.
- Whether approval creates unnecessary friction.
- Whether families need larger circles.
- Whether creator controls are understandable.

## 9. Implementation Status

This proposal changes the existing invite-code flow.

DeepSeek must review authentication, permissions and compatibility with the current sync architecture before implementation.

No additional screens should be introduced without review.

---

## Final Principle

**Circles should grow intentionally, not accidentally.**

---

Target:
docs/FAMILY_SIZE.md

End of FAMILY_SIZE
