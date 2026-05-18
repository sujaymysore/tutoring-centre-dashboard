import { createBrowserClient } from "@supabase/ssr";

/**
 * Browser Supabase client. Wire up after adding env vars in `.env.local`.
 * Not used by the UI yet — database integration comes in a later phase.
 */
export function createClient() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

  if (!url || !key) {
    throw new Error(
      "Missing Supabase env vars. Copy .env.local.example to .env.local and add your project credentials.",
    );
  }

  return createBrowserClient(url, key);
}
