# Tutoring Centre Operations Dashboard

A full stack admin dashboard for managing day-to-day operations at a tutoring centre — students, tutors, classes, sessions, attendance, payments, and parent communications.

Built as a portfolio project to demonstrate modern web development practices, with features delivered incrementally rather than as a single large release.

---

## Overview

The **Tutoring Centre Operations Dashboard** is an internal web application designed for centre staff. It brings operational information into one place instead of relying on spreadsheets, messaging apps, and disconnected notes.

The project is under active development. The current codebase includes a responsive dashboard shell, sidebar navigation, and placeholder pages for each major area of the centre. Database integration, authentication, and business logic will be added in later phases.

---

## Problem Statement

Small and mid-sized tutoring centres often track critical information across multiple tools:

- Student and enrolment details in spreadsheets
- Session schedules in calendars or paper diaries
- Attendance recorded manually after each class
- Payment follow-up tracked informally
- Parent notes scattered across email and chat

This makes it difficult to get a clear picture of what is happening today, who needs follow-up, and whether records are complete and consistent.

---

## Why I Built This

I wanted a realistic full stack project that reflects how software is actually built: scoped phases, a clear domain model, and a UI that staff would use daily.

A tutoring centre operations dashboard is a strong learning vehicle because it involves:

- Relational data (students, tutors, classes, sessions)
- Role-based access for internal staff
- CRUD workflows and list/detail views
- Reporting-style summaries on a home dashboard

It also maps well to early-career roles where you ship usable features incrementally rather than delivering everything at once.

---

## Core Features

The following is **implemented in the current codebase**:

| Area | Status |
|------|--------|
| **Dashboard shell** | Responsive layout with sidebar navigation and mobile menu |
| **Navigation** | Routes for Dashboard, Students, Tutors, Classes, Sessions, Attendance, Payments, Parent Notes, and Settings |
| **Dashboard home** | Placeholder stat cards and panels (no live data yet) |
| **Section pages** | Placeholder content for each operational area |
| **Supabase setup (scaffold)** | Browser and server client helpers prepared; not connected to a database |

There is **no live data**, **no authentication**, and **no CRUD operations** yet.

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | [Next.js](https://nextjs.org) (App Router) |
| UI | [React](https://react.dev), [TypeScript](https://www.typescriptlang.org) |
| Styling | [Tailwind CSS](https://tailwindcss.com) |
| Icons | [Lucide React](https://lucide.dev) |
| Backend / database | [Supabase](https://supabase.com) (PostgreSQL) — planned |
| Auth | Supabase Auth — planned |
| Deployment | [Vercel](https://vercel.com) — planned |

---

## Current Project Status

**Phase 1 — UI shell (complete)**

- Project scaffolding with Next.js, TypeScript, and Tailwind CSS
- Dashboard layout and sidebar navigation
- Placeholder pages for all major sections
- Supabase client utilities and `.env.local.example` (credentials not required to run the UI)

**Not started yet**

- PostgreSQL schema and migrations
- Supabase connection and data fetching
- Authentication and protected routes
- CRUD for students, tutors, classes, sessions, and related records
- Production deployment

---

## Planned Features

Features below are **planned** and not yet built:

- **Students** — profiles, enrolments, and contact details
- **Tutors** — roster, subjects, and availability
- **Classes** — class groups linked to students and tutors
- **Sessions** — scheduled tutoring sessions with date, time, and room
- **Attendance** — mark and review attendance per session
- **Payments** — payment status and follow-up tracking (not a full payment gateway)
- **Parent notes** — internal notes and communication history with parents/guardians
- **Settings** — centre configuration and user preferences
- **Authentication** — staff login with role-based access
- **Dashboard metrics** — live summaries (active students, sessions this week, attendance rate, etc.)
- **Deployment** — hosted on Vercel with environment-based configuration

---

## What I Am Learning

Through this project I am practising:

- Structuring a Next.js App Router application with route groups and reusable layout components
- Building a responsive admin UI with Tailwind CSS
- Designing a relational data model for a real-world operations domain
- Integrating Supabase (PostgreSQL, Row Level Security, and SSR-compatible clients)
- Implementing authentication and authorisation for internal staff
- Shipping features in phases with honest documentation of progress

---

## How to Run Locally

### Prerequisites

- [Node.js](https://nodejs.org) 20 or later
- npm (included with Node.js)

A Supabase project is **not required** to run the UI shell. Environment variables are only needed once database integration begins.

### Setup

```bash
# Clone the repository
git clone <your-repo-url>
cd tutoring-centre-dashboard

# Install dependencies
npm install

# Start the development server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser. The app redirects to `/dashboard`.

### Other commands

```bash
npm run build   # Production build
npm run start   # Run production build locally
npm run lint    # ESLint
```

### Environment variables (later phases)

When connecting Supabase, copy the example file and add your project credentials:

```bash
cp .env.local.example .env.local
```

```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
```

Do not commit `.env.local` to version control.

---

## Licence

This project is for portfolio and learning purposes. Update this section if you choose to add a licence.
