-- تقويم متابعة الوثائق — إعداد جدول المزامنة في Supabase
-- الصق هذا الملف كاملًا في SQL Editor داخل مشروع Supabase ثم اضغط Run (مرة واحدة فقط).

create table if not exists public.doc_tracker_state (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.doc_tracker_state enable row level security;

grant select, insert, update on public.doc_tracker_state to anon;

drop policy if exists "doc_tracker_select" on public.doc_tracker_state;
drop policy if exists "doc_tracker_insert" on public.doc_tracker_state;
drop policy if exists "doc_tracker_update" on public.doc_tracker_state;

create policy "doc_tracker_select" on public.doc_tracker_state
  for select to anon using (true);

create policy "doc_tracker_insert" on public.doc_tracker_state
  for insert to anon with check (id = 'main');

create policy "doc_tracker_update" on public.doc_tracker_state
  for update to anon using (id = 'main') with check (id = 'main');

-- ملحوظة أمان: هذه السياسات تسمح لمن يملك رابط المشروع والمفتاح العام anon
-- بقراءة البيانات وتعديلها. لا تنشر الرابط والمفتاح، ولا ترفعهما إلى GitHub.
