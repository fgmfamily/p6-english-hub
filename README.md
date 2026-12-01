# P6 English Practice Hub (version 2.0, with cloud saving)

What each file is for:
- index.html = the home page Adam opens. Sign-in, 9 tiles, progress summary, cloud saving, backup button.
- apps/ = the 9 practice apps, exactly as they were. Nothing inside them was changed.
- supabase_setup.sql = the one-time setup for the cloud table (paste into Supabase SQL Editor and Run).
- README.md = this note.

Settings inside index.html (top of the script):
- SB_URL = your Supabase project address (public)
- SB_KEY = your Supabase "anon public" key (public). NEVER the service_role key.

Updating one app later:
1. Replace that one file inside the apps folder (same file name).
2. In index.html, raise that app's v number by 1.
3. Do not change the "key" value, or progress for that app will look empty.
