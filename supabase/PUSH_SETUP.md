# Phone alerts (push notifications): setup

The app can now send alerts to members' phones:

| When | Who gets it | Tapping it opens |
|---|---|---|
| A devotion is ready (6:00, 12:00, 19:00, Abidjan time) | Everyone who wants it, in their language | The devotion |
| An announcement is published | Everyone (or only that language) | Messages & Notifications |
| A leader replies in Messages | The member | The conversation |
| A member writes in Messages | The leader in charge (or all leaders) | The admin website |
| A new Holy SOS | Leaders | The admin website |
| Someone offers help on an SOS | The person who asked | My requests |

Members choose which alerts they want in **Profil → Notifications**.
An alert never shows the text of a message or an SOS (it would appear on
the lock screen).

Alerts go through **Firebase Cloud Messaging**, Google's free alert service.
For now this is Android only. iPhone alerts need an Apple Developer account.

You do this once. It takes about 20 minutes.

---

## 1. Create the Firebase project

1. Go to <https://console.firebase.google.com> and sign in with the church's
   Google account.
2. **Create a project** and name it `impact-365`. You can turn
   *Google Analytics* **off**. Then click **Create project**.
3. On the project page, click the **Android** icon ("Add app").
   - **Android package name:** `com.impact365.impact365`
     (if you later change the app ID for Google Play, add a second Android
     app with the new ID and update `env.json`).
   - Nickname: `Impact-365`. Leave the SHA-1 field empty.
   - Click **Register app**.
   - **Download `google-services.json`**. You only need it to copy four
     values in step 2; you can skip the other steps of the wizard (click
     *Next* → *Next* → *Continue to console*).

## 2. Put the four Firebase values in the app

Open the downloaded `google-services.json` in VS Code and copy these values
into `mobile/env.json` (your private file, never committed):

| `env.json` key | Where it is in `google-services.json` |
|---|---|
| `FIREBASE_API_KEY` | `client` → `api_key` → `current_key` (starts with `AIza`) |
| `FIREBASE_APP_ID` | `client` → `client_info` → `mobilesdk_app_id` (like `1:123…:android:abc…`) |
| `FIREBASE_SENDER_ID` | `project_info` → `project_number` |
| `FIREBASE_PROJECT_ID` | `project_info` → `project_id` |

These four values only identify the project and are not secret, but keep the
file out of GitHub anyway (it is already in `.gitignore`).

## 3. Give the server its Firebase key (secret)

1. Firebase console → ⚙️ **Project settings** → **Service accounts** →
   **Generate new private key** → **Generate key**. A `.json` file downloads.
   **This file is a secret.** Don't send it to anyone or put it in GitHub,
   and delete it from your Downloads folder after this step.
2. Supabase dashboard → **Edge Functions** → **Secrets** → **Add new secret**:
   - Name: `FCM_SERVICE_ACCOUNT`
   - Value: open the downloaded file in a text editor and paste **all** of it
     (from `{` to `}`).
   - Save.

## 4. Update the database

Supabase → **SQL Editor** → **New query** → paste the whole of
`supabase/migrations/20261126000000_push_notifications.sql` → **Run**.

It turns on two Supabase extensions (`pg_net` to call the function,
`pg_cron` for the devotion times). You can run it again safely.

## 5. Add the `push` function

1. Supabase → **Edge Functions** → **Deploy a new function** → **Via Editor**.
2. Name it exactly `push`.
3. Delete the example code, paste the whole of
   `supabase/functions/push/index.ts`, then click **Deploy function**.
4. Open the function → **Details** (or Settings) → turn **off**
   **Enforce JWT verification** (sometimes labelled *Verify JWT*) → **Save**.
   The database calls the function without a login. That's safe: the function
   only sends alerts that are already waiting in the database, and only the
   database can add alerts.
5. Copy the function's address. It looks like
   `https://YOUR-PROJECT-REF.supabase.co/functions/v1/push`.

## 6. Tell the database the function's address

SQL Editor → run (with your address):

```sql
update public.push_settings
set function_url = 'https://YOUR-PROJECT-REF.supabase.co/functions/v1/push';
```

Then run `supabase/verify.sql`. The four **Alerts** lines should be ✅.

## 7. Rebuild the app and test

1. On your computer: `git pull`, then in `mobile/`:
   ```
   flutter pub get
   flutter run --dart-define-from-file=env.json
   ```
2. Sign in on an Android phone. On the home page the phone asks
   *"Allow Impact-365 to send you notifications?"* → **Allow**.
   (Or **Profil → Notifications → Autoriser**.)
3. Test: on the admin website, publish an **announcement**. Within a few
   seconds the phone gets the alert, even with the app closed.

---

## If alerts do not arrive

Run this in the SQL Editor:

```sql
select id, kind, attempts, sent_at, error, created_at
from public.push_outbox order by id desc limit 10;
```

- **No lines at all:** the migration (step 4) was not run.
- **`sent_at` empty and `attempts` = 0:** the database cannot reach the
  function. Check the address from step 6 and that the function is deployed.
- **`error` says "failed" or mentions Google:** check the
  `FCM_SERVICE_ACCOUNT` secret (step 3, the whole file). Look at
  **Edge Functions → push → Logs**.
- **`sent_at` filled but no alert:** check that the phone allows alerts
  (phone Settings → Apps → Impact-365 → Notifications), that alerts are on in
  **Profil → Notifications**, and that `env.json` has the four Firebase
  values (step 2) and the app was rebuilt afterwards.
- **Devotion alerts:** they're sent at 6:00, 12:00 and 19:00 (Abidjan time),
  only if that slot's devotion for today is **published** at that time.
