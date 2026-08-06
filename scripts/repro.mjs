import { createClient } from '@supabase/supabase-js';

const url = process.env.SUPABASE_URL ?? 'http://127.0.0.1:54321';
const anonKey = process.env.SUPABASE_ANON_KEY;

if (!anonKey) {
  console.error('set SUPABASE_ANON_KEY (see `supabase status`)');
  process.exit(1);
}

const supabase = createClient(url, anonKey);

const { error: signInError } = await supabase.auth.signInWithPassword({
  email: 'alice@example.com',
  password: 'password123',
});

if (signInError) {
  console.error('sign-in failed:', signInError.message);
  process.exit(1);
}

const { data: before } = await supabase.from('tasks').select('id,title,is_done');
console.log('before:', before);

const target = before?.[0];

const { data: updated, error } = await supabase
  .from('tasks')
  .update({ is_done: true })
  .eq('id', target.id)
  .select();

console.log('update error:', error);
console.log('update returned:', updated);

const { data: after } = await supabase.from('tasks').select('id,title,is_done');
console.log('after:', after);
