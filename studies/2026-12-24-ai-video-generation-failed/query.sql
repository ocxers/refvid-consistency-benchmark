-- Study #2 (2026-12-24): the read behind data/outcomes.*, run read-only on RefVid's production Postgres.
-- :internal is the JSON list of our own team and test accounts' emails (not published); rows are then counted per
-- (provider, model, own) in the reading script, and each failed row's error is classified with classifyFailure.
-- Only those counts leave the database.

-- Live jobs
select g.provider, g.model, g.status::text as status, g.error,
       (lower(u.email) in (select jsonb_array_elements_text(:internal::text::jsonb))) as own,
       exists (select 1 from credits_ledger c where c.ref_id = g.id and c.reason = 'refund') as refunded,
       g.created_at::date::text as day, g.user_id, g.free, g.cost_credits
from generations g
join users u on u.id = g.user_id;

-- Jobs of deleted accounts (kept without any link to the person; no error text)
select provider, model, status::text as status, own, credits_refunded > 0 as refunded, created_at::date::text as day
from generation_usage;
