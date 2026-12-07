-- Run this ONCE in Supabase (SQL Editor) so Past-year paper results can be saved in the cloud.
-- It only widens the list of allowed progress keys. Nothing is deleted. Existing progress is not touched.
-- It already includes the Workbook key, so it is safe to run even if you ran the Workbook update before.
alter table public.progress drop constraint app_key_allowed;
alter table public.progress add constraint app_key_allowed check (app_key in (
  'p6_vocab_daily_v2','p6vc_v2','p6_grammar_daily_v2','gc6_v2','p6edit_v1',
  'p6_comprehension_cloze_v2','p6_comp_oe_v1','p6_synth_transform_v1','vt_p6_visual_v1','p6_hub_wb_v1','p6_hub_papers_v1'));
