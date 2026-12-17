# 🔨 BUILD — Kinly Care 2

> **Version:** v1.0
> **Purpose:** How to produce and install an APK from GitHub only.

---

## 1. One-time setup

### 1.1 Create the keystore (once, forever)

No local tools needed. Use GitHub Codespaces in the browser:

1. Repo → **Code** → **Codespaces** → **Create codespace on main**.
2. In the terminal:

```bash
keytool -genkeypair -v \
  -keystore upload-keystore.jks \
  -alias kinly \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass CHANGE_ME -keypass CHANGE_ME \
  -dname "CN=Kinly Care, O=Kinly Care, C=GB"

3. Save the file privately (download it, keep a backup).
4. Encode it:

base64 -w0 upload-keystore.jks > keystore.b64
cat keystore.b64

5. Copy the output. Never commit it.
6. Delete the codespace.

Keep the keystore and passwords safe. Losing them means future APKs cannot upgrade in place — users must uninstall first.

1.2 Add GitHub Secrets

Repo → Settings → Secrets and variables → Actions → New repository secret:

Name Value
KEYSTORE_BASE64 contents of keystore.b64
KEYSTORE_PASSWORD the store password you chose
KEY_ALIAS kinly
KEY_PASSWORD the key password you chose

2. Build on every push

Push to main → Actions → Build APK → artifact kinly-care-apk.

Manual build: Actions → Build APK → Run workflow.

---

3. Release an installable APK

Repo → Releases → Draft a new release:

· Choose a tag → type v0.0.1 → Create new tag on publish
· Title: Kinly Care v0.0.1
· Publish release

The Release APK workflow builds, signs, and attaches kinly-care-v0.0.1.apk.

---

4. Install on phones

1. Open the Release on the phone.
2. Download the APK.
3. Allow install from this source when prompted.
4. Open Kinly Care.

---

5. Notes

· Android scaffold (android/) is generated in CI, not committed.
· Flutter is pinned to 3.24.5.
· Signing uses the fixed keystore, so newer APKs install over older ones.
· No local Android Studio, Flutter, or SDK required.

---

End of BUILD