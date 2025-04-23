
import { createClient } from '@supabase/supabase-js';
import type { Database } from './database.types';

// Replace these with your actual Supabase URL and anon key
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL || '';
const supabaseKey = import.meta.env.VITE_SUPABASE_ANON_KEY || '';

// Check if we have valid values before creating the client
if (!supabaseUrl || !supabaseKey) {
  console.error(
    'Supabase URL or key is missing. Please set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY environment variables.'
  );
}

export const supabase = createClient<Database>(supabaseUrl, supabaseKey);
