import { Construction } from "lucide-react";

type PlaceholderPanelProps = {
  title: string;
  message?: string;
};

export function PlaceholderPanel({
  title,
  message = "This section will be built in a future iteration. Data and actions are not wired up yet.",
}: PlaceholderPanelProps) {
  return (
    <div className="flex min-h-[280px] flex-col items-center justify-center rounded-xl border border-dashed border-slate-200 bg-white px-6 py-12 text-center">
      <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-full bg-indigo-50 text-indigo-600">
        <Construction className="h-6 w-6" aria-hidden />
      </div>
      <h2 className="text-base font-medium text-slate-900">{title}</h2>
      <p className="mt-2 max-w-md text-sm text-slate-500">{message}</p>
    </div>
  );
}
