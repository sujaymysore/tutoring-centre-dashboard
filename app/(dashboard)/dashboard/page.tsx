import {
  CalendarDays,
  ClipboardCheck,
  GraduationCap,
  UserSquare2,
} from "lucide-react";
import { StatCard } from "@/components/dashboard/stat-card";
import { PageSection } from "@/components/layout/page-section";
import { PlaceholderPanel } from "@/components/ui/placeholder-panel";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Dashboard",
};

const item = getNavItemByHref("/dashboard")!;

export default function DashboardPage() {
  return (
    <PageSection item={item}>
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatCard
          label="Active students"
          value="—"
          hint="Placeholder until Supabase is connected"
          icon={GraduationCap}
        />
        <StatCard
          label="Tutors on roster"
          value="—"
          hint="Placeholder until Supabase is connected"
          icon={UserSquare2}
        />
        <StatCard
          label="Sessions this week"
          value="—"
          hint="Placeholder until Supabase is connected"
          icon={CalendarDays}
        />
        <StatCard
          label="Attendance rate"
          value="—"
          hint="Placeholder until Supabase is connected"
          icon={ClipboardCheck}
        />
      </div>

      <div className="grid gap-4 lg:grid-cols-2">
        <PlaceholderPanel
          title="Recent activity"
          message="A timeline of enrolments, sessions, and payments will appear here."
        />
        <PlaceholderPanel
          title="Upcoming sessions"
          message="Today's and this week's scheduled sessions will be listed here."
        />
      </div>
    </PageSection>
  );
}
