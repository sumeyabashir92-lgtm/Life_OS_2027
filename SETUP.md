# Life OS 2027 — installation & sync

This is a working first version of your personal Life OS PWA. It includes daily checklists, water, prayer/Quran tracking, weight check-ins, SQE sessions, job applications, savings pots, journalling, charts, and JSON backup/export.

## 1. Preview locally
You can open `index.html` to inspect the interface. For installability and offline caching, serve it over HTTPS (or localhost during development). A simple local server is `python -m http.server 8000`, then open `http://localhost:8000`.

## 2. Publish it
Upload the contents of this folder to a static hosting provider that supports HTTPS (for example, Netlify, Cloudflare Pages or Vercel). Keep the files in the site root. You will receive a private project URL; you can use that URL on both devices. A custom domain is optional.

## 3. Enable private cross-device sync with Supabase
1. Create a Supabase project and keep its project URL and public anon/publishable key.
2. In Supabase, open SQL Editor and run `supabase-schema.sql`.
3. In the deployed Life OS, open ⚙ Settings, paste the project URL and public key, then choose Connect cloud.
4. Create an account with your email and a password. Confirm your email if prompted, then sign in.
5. On your other device, open the same deployed URL, add the same project URL/key and sign in with the same account.

Only the public anon/publishable key belongs in the browser. **Never paste a Supabase service-role key into this app or share it with anyone.** Row-level security in the included SQL limits each signed-in user to their own row.

## 4. Install on iPhone and Mac
- iPhone: open the HTTPS URL in Safari → Share → Add to Home Screen → Add. Launch the new icon and sign in.
- Mac: open the HTTPS URL in Safari or Chrome. In Safari use File → Add to Dock where available; in Chrome use the install icon/menu → Install page as app.
- Allow notifications when prompted if your browser offers them.

## 5. Daily reminders — important limitation
The current starter asks for notification permission and can display reminders while the app is open. It does **not** yet send dependable background push notifications while fully closed. Reliable scheduled push requires a push service plus a server-side scheduler/worker and device subscriptions. Until that is added, set recurring Apple Reminders for your chosen morning/evening times as a reliable fallback.

## 6. Data safety
- Without cloud setup, your progress is saved in the current browser on that device only.
- With cloud setup, use the same login on both devices.
- Use Settings → Export backup regularly. Import restores a JSON backup.
- This is a starter product, not a regulated financial or medical record system. Avoid storing highly sensitive information.

## Included defaults
Morning reminder: 08:00. Evening reminder: 21:00. Water target: 2,000 ml. Weight goal: 65 kg. Savings pots are editable and are only starter values; change targets to match your current plans.
