import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Parent Notes",
};

export default function ParentNotesPage() {
  return <PageSection item={getNavItemByHref("/parent-notes")!} />;
}
