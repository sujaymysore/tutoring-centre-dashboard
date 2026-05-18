import { PageSection } from "@/components/layout/page-section";
import { getNavItemByHref } from "@/lib/navigation";

export const metadata = {
  title: "Settings",
};

export default function SettingsPage() {
  return (
    <PageSection
      item={getNavItemByHref("/settings")!}
      placeholderTitle="Centre settings"
      placeholderMessage="Branding, notification preferences, and role management will be configured here."
    />
  );
}
