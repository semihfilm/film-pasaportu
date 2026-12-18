-- Film Pasaportu veritabanı
-- Supabase > SQL Editor > New query > bunu yapıştır > Run

create table if not exists films (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tmdb_id     integer,
  title       text not null,
  original    text,
  year        integer,
  country     text,          -- ana yapım ülkesi (ISO kodu, ör. KR)
  genres      text[] default '{}',
  director    text,
  runtime     integer,       -- dakika
  plot        text,
  poster      text,          -- TMDB poster yolu, ör. /abc123.jpg
  rating      integer check (rating between 0 and 5),
  watched     date default current_date,
  with_whom   text,
  note        text,
  created_at  timestamptz default now()
);

create table if not exists watchlist (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tmdb_id     integer,
  title       text not null,
  year        integer,
  poster      text,
  created_at  timestamptz default now()
);

-- Girişli kullanıcı tablolara API'den ulaşabilsin (girişsiz kimse ulaşamaz)
grant select, insert, update, delete on films, watchlist to authenticated;
revoke all on films, watchlist from anon;

-- Herkes sadece kendi kayıtlarını görebilir ve değiştirebilir
alter table films     enable row level security;
alter table watchlist enable row level security;

drop policy if exists "kendi filmlerim" on films;
create policy "kendi filmlerim" on films
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "kendi listem" on watchlist;
create policy "kendi listem" on watchlist
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
