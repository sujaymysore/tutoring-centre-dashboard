import {
  BookOpen,
  CalendarDays,
  ClipboardCheck,
  CreditCard,
  GraduationCap,
  LayoutDashboard,
  MessageSquareText,
  Settings,
  UserSquare2,
  type LucideIcon,
} from "lucide-react";

export type NavItem = {
  title: string;
  href: string;
  icon: LucideIcon;
  description: string;
};

export const mainNavItems: NavItem[] = [
  {
    title: "Dashboard",
    href: "/dashboard",
    icon: LayoutDashboard,
    description: "Overview and key metrics",
  },
  {
    title: "Students",
    href: "/students",
    icon: GraduationCap,
    description: "Student profiles and enrolments",
  },
  {
    title: "Tutors",
    href: "/tutors",
    icon: UserSquare2,
    description: "Tutor roster and availability",
  },
  {
    title: "Classes",
    href: "/classes",
    icon: BookOpen,
    description: "Class groups and schedules",
  },
  {
    title: "Sessions",
    href: "/sessions",
    icon: CalendarDays,
    description: "Scheduled tutoring sessions",
  },
  {
    title: "Attendance",
    href: "/attendance",
    icon: ClipboardCheck,
    description: "Session attendance records",
  },
  {
    title: "Payments",
    href: "/payments",
    icon: CreditCard,
    description: "Invoices and payment tracking",
  },
  {
    title: "Parent Notes",
    href: "/parent-notes",
    icon: MessageSquareText,
    description: "Communications with parents",
  },
];

export const settingsNavItem: NavItem = {
  title: "Settings",
  href: "/settings",
  icon: Settings,
  description: "Centre configuration and preferences",
};

export const allNavItems = [...mainNavItems, settingsNavItem];

export function getNavItemByHref(href: string): NavItem | undefined {
  return allNavItems.find((item) => item.href === href);
}
