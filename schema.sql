-- Supabase table for storing summarized news articles
create table articles (
  id bigint generated always as identity primary key,
  title text not null,
  summary text,
  full_content text,
  source text,
  url text unique,
  published_at timestamptz,
  created_at timestamptz default now()
);

alter table articles enable row level security;

-- Allow public read access (used by the front-end)
create policy "public read" on articles
  for select using (true);
