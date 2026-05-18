import { PageHeader } from "@/components/ui/page-header";
import { PlaceholderPanel } from "@/components/ui/placeholder-panel";
import type { NavItem } from "@/lib/navigation";

type PageSectionProps = {
  item: NavItem;
  placeholderTitle?: string;
  placeholderMessage?: string;
  children?: React.ReactNode;
};

export function PageSection({
  item,
  placeholderTitle,
  placeholderMessage,
  children,
}: PageSectionProps) {
  return (
    <div className="mx-auto max-w-6xl space-y-6">
      <PageHeader title={item.title} description={item.description} />
      {children ?? (
        <PlaceholderPanel
          title={placeholderTitle ?? `${item.title} coming soon`}
          message={placeholderMessage}
        />
      )}
    </div>
  );
}
