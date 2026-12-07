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

## Workbook practice (added in hub version 2.3)
- `workbook_data.js` holds the extra questions from SCORE WORKBOOK 6 (52 weeks and 4 full papers, about 960 questions with answers).
- Each section has a "Workbook" button (top bar) and the Home screen has a "Workbook practice" card.
- Workbook progress is stored under the key `p6_hub_wb_v1` and syncs like the apps.
- Run `supabase_update_workbook.sql` once in Supabase so this key may be saved in the cloud. Until then it stays on the device.
- The 9 apps and `print_data.js` are not changed by the workbook.

## Past-year school papers (added in hub version 2.4)
- 11 full 2026 P6 English Prelim papers (Tao Nan, CHIJ St Nicholas, Red Swastika, Raffles Girls', Nanyang, Nan Hua, Methodist Girls', Henry Park, Catholic High, Ai Tong, ACS Junior). 90 marks each. Paper 1 writing is not included.
- Three formats per paper: **Guided** (hints), **Standard** (no hints), **Exam** (110 minutes, no answers until hand-in).
- Guided and Standard: one question at a time, read-first locks, marked at once, one retry for half marks, locked Next while reading the answer. They can be paused and continued on the same device.
- Exam: empty boxes, flag and jump, countdown that keeps running, auto hand-in, marks per section, review with answers.
- Comprehension Open-ended is self-marked against the school's model answer. Synthesis is auto-marked; a parent can accept a correct different answer with the PIN.
- Files: `papers_data.js` (about 14 MB, loaded only when Papers is opened). Results are stored under `p6_hub_papers_v1` and sync like the apps.
- Run `supabase_update_papers.sql` once in Supabase to allow cloud saving of paper results. Until then results stay on the device.
- Copyright: these are other schools' exam papers. Keep the GitHub repository **private** (GitHub Pages on a private repo needs a paid GitHub plan) or accept the risk of a public copy.

## Writing practice (added in hub version 2.5)
- Two sections: **Situational Writing** (14 tasks) and **Composition** (40 tasks), each in **Guided**, **Standard** and **Exam** formats. **Mock Paper 1** gives one of each in 70 minutes.
- Marks follow the current PSLE Paper 1 (50 marks, 1 h 10 min): Situational Writing 14 = Task Fulfilment 6 + Language and Organisation 8. Composition 36 = Content 18 + Language and Organisation 18.
- Marking is **self-marking against band descriptions**, because the hub has no AI inside. Helpers: word count, an auto-check of the 5 points in the notice, a guided checklist with a suggested band, a parent PIN to change marks, and a "Copy for Claude to mark" button that copies the task, the rubric and the child's writing so it can be pasted into Claude for proper feedback.
- The band wording is simplified from the public SEAB/MOE structure. If you have the official band descriptors, send them and they can be copied in word for word.
- Files: `writing_data.js` (tasks, original content, about 70 KB). Results are stored under `p6_hub_writing_v1` and sync like the apps. Writing drafts stay on the device.
- Run `supabase_update_writing.sql` once in Supabase to allow cloud saving. It also includes the Workbook and Papers keys.
- **Pictures:** 12 compositions use 3 pictures. Make them with Gemini using `picture_prompts.md`, save each as the exact file name shown (for example `c1-1.jpg`), and upload them into a folder named `pics` in the repository. Until a picture exists, the app shows a written description in its place.
- The 40 compositions you supplied were used to design the tasks. The app contains original prompts, outlines and word lists, not the book's text.

## v2.6 – Private model compositions
- `models_private.txt` holds the 40 book texts. Fill it in (one `=== cN · Title ===` heading per text).
- Keep the repo **private** while it contains book texts.
- Texts show on the "done" screen as "Model composition".

## v2.7 – Automatic marking
- After a child hands in, the hub marks the writing by itself. No self-marking.
- **AI marker** (best): Supabase Edge Function `mark-writing` calls Claude with a PSLE-style rubric.
  - SW: Task Fulfilment /6 + Language & Organisation /8.
  - Composition: Content /18 + Language & Organisation /18.
  - Gives marks, bands, comments, strengths, fixes, corrections, an improved paragraph.
- **Offline estimate** (backup): rules in the browser (keywords, spelling from `wordlist.js`, paragraphs, speech, tense, repeated starts). Labelled "Estimate (offline marker)". It is rougher and never gives top marks.
- Used when: not signed in, no internet, daily limit reached, function not deployed, or any error.
- Parent button "change marks" still works (manual override, saved as `by:'parent'`).
- Saved records show `by:'ai'`, `'est'` or `'parent'`.

### Files
- `index.html` – the hub (v2.7)
- `wordlist.js` – word list for the offline spell-check (built from the hub's own English text)
- `supabase/functions/mark-writing/index.ts` – the Edge Function (paste into Supabase; not used by GitHub Pages)
- `supabase_marking.sql` – usage counter table + limit function (run once)

### Safety and cost
- The Anthropic key lives only in Supabase Secrets. It is never in GitHub or the browser.
- Only signed-in users can call the function (login token is checked).
- Limits: `DAILY_LIMIT` per child per day (default 20) and `GLOBAL_LIMIT` for everyone (default 200). Change them in Supabase Secrets.
- Essay capped at 5000 characters, reply capped at 1400 tokens.
- Logs: Supabase > Edge Functions > mark-writing > Logs (user id prefix and task type only, never the essay).
- Set a monthly spend limit in the Anthropic console as a second guard.
- Vendor exit: only `index.ts` talks to Anthropic. Swap the URL and model there to change provider. The offline marker keeps working regardless.
- Marks are an approximation of SEAB bands, not an official score.
