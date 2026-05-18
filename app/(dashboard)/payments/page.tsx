import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Payments",
};

export default function PaymentsPage() {
  return <PageSection item={getNavItemByHref("/payments")!} />;
}
