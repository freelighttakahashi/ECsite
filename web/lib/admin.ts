import { redirect } from "next/navigation";
import { createSSRServerClient } from "@/lib/supabase/ssr";

export async function requireAdmin() {
  const supabase = await createSSRServerClient();
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) redirect("/admin/login");

  const { data: profile } = await supabase
    .from("profiles")
    .select("user_id, role, display_name")
    .eq("user_id", user.id)
    .maybeSingle();

  if (!profile) {
    redirect("/admin/login?error=unauthorized");
  }

  return { supabase, user, profile };
}
