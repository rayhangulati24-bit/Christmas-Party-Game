# CHRISTMAS — OJ's Edition: The Game

Secret-role party game for 24 December. Players join on their phones, get a secret
role (traitor / creator / commoner), hunt hidden printed puzzle pieces, pair up for
interactive tasks to light up the big picture, then guess which Round 2 task the
traitor planted on them.

## Test it right now (no setup)
Open `index.html` in a browser. Without `config.js` it runs in **demo mode**:
log in as host (PIN `2412`), tap "Add 8 demo players", deal roles, and use the
"view as player" switcher at the top to play every role on one device.

## Put it live for the party (GitHub → Render + Supabase)
1. Create a **new** Supabase project (keep it separate from the scrapbook).
2. In Supabase → SQL Editor, run `schema.sql`.
3. Copy `config.example.js` to `config.js` and fill in the project URL + anon key
   (Project Settings → API).
4. Push `index.html` + `config.js` to a new GitHub repo.
5. Render → New Static Site → connect the repo, no build command, publish directory `.`
6. Share the Render link (or a QR code of it) with guests.
7. Check the status line at the bottom of the live site shows the latest version
   tag (e.g. `2026-12-22-v1`) — if not, it's still serving an old file.

## On the night
1. Host logs in (PIN `2412`, change it in `schema.sql`/state if you like), sets
   traitor/creator counts, waits for everyone to join, taps **Deal roles & start**.
2. Host panel lists every puzzle piece to print & hide (symbol + code word).
   Also hide extra Grinch/coal pictures (traitors) and silver-star/pink-bauble
   pictures (creators), each with any code word.
3. Advance phases from the host panel: plotting → Round 1 hunt → Round 2 → guess → reveal.
4. Reset from the host panel to play again (players stay in the lobby).
