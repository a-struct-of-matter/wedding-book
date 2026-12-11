# The Wedding Journal — Vaishnavi & Manoj

A scrapbook-style wedding memory experience built with React, TypeScript, Vite and Supabase.

## What's included
- Public welcome page and guest submission form (no guest accounts required)
- Optional guest photo uploads (JPG/PNG/WEBP, up to 8 MB)
- Moderated submissions: public visitors only see approved memories
- Scrapbook / Polaroid memory wall with search, sorting and featured favourites
- Wedding story timeline with photos, dates and descriptions managed from the admin dashboard
- Admin dashboard with totals, pending/published/featured statistics, search, filters, moderation and CSV export
- Cinematic slideshow with automatic transitions, subtle photo zoom, manual controls and uploaded local music
- Browser-based WebM slideshow recording; browser support varies

## 1. Run locally
Install Node.js 20+ and open this folder in VS Code.

```bash
npm install
cp .env.example .env
npm run dev
```

Open the local URL printed by Vite (usually http://localhost:5173).

## 2. Configure Supabase
1. Create a project at https://supabase.com.
2. Open Project Settings → API and copy the Project URL and anon/publishable key into `.env`.
3. Open SQL Editor and run `supabase/schema.sql`.
4. Before running the SQL, replace `REPLACE_WITH_ADMIN_EMAIL` with the exact email used for your administrator account.
5. In Authentication → Users, create/invite the administrator and set a password.
6. Keep the service-role key private. It must never be placed in this frontend.

Example `.env`:
```env
VITE_SUPABASE_URL=https://abcdefgh.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-or-publishable-key
```
Restart `npm run dev` after editing `.env`.

## 3. Using the admin dashboard
Open the lock icon and sign in with the configured administrator account.
- Approve or unpublish guest messages.
- Star approved memories to mark them as favourites.
- Search and filter guest entries, then export all entries as CSV.
- Add, edit or delete wedding story timeline chapters.
- Upload a music file from the dashboard; the selected track is available in that browser session and can accompany the slideshow / video export.

## 4. Memory wall and timeline
Guests can submit without an account. New entries enter the moderation queue and do not appear publicly until approved. The memory wall supports text search and newest/oldest/featured sorting. The timeline is populated by the administrator in the dashboard.

## 5. Slideshow and video export
Open the cinematic slideshow from the admin dashboard. It cycles through approved memories, with subtle zoom on photos. Upload a music file in the dashboard and use the playback control. The browser recording downloads a `.webm` file; convert it to MP4 with a trusted editor such as HandBrake or FFmpeg if needed. Audio/video recording requires browser support and may require a user gesture.

**Music note:** the selected music file is held locally in the browser session; it is not uploaded to Supabase or shared with guests. Use music you have permission to play publicly.

## 6. Publish the website
Push this folder to a Git repository, import it into Vercel or Netlify, and add the two Vite environment variables. Build command: `npm run build`; output directory: `dist`. Share the deployed public URL with guests.

## Launch checklist
- [ ] Replace the admin email placeholder and run the SQL script.
- [ ] Configure Supabase URL and anon/publishable key.
- [ ] Test a guest submission in an incognito browser.
- [ ] Test admin approval, featuring, deletion and CSV export.
- [ ] Add timeline milestones and verify the public timeline.
- [ ] Test slideshow music and WebM export in the browser you will use.
- [ ] Back up the database and uploaded photos before the event.

## Security notes
The anon key is designed for browser use; never expose the service-role key. Row Level Security forces guest submissions into the pending queue, restricts public reads to approved memories and restricts timeline editing to the configured admin email. For a high-traffic public launch, add CAPTCHA / rate limiting with server-side verification to reduce automated spam.
