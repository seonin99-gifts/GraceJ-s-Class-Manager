-- Grace Class Manager v2.1: 리뷰노트 사진 저장소 설정
-- Supabase SQL Editor에서 전체 실행하세요.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'review-notes',
  'review-notes',
  false,
  10485760,
  array['image/jpeg','image/png','image/webp','image/heic','image/heif']
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;


drop policy if exists "Users can read own review photos" on storage.objects;
create policy "Users can read own review photos"
on storage.objects for select
to authenticated
using (
  bucket_id = 'review-notes'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Users can upload own review photos" on storage.objects;
create policy "Users can upload own review photos"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'review-notes'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Users can update own review photos" on storage.objects;
create policy "Users can update own review photos"
on storage.objects for update
to authenticated
using (
  bucket_id = 'review-notes'
  and (storage.foldername(name))[1] = auth.uid()::text
)
with check (
  bucket_id = 'review-notes'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Users can delete own review photos" on storage.objects;
create policy "Users can delete own review photos"
on storage.objects for delete
to authenticated
using (
  bucket_id = 'review-notes'
  and (storage.foldername(name))[1] = auth.uid()::text
);
