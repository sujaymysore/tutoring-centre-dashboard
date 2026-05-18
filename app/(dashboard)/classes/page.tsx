import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Classes",
};

export default function ClassesPage() {
  return <PageSection item={getNavItemByHref("/classes")!} />;
}
