
---

## 6. `docs/architecture/PAIRING_AND_SHARING.md`

```markdown
# 🔗 Kinly Care — PAIRING & SHARING

> **Version:** v1.0
> **Aligned To:** `docs/architecture/TRANSPORT_OPTIONS.md`
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Human Layer vs Technical Layer

| Layer | What it is | Length / format |
|---|---|---|
| **Human code** | Circle invite code shown on Invite Code screen | **6 digits** (e.g. `776238`) |
| **Pairing payload** | WebRTC connection data exchanged first time | QR code or copy-text (~400–1,000+ chars) |

**Key fact:** a 6-digit number cannot hold WebRTC signaling data (even 24 digits cannot). The 6-digit code stays the friendly circle ID; the technical handshake happens once via QR or copy/paste text.

---

## 2. First-Time Pairing (Zero Server Default)

1. **Creator** finishes Create Circle → sees **Invite Code screen**:
   - 6-digit code (`776238`)
   - **Copy Code**
   - **Show QR to pair** (one-time handshake QR)
   - **Copy Pairing Text**
   - **Go to Hub**
2. **Joiner** taps **Join Circle**:
   - Types 6-digit code OR scans/pastes pairing payload
   - Picks display name + Dola avatar
   - Enters circle locally
3. If via QR/text:
   - Joiner shows **reply QR / reply text**
   - Creator scans/pastes reply → **paired**
4. From then on: both phones store peer info and reconnect automatically via WebRTC.

---

## 3. Invite Code Screen (v0.1 Additions)

Keeps Dola’s warm layout; adds quiet pairing helpers below the code:

```text
Invite Code
Mum's Care
776238
• • •

[ Copy Code ]

[ Show QR to Pair ]     ← new (quiet outlined pill)
[ Copy Pairing Text ]   ← new (quiet text button)

Codes don't expire. Share carefully.

[ Go to Hub ]

No scary technical words ("SDP", "ICE", "WebRTC").
· Tooltip/caption if needed: "Scan once to connect phones directly."

---

4. Adding Later Members

· New member joins via 6-digit code + QR/reply handshake with the circle host/creator (see GROUP_TOPOLOGY.md).
· Existing tasks sync to the new phone after handshake.

---

5. Manual Share Flow (Tier 3 Fallback)

When direct pairing is impossible:

1. User taps Share update.
2. App exports a small .kinly / .json sync bundle.
3. OS share sheet → WhatsApp / Signal / email / Nearby Share.
4. Other user opens Kinly Care → Import update → picks file.
5. Merge runs via SYNC_MODEL.md.

No server involved. Works anywhere.

---

6. Security Notes (v0.1 Scope)

· WebRTC is encrypted in transit (DTLS-SRTP).
· Pairing payload should be treated like a house key — share privately.
· 6-digit code alone cannot read tasks from a server (there is no central task DB).
· No accounts, no passwords.

---

End of PAIRING_AND_SHARING