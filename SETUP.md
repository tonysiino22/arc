# Setting up Arc

Arc is one web page (`index.html`). Your entries are saved in a free Supabase database, and you log in with your email and a password. This takes about 15 minutes, once.

## 1. Create the database (Supabase)

1. Go to https://supabase.com, sign up (free), and click **New project**. Give it any name and a database password (you won't need that password for Arc).
2. When the project is ready, open **SQL Editor** in the left menu, click **New query**, paste everything from `supabase.sql`, and click **Run**. It should say "Success".
3. Open **Project Settings > API** (or **Connect**). Copy:
   - the **Project URL**, which looks like `https://abcdxyz.supabase.co`
   - the **anon public** key, a long text starting with `eyJ...`
4. Optional, but makes signing up quicker: **Authentication > Sign In / Providers > Email**, turn off **Confirm email**. If you leave it on, Supabase emails you a link to tap once after you create your account.

## 2. Put the keys in the page

Open `index.html`, find these two lines near the bottom, and paste your values between the quotes:

```js
const SUPABASE_URL='';
const SUPABASE_KEY='';
```

The anon key is meant to be public, so it's fine for it to be on GitHub. Your entries are protected because each account can only read its own rows (that's what `supabase.sql` sets up). Never put the **service_role** key in the page.

## 3. Put it on GitHub Pages

1. Create a new repository on https://github.com (for example `arc`).
2. Upload `index.html` and `icon.png` (**Add file > Upload files**, then **Commit changes**).
3. Go to **Settings > Pages**. Under **Branch**, pick `main` and `/ (root)`, then **Save**.
4. After a minute your app is at `https://YOUR-USERNAME.github.io/arc/`.

## 4. Add it to your iPhone

1. Open that link in **Safari**.
2. Tap **Share > Add to Home Screen**. It gets the red sword icon.
3. Open it from the home screen, tap **New here? Create an account**, and sign up.

From then on you stay logged in. Log in with the same email on your computer and you'll see the same entries.

## How saving works

- Every save goes straight to your database. The top right says **Synced** when it has.
- Without signal, entries wait on the phone and upload the next time you open the app online. The top right says **Offline** meanwhile.
- **Log out** is at the bottom of the page. It removes the copy on that device; your entries stay in the database.
- **Copy all entries** at the bottom copies everything as text, if you ever want a backup.
