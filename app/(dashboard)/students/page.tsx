import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Students",
};

export default function StudentsPage() {
  return <PageSection item={getNavItemByHref("/students")!} />;
}
