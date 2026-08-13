-- ============================================================
-- 宝宝辅食台 · 家人共享数据表
-- 用途：三位家人共用同一份「排敏库 + 宝宝生日 + 自定义食物」
-- 在 Supabase 后台 → SQL Editor 粘贴本文件，点击 Run 执行
-- ============================================================

-- 1) 共享状态表：以 family_code 为主键（即"家庭码"）
create table if not exists family_state (
  family_code text primary key,
  data         jsonb not null default '{"tested":[],"custom":[],"birthday":""}'::jsonb,
  updated_at   timestamptz not null default now(),
  updated_by   text
);

-- 2) 权限模型：本应用用"家庭码"作为共享钥匙，anon key 是公开密钥。
--    关闭行级安全（RLS）后，任何持 anon key 者均可按 family_code 读写——
--    这等价于"知道家庭码就能读写这家人数据"。请使用难猜的家庭码，
--    并只发给家人；若担心，可随时在 Supabase 后台重建表或更换家庭码。
alter table family_state disable row level security;

-- （可选）若你希望更严格，可改用下行启用 RLS 并仅允许 anon 按 family_code 操作：
-- alter table family_state enable row level security;
-- create policy "anon_family_rw" on family_state for all to anon
--   using (true) with check (true);
