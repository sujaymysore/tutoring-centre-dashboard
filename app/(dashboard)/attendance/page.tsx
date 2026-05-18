import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Attendance",
};

export default function AttendancePage() {
  return <PageSection item={getNavItemByHref("/attendance")!} />;
}
