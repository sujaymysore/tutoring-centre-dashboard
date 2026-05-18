import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Tutors",
};

export default function TutorsPage() {
  return <PageSection item={getNavItemByHref("/tutors")!} />;
}
