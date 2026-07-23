# DEVIL 8-Pass Adversarial Debug Workflow

Freddy invokes this workflow automatically on `/debug` command.

## PASS 1: Data Flow Trace
Starting from the bug symptom, trace BACKWARD:
1. What DOM element shows the wrong state?
2. Which component renders it? (`src/components/` or `src/pages/`)
3. Which hook supplies its data? (`src/hooks/useXxx.ts`)
4. Which query key does that hook use? (`src/queries/keys/`)
5. Which Supabase table/view does the query read? (`.from('xxx')`)
6. Are there realtime subscriptions? (`src/realtime/`)

**Checkpoint**: Write the complete chain as a single line.

## PASS 2: Race Conditions
- Any `useEffect` with async work + no cleanup?
- Any `setState` after unmount?
- Realtime `on('INSERT')` without dedup by `id`?
- Multiple queries invalidating each other in a loop?
- `Promise.all` where order matters?

## PASS 3: RLS / Auth Boundaries
- Is the query run client-side (respects RLS) or via edge function (bypasses with service_role)?
- Does the user's role have SELECT/UPDATE on this table?
- Check `supabase/migrations/*_rls.sql` for policies
- Silent RLS fails return empty array, not error

## PASS 4: Null Chains / Error Boundaries
- Any `.map()` on possibly-undefined?
- Any `.profile.name` without `?.`?
- Does the component have an ErrorBoundary ancestor?
- Loading/empty/error states covered?

## PASS 5: Schema Drift
- Diff `src/types/supabase.ts` against actual Supabase schema
- Run `npm run supabase:types` and check git diff
- Any field renamed or dropped in a recent migration?

## PASS 6: Cache Invalidation
- After mutation, is `queryClient.invalidateQueries` called?
- Key must match the factory: `driverKeys.detail(id)` not `['drivers', id]`
- `setQueryData` bypasses refetch — often a bug source (G3)
- Realtime events should also invalidate

## PASS 7: UI State / Events
- `onClick={fn()}` vs `onClick={fn}` — common slip
- Form `onSubmit` without `preventDefault`?
- Select/Radio controlled vs uncontrolled mismatch?
- Modal z-index / portal leaks?

## PASS 8: Regression vs 24 Gotchas
Match bug symptom keywords against G1-G24 in SKILL.md:
- If symptom matches, apply known-good fix pattern directly
- If no match, add new gotcha entry after fix (G25+)

---

## HYPOTHESIS FORMAT

```
HYPOTHESIS #1 (primary, p=0.7):
  Root cause: <specific mechanism>
  Evidence: <file:line, log, type mismatch>
  Test: <smallest change that proves/disproves>

HYPOTHESIS #2 (backup, p=0.2):
  Root cause: ...

HYPOTHESIS #3 (backup, p=0.1):
  Root cause: ...
```

Only implement fix for #1. If #1 disproven, move to #2 — never stack fixes.

---

## RED FLAGS — STOP AND DISCUSS

- Attempt #4+ on same bug
- "Quick fix for now" temptation
- Don't fully understand why fix works
- Adding `try/catch` with empty handler to silence
- Commenting out the failing assertion

If any red flag: STOP. Report analysis. Ask user before proceeding.
