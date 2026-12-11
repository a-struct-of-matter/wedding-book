import { createClient } from '@supabase/supabase-js';

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const key = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;

export const configured = Boolean(url && key && !url.includes('YOUR_PROJECT') && !key.includes('YOUR_SUPABASE'));
export const supabase = configured ? createClient(url!, key!) : null;
export type Memory = {
  id: string; author_name: string; message: string; photo_url: string | null;
  created_at: string; approved: boolean; featured?: boolean;
};
