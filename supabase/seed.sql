insert into auth.users
  (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at)
values
  ('11111111-1111-1111-1111-111111111111', '00000000-0000-0000-0000-000000000000',
   'authenticated', 'authenticated', 'alice@example.com',
   crypt('password123', gen_salt('bf')), now(), now(), now());

insert into auth.identities
  (id, user_id, provider_id, provider, identity_data, created_at, updated_at)
values
  (gen_random_uuid(), '11111111-1111-1111-1111-111111111111',
   '11111111-1111-1111-1111-111111111111', 'email',
   jsonb_build_object('sub', '11111111-1111-1111-1111-111111111111', 'email', 'alice@example.com'),
   now(), now());

insert into tasks (user_id, title) values
  ('11111111-1111-1111-1111-111111111111', 'Buy milk'),
  ('11111111-1111-1111-1111-111111111111', 'Renew passport');
