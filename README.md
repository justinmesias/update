# UPdate: setup guide (profile + CV site)

Your address will be **https://justinmesias.github.io/update/**. The QR code in `qr/` already points there.

Everything is free: GitHub Pages hosts the site, and Supabase stores your entries.
The site works **before** Supabase is connected, using the backup in `data/seed.js`. So you can do Step 1 today and the rest later.

---

## Step 1: Put the site online (about 10 minutes)

1. Go to github.com → **+** → **New repository**.
2. For **Repository name**, type exactly: `update` (all lowercase). Choose **Public** and click **Create repository**.
3. Click **uploading an existing file**.
4. From the **public-build** folder in the zip, drag in everything **except** the `github-action` and `supabase` folders:
   `index.html`, `cv.html`, `admin.html`, `assets`, `data`, `qr`, `LICENSE`.
5. Click **Commit changes**.
6. Go to **Settings → Pages**. Under **Branch**, choose `main` and `/ (root)`, then click **Save**.
7. Wait 1–2 minutes, then open https://justinmesias.github.io/update/.

It sits beside your other apps: `/checkup/`, `/upgrade/` and `/update/`.

## Step 2: Create the database tables (5 minutes)

Use your **UPgrade** Supabase project. The free plan allows only 2 projects, and keeping the site in the same project keeps both awake.

1. Open supabase.com → the **UPgrade** project → **SQL Editor** → **New query**.
2. Open `supabase/setup.sql`, copy all of it, paste it in, and click **Run**. You should see "Success. No rows returned."

## Step 3: Connect the site to Supabase

1. In Supabase, go to **Project Settings → API** (or **Data API**). Copy the **Project URL** and the **anon / publishable** key.
2. On GitHub, open the repo → `assets/config.js` → click the ✏️ pencil icon.
3. Paste the URL and key between the quotes, then click **Commit changes**.

## Step 4: Allow sign-in on the admin page

UPgrade already uses Google sign-in, so you only need to add the new address:

1. In Supabase, go to **Authentication → URL Configuration → Redirect URLs** → **Add URL**.
2. Add: `https://justinmesias.github.io/update/admin.html`
3. Click **Save**.

## Step 5: Load your CV data (one time)

1. Open UPdate at https://justinmesias.github.io/update/admin.html and sign in with **jcmesias@up.edu.ph**.
2. Go to **Tools & QR** and tap **Import starter data**.

From now on, add new achievements on this page. They show up right away on both the site and the CV.

## Step 6: Keep Supabase awake (5 minutes)

Free Supabase projects pause after about a week with no visits. This step pings the database every 3 days.

1. In the repo, go to **Settings → Secrets and variables → Actions → New repository secret**.
   - Name `SUPABASE_URL`: your Project URL
   - Name `SUPABASE_ANON_KEY`: your anon key
2. In the repo, choose **Add file → Create new file**. For the name, type `.github/workflows/keepalive.yml`.
   Paste in the contents of `github-action/keepalive.yml`, then click **Commit changes**.
3. Go to **Actions → Keep Supabase awake → Run workflow** to test it. A green ✓ means it works.

If GitHub sends an email saying the workflow was disabled for inactivity (this happens after 60 days with no commits), click the link in the email to turn it back on.
Updating `data/seed.js` every few months also counts as activity.

---

## Everyday use

| I want to… | Do this |
|---|---|
| Add a new paper, award or talk | admin.html → choose the section → **+ Add** |
| Hide something without deleting it | Switch off **Site** and/or **CV** |
| Put something at the top of the site | Tap **★**, so it appears under "Latest" |
| Get a PDF CV | Website → **View CV** → **Save as PDF / Print** (choose **Full** or **Short**) |
| Keep a backup | admin.html → Tools → **Download backup (seed.js)**, then upload it to the `data` folder on GitHub |

**Privacy:** the site leaves out your birth date, religion, civil status, home address and references. The CV says "References available upon request." Your phone number is shown only if you type it into Profile.
