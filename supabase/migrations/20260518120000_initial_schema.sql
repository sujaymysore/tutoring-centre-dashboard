-- Tutoring Centre Operations Dashboard — initial schema
-- RLS policies and seed data are intentionally omitted.

-- ---------------------------------------------------------------------------
-- Helpers
-- ---------------------------------------------------------------------------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

comment on function public.set_updated_at() is
  'Sets updated_at to the current timestamp on row update.';

-- ---------------------------------------------------------------------------
-- admin_profiles
-- ---------------------------------------------------------------------------

create table public.admin_profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text not null,
  role text not null default 'staff'
    constraint admin_profiles_role_check
    check (role in ('admin', 'staff')),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.admin_profiles is
  'Staff profile linked to Supabase Auth. One row per dashboard user.';

create trigger admin_profiles_set_updated_at
  before update on public.admin_profiles
  for each row
  execute function public.set_updated_at();

create index admin_profiles_role_idx on public.admin_profiles (role);
create index admin_profiles_is_active_idx on public.admin_profiles (is_active);

-- ---------------------------------------------------------------------------
-- students
-- ---------------------------------------------------------------------------

create table public.students (
  id uuid primary key default gen_random_uuid(),
  first_name text not null,
  last_name text not null,
  email text,
  phone text,
  school_year text,
  status text not null default 'active'
    constraint students_status_check
    check (status in ('active', 'inactive', 'on_hold')),
  parent_name text,
  parent_email text,
  parent_phone text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.students is
  'Learner records including parent/guardian contact details.';

create trigger students_set_updated_at
  before update on public.students
  for each row
  execute function public.set_updated_at();

create index students_status_idx on public.students (status);
create index students_last_name_first_name_idx on public.students (last_name, first_name);

-- ---------------------------------------------------------------------------
-- tutors
-- ---------------------------------------------------------------------------

create table public.tutors (
  id uuid primary key default gen_random_uuid(),
  first_name text not null,
  last_name text not null,
  email text,
  phone text,
  subjects text,
  status text not null default 'active'
    constraint tutors_status_check
    check (status in ('active', 'inactive')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.tutors is
  'Tutors who deliver classes. Login for tutors is out of scope for MVP.';

create trigger tutors_set_updated_at
  before update on public.tutors
  for each row
  execute function public.set_updated_at();

create index tutors_status_idx on public.tutors (status);
create index tutors_last_name_first_name_idx on public.tutors (last_name, first_name);

-- ---------------------------------------------------------------------------
-- classes
-- ---------------------------------------------------------------------------

create table public.classes (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  subject text not null,
  tutor_id uuid not null references public.tutors (id) on delete restrict,
  day_of_week smallint not null
    constraint classes_day_of_week_check
    check (day_of_week between 0 and 6),
  start_time time not null,
  end_time time not null,
  status text not null default 'active'
    constraint classes_status_check
    check (status in ('active', 'archived')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint classes_end_after_start_check
    check (end_time > start_time)
);

comment on table public.classes is
  'Recurring tutoring groups with a typical weekly schedule (0 = Sunday … 6 = Saturday).';

create trigger classes_set_updated_at
  before update on public.classes
  for each row
  execute function public.set_updated_at();

create index classes_tutor_id_idx on public.classes (tutor_id);
create index classes_status_idx on public.classes (status);
create index classes_day_of_week_idx on public.classes (day_of_week);

-- ---------------------------------------------------------------------------
-- class_enrollments
-- ---------------------------------------------------------------------------

create table public.class_enrollments (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  student_id uuid not null references public.students (id) on delete cascade,
  enrolled_at date not null default current_date,
  status text not null default 'active'
    constraint class_enrollments_status_check
    check (status in ('active', 'withdrawn')),
  created_at timestamptz not null default now(),
  constraint class_enrollments_class_student_unique unique (class_id, student_id)
);

comment on table public.class_enrollments is
  'Links students to the classes they attend.';

create index class_enrollments_class_id_idx on public.class_enrollments (class_id);
create index class_enrollments_student_id_idx on public.class_enrollments (student_id);
create index class_enrollments_status_idx on public.class_enrollments (status);

-- ---------------------------------------------------------------------------
-- sessions
-- ---------------------------------------------------------------------------

create table public.sessions (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  session_date date not null,
  start_time time,
  end_time time,
  status text not null default 'scheduled'
    constraint sessions_status_check
    check (status in ('scheduled', 'completed', 'cancelled')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint sessions_end_after_start_check
    check (
      start_time is null
      or end_time is null
      or end_time > start_time
    )
);

comment on table public.sessions is
  'A single dated occurrence of a class. Times are optional overrides of the class schedule.';

create trigger sessions_set_updated_at
  before update on public.sessions
  for each row
  execute function public.set_updated_at();

create index sessions_class_id_idx on public.sessions (class_id);
create index sessions_session_date_idx on public.sessions (session_date);
create index sessions_status_idx on public.sessions (status);
create index sessions_class_id_session_date_idx on public.sessions (class_id, session_date);

-- ---------------------------------------------------------------------------
-- attendance
-- ---------------------------------------------------------------------------

create table public.attendance (
  id uuid primary key default gen_random_uuid(),
  session_id uuid not null references public.sessions (id) on delete cascade,
  student_id uuid not null references public.students (id) on delete cascade,
  status text not null
    constraint attendance_status_check
    check (status in ('present', 'absent', 'late', 'excused')),
  notes text,
  marked_at timestamptz,
  marked_by uuid references public.admin_profiles (id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint attendance_session_student_unique unique (session_id, student_id)
);

comment on table public.attendance is
  'One attendance record per student per session.';

create trigger attendance_set_updated_at
  before update on public.attendance
  for each row
  execute function public.set_updated_at();

create index attendance_session_id_idx on public.attendance (session_id);
create index attendance_student_id_idx on public.attendance (student_id);
create index attendance_status_idx on public.attendance (status);
create index attendance_marked_by_idx on public.attendance (marked_by);

-- ---------------------------------------------------------------------------
-- payments
-- ---------------------------------------------------------------------------

create table public.payments (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students (id) on delete cascade,
  description text not null,
  amount numeric(10, 2) not null
    constraint payments_amount_non_negative_check
    check (amount >= 0),
  due_date date not null,
  paid_date date,
  status text not null default 'pending'
    constraint payments_status_check
    check (status in ('pending', 'paid', 'overdue', 'waived')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.payments is
  'Payment follow-up tracking per student. Not a payment gateway.';

create trigger payments_set_updated_at
  before update on public.payments
  for each row
  execute function public.set_updated_at();

create index payments_student_id_idx on public.payments (student_id);
create index payments_status_idx on public.payments (status);
create index payments_due_date_idx on public.payments (due_date);

-- ---------------------------------------------------------------------------
-- parent_notes
-- ---------------------------------------------------------------------------

create table public.parent_notes (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students (id) on delete cascade,
  content text not null,
  created_by uuid references public.admin_profiles (id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.parent_notes is
  'Internal log of notes and communications about a student''s parent or guardian.';

create trigger parent_notes_set_updated_at
  before update on public.parent_notes
  for each row
  execute function public.set_updated_at();

create index parent_notes_student_id_idx on public.parent_notes (student_id);
create index parent_notes_created_by_idx on public.parent_notes (created_by);
create index parent_notes_created_at_idx on public.parent_notes (created_at desc);
