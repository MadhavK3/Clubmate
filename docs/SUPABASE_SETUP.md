# Supabase Setup Guide

This project includes a Supabase configuration and initial PostgreSQL schema migration under `supabase/`.

## Prerequisites

- [Supabase CLI](https://supabase.com/docs/guides/cli) installed and authenticated (`supabase login`)
- A Supabase project (or Docker Desktop for local development)

## 1. Link Your Supabase Project

List your projects to find the project reference ID:

```powershell
supabase projects list
```

Link this repository to your project:

```powershell
supabase link --project-ref <your-project-ref>
```

## 2. Push the Database Schema

Apply the initial migration (`supabase/migrations/20261209000000_initial_schema.sql`) to your linked Supabase database:

```powershell
supabase db push
```

This creates the following tables:

- `users`
- `clubs`
- `club_members`
- `tasks`
- `events`
- `finance_records`
- `alumni_mentors`
- `alumni_connections`

## 3. Configure Backend Environment Variables

Copy `backend/env.template` to `backend/.env` and fill in your Supabase credentials from the Supabase Dashboard (Project Settings > API):

```powershell
Copy-Item backend/env.template backend/.env
```

Required variables:

- `SUPABASE_URL`
- `SUPABASE_KEY`
- `SUPABASE_JWT_SECRET`
- `GEMINI_API_KEY`

## 4. Local Development (Optional, Requires Docker)

If Docker Desktop is running, you can start a local Supabase stack:

```powershell
supabase start
```
