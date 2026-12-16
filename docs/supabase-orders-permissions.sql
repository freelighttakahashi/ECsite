-- Repair missing table privileges for the existing order admin pages.
-- Run in the Supabase SQL Editor for the same project used by Cloudflare Pages.
-- RLS policies in supabase-schema.sql continue to limit rows to owner/staff.
grant select, update on table public.orders to authenticated;
