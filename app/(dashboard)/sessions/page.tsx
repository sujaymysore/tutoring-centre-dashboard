import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Sessions",
};

export default function SessionsPage() {
  return <PageSection item={getNavItemByHref("/sessions")!} />;
}
