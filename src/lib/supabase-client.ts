
import { createClient } from '@supabase/supabase-js';
import { Database } from '@/types/database';

// Directly using the Supabase credentials
const supabaseUrl = 'https://gtzcjxzllsrtaieopsgc.supabase.co';
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd0emNqeHpsbHNydGFpZW9wc2djIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDU0MTExMzUsImV4cCI6MjA2MDk4NzEzNX0.JNzTxTkIGWYy8WIwf1DuupBgCil9HzMKLR89AHZp108';

export const supabase = createClient<Database>(supabaseUrl, supabaseKey, {
  auth: {
    autoRefreshToken: true,
    persistSession: true,
    detectSessionInUrl: true,
  }
});
