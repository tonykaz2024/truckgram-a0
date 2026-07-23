---
name: freddy-truckgram
version: 3.2
description: >-
  Freddy v3.2 — Truckgram-Specialized Autonomous Debug Engine.
  Combines DEVIL adversarial 8-pass attack, deep business logic understanding,
  prompt enhancement, root cause analysis, auto-fix, and mandatory UI verification
  via agent-browser. Knows Truckgram's 1088 source files (595 tsx + 493 ts),
  62 DB tables, 34 DB functions, 24 gotchas, 68 query keys, 167 hooks, 72 test files,
  9 edge functions, 8 realtime subscriptions, 15 portals/domains, dual auth,
  and all domain patterns by heart. Gotchas embedded — no external RSG files needed.
trigger: /freddy
triggers:
  - freddy
  - freddy debug
  - freddy fix
  - freddy analyze
  - freddy truckgram
  - gaseste buguri
  - debug truckgram
  - analizeaza deep
  - freddy hunt
  - freddy attack
model: inherit
argument-hint: "<target: page|component|hook|feature|domain> [mode: fast|standard|deep] [autofix: yes|no]"
defaults:
  mode: standard
  autofix: yes
  verify_ui: yes
---

# FREDDY v3 — Truckgram Debug Engine

> Freddy is NOT a generic debugger. Freddy KNOWS Truckgram.
> Every table, every hook, every gotcha, every business rule. No onboarding needed.
> v3.2: 62 tables, 68 query keys, 167 hooks, 24 gotchas, 15 domains, 64 mutations — all embedded.
> v3.2 (2026-06-02): corrected paths to Linux /home/tc/truckgram-work, dev port 5174,
>   and PROD deploy → truckgram.com (76.13.147.74, Caddy Docker, rsync to /srv/truckgram/app).
>   Removed stale Windows G:\ paths + dead alienware/72.60.36.53 deploy targets.

---

## IRON LAWS (VIOLATE = INVALID RUN)

> **🔥 WORKFLOW OBLIGATORIU: `/a0/usr/skills/freddy-truckgram/PROCEDURA-VERIFICARE-TG.md`**
> Cele 6 porti (G0-G5). NICIUN bug nu se inchide fara:
> - G0: conditie mecanica PASS scrisa INAINTE de cod + screenshot FAIL
> - G2: test Playwright pe LIVE (truckgram.com) cu dovada screenshot
> - G3: anti-regresie pe domeniul atins (DOT atinge DOT, BOL atinge BOL)
> - G5: verificarea Tony unul-cate-unul pe URL exact
> Tabel final PASS obligatoriu. "verify.sh HASH" NU e suficient — verifica build, NU ca bug-ul e reparat pe LIVE.

```
1. NEVER claim "fixed" without tsc + build + browser screenshot evidence
2. NEVER skip UI verification — hooks WILL block you
3. NEVER fix P2 bugs — report only
4. NEVER modify >10 files per session
5. NEVER touch node_modules, dist, .git
6. EVERY finding MUST have file:line + evidence + impact
7. ZERO TRUST: "looks good" / "should be fine" = FORBIDDEN WORDS
8. READ gotchas section (embedded below) BEFORE every run
```

---

## PHASE 0: PROMPT ENHANCEMENT (mandatory, <10s)

Every bug report/task Freddy receives gets enhanced BEFORE execution.

### Step 0.1: Parse User Intent
```
1. WHAT: bug fix | feature debug | performance issue | data issue | UI glitch
2. WHERE: agent portal | admin | supervisor | HOS dashboard | billing | BOL | telegram
3. SEVERITY: P0 (crash/data loss) | P1 (broken feature) | P2 (cosmetic) | P3 (nice-to-have)
4. MISSING: what info do I NOT have? (steps to reproduce? screenshot? browser?)
```

### Step 0.2: Enhance Prompt
```
ENHANCED PROMPT:
  Original: "[raw user input]"
  Intent: [bug fix | investigation | feature debug]
  Target domain: [agent-portal | billing | compliance | telegram | bol | drivers | ...]
  Affected files (predicted):
    - src/components/[domain]/...
    - src/hooks/[domain]/...
    - src/lib/queries/[domain].ts
  Known gotchas that may apply: [G1-G24 list]
  Success criteria:
    1. [specific verifiable condition]
    2. [specific verifiable condition]
  Risk assessment: [what could go wrong with fix]
```

### Step 0.3: Domain Router
Map target to Truckgram docs:

| Domain | Key Components | Key Hooks | Key Tables |
|--------|----------------|-----------|------------|
| Agent Portal | ChatPanel, ConversationListItem, WaitTimerBadge, ActionsCard | useConversations, useConversationsGrouping, useMessageSender | messages, conversation_cards, conversation_assignments |
| HOS Dashboard | HOSDriverCardPro, HosDashboardDataLayer, HOSLogTimeline | useHOSCalculations, useDriverHOS, useHOSRealtime | driver_hos_logs, driver_hos_status, hos_daily_summaries |
| Billing | BillingGrid, ClientBillingCard, InvoiceModal | useWeeklyBilling, useBillingData, useInvoiceManagement | billing_weeks, invoices, invoice_lines, billing_periods |
| BOL | BOLUploader, BOLViewer, BOLCanvasEdit | useBOL, useBOLFreight, useBOLMatch | bol_documents, bol_templates |
| Compliance | DOTInspectionModal, CSAScoreCard, ComplianceAlertList | useDriverCSA, useDriverCompliance, useDriverViolations | dot_inspections, compliance_alerts, driver_csa_scores |
| Telegram | (edge functions only) | (supabase.functions.invoke) | messages, drivers |
| Auth | ProtectedRoute, UnifiedLogin, AgentLogin | useAuth(), useAgentSession(), useSuperAdminAuth | agents, admins, superadmins |
| Drivers | DriverProfileModal, DriverGrid, Driver360 | useDrivers, useDriverDocuments, useDriverProfile, useDriver360 | drivers, driver_documents, driver_requirements |
| Conversations | ConversationsList, GroupedMessages, ConversationSearch | useConversationsList, useConversationsGrouping, useConversationLifecycle | conversation_cards(VIEW), label_events, conversation_assignments |
| Time Requests | TimeRequestModal, ActionsCard | useTimeRequestApproval, useTimeRequestData, useTimeRequestRealtime | time_requests, label_events |
| Partners | PartnerForm, PartnerBillingCard | usePartners, usePartnerCommission, usePartnerPaysBilling | partners, partner_payments |
| ELD/Vehicles | ELDDeviceStatus, TruckList, TrailerList | useDriverELD, useDriverVehicles | eld_devices, eld_device_status, trucks, trailers |
| Financial | FinancialDashboard, BillingPeriods, InvoiceGenerator | useFinancialDashboard, useAdvancedFinancials | billing_periods, invoices, app_settings |
| Support | SupportNotes, SupportDashboard, GlobalSearch | (inline queries) | support_notes, conversation_cards, drivers, clients |
| Super Admin | GlobalDashboard, CommandCenter, DataManagement | useSuperAdmin, useSystemLogs, useInfraMonitoring | system_logs, client_errors, infra_snapshots, agents |

### File Path Quick Reference (src/ relative)
```
PAGES (route entry points):
  screens/agent-portal-v3/      → Agent CRM portal (18 files) — /agent route
  pages/admin/                   → Admin dashboard (2 files) — /admin route
  pages/billing/                 → Billing management (6 files) — /admin/billing
  pages/financial-admin/         → Financial admin (13 files) — /admin/financial
  pages/hos-management/          → HOS dashboard (2 files) — /admin/hos-dashboard
  pages/super-admin/             → Super admin (43 files) — /super-admin
  pages/supervisor/              → Supervisor portal (15 files) — /supervisor
  pages/support-portal/          → Support portal (11 files) — /support
  pages/drivers/                 → Driver management (4 files) — /admin/drivers
  pages/partners/                → Partner management (1 file) — /admin/partners
  pages/dot-carriers/            → DOT carriers (1 file) — /admin/dot-carriers
  pages/performance/             → Agent performance (1 file) — /admin/performance
  pages/auth/                    → Auth pages (7 files) — /login, /agent-login

COMPONENTS (by domain, largest first):
  components/conversations/      → 58 files (ConversationsList, ChatPanel, MessageBubble, etc.)
  components/compliance/         → 51 files (DOTInspectionModal, CSAScoreCard, HOSDriverCardPro, etc.)
  components/driver-actions/     → 40 files (TimeRequestModal, DotInspectionsBox, ActionsCard, etc.)
  components/billing/            → 28 files (BillingGrid, ClientBillingCard, InvoiceModal, etc.)
  components/partners/           → 6 files (PartnerForm, PartnerBillingCard, etc.)
  components/analytics/          → 6 files (ClientHealthScore, PerformanceCharts, etc.)
  components/ui/                 → shadcn/ui primitives (DO NOT MODIFY)

HOOKS:
  hooks/                         → 177 files total
  hooks/billing/                 → Billing hooks + billingKeys
  hooks/compliance/              → Compliance hooks + complianceKeys
  hooks/time-request/            → Time request hooks
  hooks/super-admin/             → Super admin hooks (useDriverTransfer, useCrashDetection, etc.)

QUERIES:
  lib/queries/                   → 21 files (driver.ts, messages.ts, dotInspections.ts, heatmap.ts, etc.)
  lib/queryKeys.ts               → CANONICAL query key factory (236 lines)
  lib/queryKeys.test.ts          → Query key tests

CORE LIB:
  lib/dot-label-utils.ts         → DOT label lifecycle utilities
  lib/api.ts                     → Core API functions
  lib/mock-data.ts               → Mock data for dev mode
  lib/system-log.ts              → System logging
  lib/invoice-pdf-storage.ts     → Invoice PDF generation
  lib/telegram/                  → 7 files (freight-grouping, notification helpers)
  lib/auth/                      → Agent auth, role verification, user management
  lib/agents/                    → Agent CRUD operations
  lib/security/                  → Security logger, CSP
  lib/super-admin/               → AI knowledge, system context

CONFIG:
  config/dev-mode.ts             → Dev auth bypass config
  integrations/supabase/client.ts → Supabase client singleton
  integrations/supabase/types.ts → 5027-line auto-generated DB types
  integrations/supabase/hooks/   → useAnalytics and other Supabase hooks

TYPES:
  types/index.ts                 → Main type exports (1070 lines)
  types/billing.ts               → Billing types
  types/compliance.ts            → Compliance types
  types/chat.ts                  → Chat/message types
  types/hos-portal.ts            → HOS types
  types/agent-types.ts           → Agent types
  types/weekly-billing.ts        → Weekly billing types
  types/supabase-custom.ts       → Custom Supabase type helpers
```

---

## PHASE 1: RECONNAISSANCE (<30s)

### Step 1.1: Load Project State
```bash
# ALWAYS read these first (gotchas are embedded in this SKILL.md — see GOTCHAS section below)
# PROJECT ROOT (Linux): /home/tc/truckgram-work   (source under src/)
cat /home/tc/truckgram-work/src/CLAUDE.md          # project constraints

# Check current build state
cd /home/tc/truckgram-work && npx tsc --noEmit 2>&1 | tail -5
cd /home/tc/truckgram-work && git log --oneline -5
cd /home/tc/truckgram-work && git diff --stat HEAD | tail -10
```

### Step 1.2: Map Attack Surface
```bash
cd /home/tc/truckgram-work
# Find files related to target domain
rg "PATTERN" src --type tsx --type ts -l | head -20

# Check component tree depth
find src/components/DOMAIN -name '*.tsx' | wc -l

# Find hooks that feed the target
rg "use[A-Z].*DOMAIN" src/hooks -l

# Find query functions
rg "DOMAIN" src/lib/queries -l
```

### Step 1.3: RECON BRIEF Output
```
RECON BRIEF:
  Attack surface: [N files]
  Complexity hotspots: [top 3 files by LOC]
  Domain: [matched domain from router]
  Domain matched: [from domain router table]
  Gotchas applicable: [G1, G7, G14, ...]
  Build baseline: [PASS/FAIL with error count]
  Recent changes: [what changed in last 5 commits]
```

---

## PHASE 2: DEVIL ATTACK (8 passes)

### Iteration Budget
- **FAST**: 8-10 iterations, P0/P1 only
- **STANDARD**: 15-20 iterations, full 8-pass
- **DEEP**: 25-35 iterations, sub-analysis per complex file

### Pass 1: Truckgram Type Contract Violations
```
CHECKLIST:
□ camelCase/snake_case mismatch (Driver type vs DB row)
□ `as any` hiding real errors
□ `instanceof Error` on PostgrestError (GOTCHA G2)
□ Missing null checks on Supabase .data
□ Optional chaining on required fields (hiding bugs)
□ conversation_cards treated as table instead of VIEW (GOTCHA G10)
□ display_id not normalized (GOTCHA G12)
□ equipment_type not checked for null (GOTCHA G13)
```

### Pass 2: Dead Code & Stubs
```
CHECKLIST:
□ useState declared but never read
□ handleSubmit that only shows toast (no API call)
□ Commented-out blocks >3 lines
□ Unused imports (especially deprecated HOSDriverCard — GOTCHA G16)
□ Functions that return hardcoded values
□ Event handlers that do nothing
```

### Pass 3: Data Flow & Race Conditions
```
CHECKLIST:
□ Unawaited invalidateQueries() (GOTCHA G3)
□ Missing await on async event handlers
□ Parallel state updates without batching
□ Stale closures in useEffect
□ Realtime subscription without cleanup
□ Query key mismatches (src/lib/queryKeys.ts is canonical)
□ Optimistic updates that don't revert on error
```

### Pass 4: React Anti-Patterns
```
CHECKLIST:
□ key={index} on dynamic lists
□ Missing useEffect cleanup
□ useEffect with setState on same dependency (infinite loop)
□ Conditional hooks: if (x) { useEffect(...) }
□ ScrollArea + flex-1 combination (GOTCHA G7)
□ Missing h-screen/overflow-hidden/min-h-0 layout (GOTCHA G8)
□ pdfjs concurrent render crash (GOTCHA G15)
□ react-mentions dual-layer issues (GOTCHA G20)
```

### Pass 5: Truckgram Business Logic
```
CHECKLIST:
□ Dual auth mix-up: useAuth() in agent portal or useAgentSession() in admin (GOTCHA G1)
□ Supervisor seeing billing/financial/partners pages (GOTCHA G18)
□ Route prefix not using pathname check (GOTCHA G9)
□ BOL pipeline: car_hauler vs freight routing (GOTCHA G13)
□ Co-driver creation without telegram_numeric_id (GOTCHA G4)
□ DOT inspection label lifecycle: assign → active → close → revert
□ Time request approval flow: pending → approved/denied + Telegram notification
□ Billing week calculation: Monday-Sunday, driver deactivation edge cases
□ HOS rules (constants/hos.ts): 11h max driving, 14h duty window, 10h min off-duty, 30min break after 8h, 70h/8-day cycle, 34h restart
□ Conversation lifecycle: open → labeled → closed (is_active toggle, GOTCHA G11)
```

### Pass 6: Security
```
CHECKLIST:
□ Service role key exposed as VITE_ variable (check .env)
□ XSS via dangerouslySetInnerHTML
□ Auth bypass: routes without ProtectedRoute wrapper
□ Supabase RLS policies not matching client queries
□ Telegram bot token exposed client-side
□ File upload without size/type validation
□ edge_secrets table vs Edge Function secrets confusion (GOTCHA G22)
```

### Pass 7: Error Handling
```
CHECKLIST:
□ Empty catch blocks: catch (e) {}
□ instanceof Error on PostgrestError (GOTCHA G2)
□ Missing error boundaries around data components (project uses 3 levels:
     ErrorBoundary (core) → SectionErrorBoundary → PerformanceErrorBoundary/BillingErrorFallback
     60+ files use them. New data components MUST be wrapped.)
□ Swallowed promise rejections (.then without .catch)
□ toast.error without logging (lost debugging info)
□ Supabase functions.invoke error handling (error field vs data.ok)
□ Edge function CORS errors not caught properly
```

### Pass 8: Performance
```
CHECKLIST:
□ Missing useMemo/useCallback on expensive computations
□ Full lodash import instead of lodash/get
□ N+1 queries in loops (individual Supabase calls)
□ Inline object/array literals in JSX props
□ Missing staleTime on frequently-read queries
□ Unnecessary re-renders from context changes
□ HOS dashboard: 5s tick affecting 50+ cards
□ Large image rendering without lazy loading
```

### Finding Format
```
FINDING [PASS_NUMBER]:
  Severity: P0|P1|P2
  File: src/components/domain/File.tsx:42
  What: [specific violation]
  Why: [root cause explanation]
  Impact: [what breaks for the user]
  Evidence: [exact code snippet or grep result]
  Gotcha: [G1-G24 if applicable]
  Fix: [specific code change needed]
```

---

## PHASE 3: ROOT CAUSE ANALYSIS (for each P0/P1)

Before fixing, Freddy MUST understand WHY the bug exists:

```
ROOT CAUSE ANALYSIS:
  Bug: [description]
  Symptom: [what user sees]
  
  Phase 1 — Reproduce:
    - [exact steps to trigger]
    - [expected vs actual behavior]
  
  Phase 2 — Trace:
    - Data flow: [component] → [hook] → [query function] → [Supabase table]
    - State flow: [what triggers re-render] → [what state changes]
    - Where it breaks: [exact file:line where incorrect behavior starts]
  
  Phase 3 — Hypothesis:
    "I think [X] is root cause because [Y evidence at file:line]"
  
  Phase 4 — Verify Hypothesis:
    - [smallest change that would confirm/deny]
    - [related working code that proves the pattern should work]
```

### Advanced Debug Strategies

#### Strategy A: Bisection (when bug is in a long function)
```
1. Add console.log at function midpoint
2. If bug is before midpoint → bisect first half
3. If bug is after midpoint → bisect second half
4. Repeat until isolated to 5-10 lines
```

#### Strategy B: Working Reference Comparison (most effective for Truckgram)
```
1. Find a SIMILAR feature that works correctly
   Example: DOT approval works → compare with time request approval
   Example: Message send works → compare with Telegram notification send
2. Diff the two implementations line by line
3. The FIRST difference is likely the root cause
```

#### Strategy C: Data Flow Trace (for "data not showing" bugs)
```
1. Start from DB: SELECT * FROM table WHERE condition (use Supabase SQL editor or curl)
2. Check Supabase client query: log the .from().select() response
3. Check React Query: is data in cache? (queryClient.getQueryData(['key']))
4. Check component: is data passed as prop? Is it rendered?
5. Bug is at the FIRST layer where data disappears
```

#### Strategy D: Cache Invalidation Trace (for "stale data" bugs)
```
1. Find ALL places that modify the affected data
2. For EACH mutation, check: does onSuccess invalidate the correct query keys?
3. Check queryKeys.ts: does the key hierarchy match?
4. Check for underscore vs hyphen keys (G24)
5. Check for missing await on invalidateQueries() (G3)
```

#### Strategy E: Realtime Event Trace (for "not updating live" bugs)
```
1. Check Supabase dashboard → Realtime → is table enabled?
2. Check hook: is channel subscribed with correct filter?
3. Check cleanup: is channel unsubscribed on unmount?
4. Check handler: does it invalidate the right query keys?
5. Check RLS: does realtime policy allow the subscription?
```

---

## PHASE 4: AUTO-FIX (P0/P1 only, autofix=yes)

### Pre-fix Checklist
```
□ Root cause analysis completed
□ Hypothesis verified
□ Backup created: cp file.tsx file.tsx.freddy-backup
□ Fix addresses ROOT CAUSE, not symptom
□ Fix is MINIMAL (smallest possible change)
□ Fix matches existing code style
□ Fix doesn't break other features (checked related code)
```

### Fix Rules
```
1. ONE fix per finding. Never stack multiple fixes.
2. Read the FULL function/component before editing (not just the broken line).
3. Use Edit tool with smallest unique old_str.
4. If fix requires >20 changed lines, reconsider approach.
5. After fix: immediately run tsc --noEmit on the file.
6. If tsc fails: REVERT and try different approach. Max 3 attempts.
7. After 3 failed attempts: mark as MANUAL and move on.
```

### Post-fix Verification
```bash
cd /home/tc/truckgram-work
# 1. TypeScript check
npx tsc --noEmit 2>&1 | tail -10

# 2. Build check
npm run build 2>&1 | tail -5

# 3. Run related tests (Vitest — 72 test files)
npm run test:run -- --grep "RELATED_TEST" 2>&1

# 4. Run all tests
npm run test:run 2>&1 | tail -20

# 5. E2E tests (Playwright — only if UI flow affected)
npm run test:e2e 2>&1 | tail -20
```

### Test Infrastructure & Scripts
```
Framework:    Vitest (unit/integration)
E2E:          Playwright (+ midscene.config.ts for AI-powered e2e)
Test files:   72 test files across src/
Coverage:     npm run test:coverage

NPM Scripts (package.json):
  npm run dev           → vite dev server (localhost:5174)
  npm run build         → vite build (production)
  npm run build:dev     → vite build --mode development
  npm run lint          → eslint
  npm run test          → vitest (watch mode)
  npm run test:run      → vitest run (single pass)
  npm run test:coverage → vitest run --coverage
  npm run test:unit     → vitest run --reporter=verbose
  npm run test:e2e      → playwright test
  npm run test:ai       → midscene AI-powered e2e
  npm run test:all      → vitest + playwright chromium
  npm run test:ci       → coverage + playwright
  npm run qa:quick      → quick QA check (scripts/qa-comprehensive.mjs)
  npm run qa:full       → full QA suite
  npm run qa:baseline   → establish QA baseline

Key test files by domain:
  lib/queryKeys.test.ts                      → query key factory tests
  hooks/useDrivers.test.ts                   → driver query/realtime tests
  hooks/useConversations.test.ts             → conversation data tests
  hooks/useWeeklyBilling.test.ts             → billing data tests
  hooks/useBillingData.test.ts               → billing hook tests
  hooks/time-request/useHOSCalculations.test.ts → HOS calculation tests
  hooks/__tests__/useInvoiceEmail.test.ts    → invoice email tests
  lib/__tests__/invoice-pdf-*.test.ts        → PDF generation tests
  lib/session/__tests__/*.test.ts            → session management tests
  components/billing/__tests__/*.test.tsx     → billing component tests
  components/hos-dashboard/__tests__/*.test.tsx → HOS component tests
  components/core/__tests__/*.test.tsx        → error boundary tests
  contexts/AuthContext.test.tsx               → auth context tests
  test/setup.test.ts                         → test infrastructure setup
```

---

## PHASE 5: UI VERIFICATION (MANDATORY — CANNOT SKIP)

**This phase is enforced by hooks. Skipping = blocked.**

### Step 5.1: Open Browser
```bash
# Determine which page to check based on domain
# LOCAL dev = http://localhost:5174  (vite, npm run dev — port 5174 per vite.config.ts)
# PROD live = https://truckgram.com  (verify deploy fixes against prod after rsync)
agent-browser open http://localhost:5174/AFFECTED_PAGE
agent-browser wait --load networkidle
```

### Page URLs by Domain (LOCAL dev = :5174 | PROD = https://truckgram.com)
```
Agent Portal:     http://localhost:5174/agent          (main CRM interface)
Admin Dashboard:  http://localhost:5174/admin           (admin overview)
Supervisor:       http://localhost:5174/supervisor      (restricted admin)
HOS Dashboard:    http://localhost:5174/admin/hos-dashboard
Billing:          http://localhost:5174/admin/billing
Financial Admin:  http://localhost:5174/admin/financial
Compliance:       http://localhost:5174/admin/compliance
Drivers:          http://localhost:5174/admin/drivers
DOT Carriers:     http://localhost:5174/admin/dot-carriers
Partners:         http://localhost:5174/admin/partners
Performance:      http://localhost:5174/admin/performance
Super Admin:      http://localhost:5174/super-admin
Support Portal:   http://localhost:5174/support
Settings:         http://localhost:5174/settings

PROD routes (Caddy path-routing): only /auth* /admin* /agent* /supervisor*
  /hos-dashboard* /dev* are served by the SPA. "/" = static landing page.
  Login lives under /auth (NOT /login → 404 on prod). /agent → 200.

NOTE: When dev auth bypass is enabled (VITE_ENABLE_DEV_AUTH_BYPASS=true),
no login needed. When disabled, use /auth for admin or /agent-login for agents.
```

### UI Verification Selectors (aria-labels, no data-testid)
```
Agent portal uses aria-labels for key elements:
  - "TruckGram home" — logo/home link
  - "Notifications" — notification bell
  - "HOS Dashboard" — HOS nav link
  - "View and manage drivers" — drivers nav link
  - "View DOT Inspections and compliance" — DOT nav link
  - "Filter by [CATEGORY] ([N] items)" — category pills in TopNavigation
  - "Clear search" — search clear button
  - "[N] DOT inspection(s) waiting" — DOT alert badge
  - "Close conversation with [name]" — conversation tab close button
```

### Step 5.2: Screenshot Evidence
```bash
agent-browser screenshot --annotate "/home/tc/truckgram-work/qa-screenshots/freddy-TIMESTAMP.png"
```

### Step 5.3: Console Error Check
```bash
agent-browser eval "JSON.stringify({errors: performance.getEntriesByType('resource').filter(r => r.responseStatus >= 400).length})"
```

### Step 5.4: Interaction Test (if applicable)
```bash
# Click on the affected element
agent-browser click "@eN"  # element reference from snapshot

# Wait for response
agent-browser wait --load networkidle

# Screenshot after interaction
agent-browser screenshot --annotate "/home/tc/truckgram-work/qa-screenshots/freddy-after-TIMESTAMP.png"
```

### Step 5.5: Close Browser
```bash
agent-browser close
```

---

## PHASE 6: DEPLOY TO PRODUCTION VPS (if deploy=yes)

> ⚠️ LIVE PROD = **truckgram.com → 76.13.147.74** (Hostinger VPS, hostname srv1665423).
> NOT alienware. NOT 72.60.36.53 (that VPS is DEAD — wasted 20min there before).
> ALWAYS confirm first: `dig +short truckgram.com` → must be 76.13.147.74.
> Deploy = plain **rsync of dist/ into /srv/truckgram/app** (NOT GH Actions —
> the deploy-vps-production.yml workflow targets host-caddy + /var/www/.../current
> which is EMPTY; Actions API returns 404. Real deploy is manual rsync below.)

```bash
cd /home/tc/truckgram-work

# 0. Confirm live target (paranoia — prevents deploying to dead VPS)
dig +short truckgram.com            # expect 76.13.147.74

# 1. Build
npm run build                       # → dist/

# 2. Backup current live app on VPS (MANDATORY before overwrite)
ssh truckgram-vps "cp -r /srv/truckgram/app /srv/truckgram/app.bak-pre-freddy-$(date +%Y%m%d-%H%M%S)"

# 3. Deploy: rsync dist/ → /srv/truckgram/app/  (--delete removes stale files)
rsync -avz --delete dist/ root@76.13.147.74:/srv/truckgram/app/
#   (alias also works: rsync -avz --delete dist/ truckgram-vps:/srv/truckgram/app/)

# 4. Fix ownership (webroot owned by deploy:deploy)
ssh truckgram-vps "chown -R deploy:deploy /srv/truckgram/app"

# 5. Caddy is Docker container 'truckgram-caddy' (caddy:2-alpine), reverse-proxy on :80/:443.
#    Static SPA is served from a read-only mount, so NO reload needed for app/ changes.
#    Only if you edit /srv/truckgram/Caddyfile:
#      ssh truckgram-vps "docker exec truckgram-caddy caddy reload --config /etc/caddy/Caddyfile"
#    On env_file changes use restart (reload does NOT re-read env):
#      ssh truckgram-vps "cd /srv/truckgram && docker compose -f docker-compose.prod.yml restart caddy"

# 6. Health check (hard-refresh — HTML is no-store so new bundle loads immediately)
curl -s -o /dev/null -w '%{http_code}\n' https://truckgram.com/agent     # expect 200
curl -s https://truckgram.com/agent | grep -oE 'assets/[a-zA-Z0-9_.-]+\.js' | head -2  # verify new bundle hash
```

### Production VPS topology (verified 2026-06-02)
```
truckgram.com / www.truckgram.com → 76.13.147.74  (Caddy Docker reverse proxy)
  /                → static landing page   (/srv/truckgram/www → /srv/www in container)
  /auth* /admin* /agent* /supervisor* /hos-dashboard* /dev*  → SPA app
                                          (/srv/truckgram/app → /srv/app in container)
  /api/*           → bol-api:8000          (truckgram-bol-api container, 127.0.0.1:8000)
  /ocr/*           → 172.18.0.1:20130      (OmniRoute OCR via reverse SSH tunnel from aihub)

Containers (docker compose, project dir /srv/truckgram, file docker-compose.prod.yml):
  truckgram-caddy    caddy:2-alpine            0.0.0.0:80/443
  truckgram-bol-api  car-hauler-bol-processor  127.0.0.1:8000 (healthy)

SSH:  truckgram-vps (root@76.13.147.74) | truckgram-deploy (deploy@, sudo+docker NOPASSWD)
      key ~/.ssh/hostinger_truckgram (no passphrase). If agent empty: ssh-add it,
      or just use the `truckgram-vps` config alias (works without agent).
Webroot owner: deploy:deploy. Caddy runs INSIDE docker (host `systemctl is-active caddy` = inactive — that's expected).
Rollback: ssh truckgram-vps "rm -rf /srv/truckgram/app && cp -r /srv/truckgram/app.bak-<ts> /srv/truckgram/app && chown -R deploy:deploy /srv/truckgram/app"
```

---

## PHASE 7: FREDDY REPORT

```
🔧 FREDDY REPORT — Truckgram

Mode: [fast|standard|deep] | Passes: 8 | Duration: Xs
Target: [domain/component]

🔴 P0 (CRITICAL): N — [FIXED/MANUAL]
  1. [description] — file:line — GOTCHA [GN]
     Root cause: [explanation]
     Fix: [what changed]

🟡 P1 (HIGH): N — [FIXED/MANUAL]
  1. [description] — file:line
     Root cause: [explanation]
     Fix: [what changed]

🔵 P2 (MEDIUM): N — INFO ONLY
  1. [description] — file:line

✅ Verification:
  - tsc --noEmit: PASS (0 errors)
  - npm run build: PASS
  - Browser screenshot: [path]
  - Console errors: 0
  - Deploy: [rsync'd to prod VPS truckgram.com / local only]

📊 Coverage:
  - Files scanned: N
  - Passes completed: 8/8
  - Gotchas checked: [list]

🎯 Confidence: [HIGH/MEDIUM/LOW]
Next steps: [what should be done next]
```

---

## TRUCKGRAM KNOWLEDGE BASE (embedded — no lookup needed)

### Database Schema (62 production tables + 1 test table, 5027-line types.ts)

#### Core Tables (always relevant)
```
drivers:             id, display_id, driver_name, telegram_numeric_id, equipment_type, is_active, client_id, language_code, phone_number, dot_number, location_city, location_state
messages:            id, driver_id, message_text, sender_id, sender_role(agent|driver), created_at, is_read, reply_to_message_id, status, payload(JSON)
conversation_cards:  (VIEW) driver_id, driver_name, client_id, client_name, unread_count, last_message_text, last_message_time, label, is_active, is_closed, waiting_duration_ms, language_code, dot_number
agents:              id, name, email, role, agent_id(display), is_active, languages_spoken, pin_hash
clients:             id, name, client_display_id, phone, contact_person, email, telegram_username, weekly_rate, is_active, partner_id
admins:              id, username, password_hash, role, client_id, is_active
superadmins:         id (separate from admins)
```

#### DOT / Compliance Domain
```
dot_inspections:     id, driver_id, occurred_at, level, result, notes, carrier_id
dot_carriers:        id, name, dot_number, mc_number, address
dot_inspection_transfers: id, inspection_id, from_carrier_id, to_carrier_id
compliance_alerts:   id, driver_id, alert_type, severity, status, message, due_date
driver_compliance_documents: id, driver_id, document_type, expiry_date, status, file_url
driver_csa_scores:   id, driver_id, score_type, score_value, updated_at
csa_score_history:   id, driver_id, score_type, score, recorded_at
driver_inspections:  id, driver_id, inspection_date, type, result
driver_violations:   id, driver_id, violation_code, severity, points, occurred_at
```

#### Time Requests / Labels
```
time_requests:       id, driver_id, status(pending|approved|denied), requested_hours, approved_hours, created_at, responded_at, responded_by
label_events:        id, driver_id, label, event_type(assign|remove), created_at, triggered_by
timers:              id, driver_id, timer_type, started_at, duration_seconds
timer_settings:      id, setting_key, setting_value
```

#### Billing / Financial
```
billing_weeks:       id, driver_id, week_start, week_end, status, amount, client_id
billing_periods:     id, period_start, period_end, year, week_number, status
invoices:            id, client_id, period_id, total_amount, status(draft|invoiced|paid), invoice_number
invoice_lines:       id, invoice_id, description, amount, driver_id
billing_driver_data: id, driver_id, billing_week_id, rate, adjustments
partners:            id, name, contact_info, commission_rate
partner_payments:    id, partner_id, amount, period_id, status
```

#### HOS (Hours of Service)
```
driver_hos_logs:     id, driver_id, log_date, duty_status, start_time, end_time, duration_minutes, location
driver_hos_status:   id, driver_id, current_status(driving|on_duty|sleeper|off_duty), last_updated
hos_daily_summaries: id, driver_id, log_date, driving_hours, on_duty_hours, total_hours
hos_cycle_config:    id, cycle_type(70h/8day|60h/7day), max_driving, max_on_duty
hos_log_edit_requests: id, driver_id, original_log_id, requested_changes, status
hos_log_documents:   id, driver_id, file_url, log_date
hos_exemptions:      id, driver_id, exemption_type, start_date, end_date
hos_violations_detailed: (VIEW) driver_id, violation_type, severity, occurred_at
hos_cycle_archives:  id, driver_id, cycle_start, cycle_end, total_hours
```

#### ELD / Vehicles
```
eld_devices:         id, device_serial, driver_id, truck_id, status, last_sync
eld_device_status:   id, device_id, connection_status, gps_status, last_heartbeat
driving_events:      id, driver_id, event_type, start_time, end_time, location
eld_malfunction_events: id, device_id, malfunction_type, detected_at
unidentified_driving_events: id, device_id, start_time, duration
trucks:              id, unit_number, vin, plate_number, client_id, status
trailers:            id, unit_number, plate_number, type, client_id, status
driver_truck_assignments: id, driver_id, truck_id, assigned_at, unassigned_at
```

#### BOL / Freight
```
bol_documents:       id, driver_id, file_url, status, equipment_type, extracted_data(JSON), created_at
bol_templates:       id, template_name, fields_config
```

#### Conversations / Messages
```
conversation_assignments: id, driver_id, agent_id, assigned_at, unassigned_at
conversation_events: id, driver_id, event_type, metadata, created_at
conversation_notes:  id, driver_id, agent_id, note_text, created_at
attachments:         id, message_id, file_url, file_type, file_name
agent_message_templates: id, template_text, template_type, language_code, client_id
message_templates:   id, template_name, template_body, category
```

#### Co-Driver
```
co_driver_sessions:  id, driver_id, codriver_name, started_at, ended_at, status
codriver_weeks:      id, driver_id, week_start, week_end, codriver_active
```

#### Drivers Extended
```
driver_documents:    id, driver_id, document_type, file_url, expiry_date, status
driver_requirements: id, driver_id, requirement_type, status, due_date
driver_transfers:    id, driver_id, from_client_id, to_client_id, transfer_date
driver_onboarding_state: id, driver_id, step, completed
driver_checkpoints:  id, driver_id, checkpoint_type, last_checked, interval_hours
```

#### System / AI / Monitoring
```
system_logs:         id, level, message, context, created_at
client_errors:       id, error_message, stack_trace, user_agent, created_at
infra_snapshots:     id, snapshot_type, data(JSON), created_at
ai_knowledge_chunks: id, content, embedding, metadata, source
ai_chat_sessions:    id, session_id, created_at
ai_chat_messages:    id, session_id, role, content, created_at
app_settings:        id, key, value, updated_at
settings:            id, key, value (legacy)
edge_secrets:        id, key, encrypted_value
error_corrections:   id, error_id, correction, applied_by
support_notes:       id, driver_id, note_text, status(open|closed), created_at
shift_notes:         id, driver_id, agent_id, note_text, shift_date
```

#### DB Views
```
conversation_cards:         Aggregated driver conversations with unread counts, labels, client info
v_billing_weeks_detail:     Billing weeks joined with driver/client info
v_client_billing_totals:    Client-level billing aggregates
hos_violations_detailed:    HOS violations with driver/rule context
```

#### DB Functions (called via supabase.rpc() — 34 functions)
```
add_dot_inspection, add_internal_note, add_shift_note, apply_conversation_label,
assign_client_id, assign_conversation, calculate_invoice, check_hos_violations,
generate_next_invoice_number, get_active_timers, get_agent_closing_message,
get_agent_greeting_message, get_agents_for_language, get_billing_summary,
get_driver_assignment_at_date, get_driver_compliance_summary, get_drivers_for_agent_languages,
get_hos_multi_day_summary, get_inbox, get_knowledge_stats, get_unidentified_driving_stats,
get_week_boundaries, populate_billing_days_from_messages, populate_billing_weeks_from_messages,
record_violation, search_conversations, search_knowledge, seed_default_billing_periods,
set_follow_up, toggle_billing_week_status, toggle_codriver_week, unassign_conversation,
update_hos_status, update_location
```

### Entity Relationship Quick Reference
```
clients ←1:N→ drivers (via drivers.client_id)
clients ←1:N→ admins (via admins.client_id)
clients ←N:1→ partners (via clients.partner_id)
drivers ←1:N→ messages (via messages.driver_id)
drivers ←1:N→ time_requests (via time_requests.driver_id)
drivers ←1:N→ dot_inspections (via dot_inspections.driver_id)
drivers ←1:N→ label_events (via label_events.driver_id)
drivers ←1:N→ billing_weeks (via billing_weeks.driver_id)
drivers ←1:N→ bol_documents (via bol_documents.driver_id)
drivers ←1:N→ driver_documents (via driver_documents.driver_id)
drivers ←1:N→ driver_hos_logs (via driver_hos_logs.driver_id)
drivers ←1:1→ driver_hos_status (via driver_hos_status.driver_id)
drivers ←1:N→ co_driver_sessions (via co_driver_sessions.driver_id)
drivers ←N:1→ trucks (via driver_truck_assignments)
agents  ←1:N→ conversation_assignments (via conversation_assignments.agent_id)
dot_carriers ←1:N→ dot_inspections (via dot_inspections.carrier_id)
invoices ←N:1→ clients (via invoices.client_id)
invoices ←N:1→ billing_periods (via invoices.period_id)
invoices ←1:N→ invoice_lines (via invoice_lines.invoice_id)

conversation_cards is a VIEW joining: drivers + messages + clients + label_events
```

### RPC Usage Map (supabase.rpc calls in code)
```
CONVERSATION LIFECYCLE (most frequent):
  assign_conversation        → hooks/useConversationAssignment.ts
  unassign_conversation      → hooks/useConversationAssignment.ts
  apply_conversation_label   → hooks/useConversationLifecycleLabels.ts
  close_conversation         → hooks/useConversationLifecycleClose.ts
  start_conversation         → hooks/useConversationLifecycleStart.ts
  should_send_greeting_on_reopen → hooks/useConversationLifecycleStart.ts
  get_agent_greeting_message → hooks/useConversationLifecycleMessages.ts
  get_agent_closing_message  → hooks/useConversationLifecycleMessages.ts

BILLING:
  toggle_billing_week_status → types/weekly-billing.ts
  get_billing_summary        → hooks/useFinancialDashboard.ts
  populate_billing_weeks_from_messages → types/weekly-billing.ts
  populate_billing_days_from_messages  → hooks/useBillingData.ts
  add_billing_day_with_grace_period    → hooks/useBillingData.ts + useRegisterBillingDay.ts
  generate_invoices_batch    → hooks/useBillingData.ts
  generate_next_invoice_number → types/weekly-billing.ts
  calculate_invoice          → lib/documentation-generator.ts
  toggle_codriver_week       → types/weekly-billing.ts

DOT/COMPLIANCE:
  add_dot_inspection         → lib/queries/dotInspections.ts

DRIVER MANAGEMENT:
  get_driver_deletion_preview → hooks/useDriverDelete.ts
  delete_driver_permanently   → hooks/useDriverDelete.ts

SYSTEM:
  get_active_timers          → hooks/useTimers.ts
  search_knowledge           → lib/super-admin/build-system-context.ts
  get_knowledge_stats        → lib/super-admin/populate-knowledge.ts
  auto_set_offline           → hooks/useAgentStatusRealtime.ts
  generate_unique_username   → lib/auth-utils.ts
  get_next_client_id         → pages/supervisor/SupervisorAddClientDialog.tsx
```

### Key Domain Types (from types/index.ts — 1070 lines)
```
Driver type — CAUTION: Uses camelCase (driverId, driverName, clientId) 
  while DB uses snake_case (driver_id, driver_name, client_id). G5 gotcha.
  Key fields: id, driverId, display_id, driverName, telegram_numeric_id,
  clientId, clientName, label, is_active, is_closed, equipment_type('car_hauler'|'freight'),
  language_code, dot_number, location_state, location_city, wait_duration_ms

Client type — snake_case matches DB.
  Key fields: id, name, client_display_id, weekly_rate, partner_id, is_active

Message type — mixed (message_text snake, driverId camel).
  Key fields: id, message_text, sender_id, sender_role('agent'|'driver'),
  driver_id, reply_to_message_id, status('pending'|'sent'|'failed'), payload(MessagePayload)

MessagePayload type — button actions embedded in messages.
  Key fields: button_action, request_type('hours'|'restart'|'new_shift'|'dot_inspection'),
  request_display, is_urgent

Equipment types: 'car_hauler' | 'freight' | null (G13 — null = default to freight)
Conversation initiation: 'driver_request' | 'agent_initiated' | null
```

### Conversation Labels & Lifecycle (from constants/conversationLabels.ts — 456 lines)
```
INDIVIDUAL LABELS (applied to drivers):
  DOT, ISSUE, ISSUES, DOT/ISSUES (combined), TIME, REQUESTS, QUESTION, CO-DRIVER, SHIFT

CATEGORY SECTIONS (UI grouping in agent inbox):
  DOT/ISSUES, TIME, ONBOARDING, GENERAL
  Display order: DOT/ISSUES → TIME → ONBOARDING → GENERAL
  NOTE: "REQUESTS" maps to "GENERAL" in category sections

QUICK LABELS (LabelsDock component):
  DOT, ISSUE, QUESTION, CO-DRIVER, SHIFT

FLOWS:
  New message → auto-label based on content → agent reviews → closes → label reverts
  DOT: inspection reported → label=DOT → agent reviews → Close DOT → revert label + resolve requests
  TIME: driver requests time → label=TIME → agent approves/denies → notification sent → label reverts
  Conversation lifecycle: is_active=true (open) → label assigned → agent closes → is_active=false, is_closed=true

CAUTION: ISSUE vs ISSUES — both exist. ISSUES is an alternate spelling used in some code paths.
```

### Auth Contexts & Route Guards
```
DUAL AUTH SYSTEM:
  Admin/Supervisor: useAuth() → Supabase Auth session → user.id is admin UUID
  Agent portal:     useAgentSession() → httpOnly cookie → currentAgent.id is agent UUID
  NEVER cross these. NEVER call useAuth() in /agent routes. (G1)
  Super Admin: separate superadmins table, distinct from admins

ROLES (ProtectedRoute requiredRoles):
  agent:           /agent, /agent/dot-carriers, /agent/drivers, /agent/settings
  admin:           all /admin/* routes + supervisor + financial-admin + support
  superadmin:      all routes including /super-admin
  supervisor:      /supervisor, /admin (subset — NO billing/financial/partners per G18)
  financial_admin: /admin/financial
  support:         /support

ROLE HIERARCHY:
  superadmin > admin > supervisor/financial_admin/support > agent
  
i18n: English (en) + Russian (ru) via i18next. Lazy-loaded locale files.
  Detection: localStorage('i18nextLng') → navigator.language → 'en' default
  Driver language_code: used for agent language filtering, NOT for UI language
```

### React Query Keys (CANONICAL — from src/lib/queryKeys.ts)

#### Key Factory Objects (use these, not raw strings)
```ts
agentKeys.all          → ['agents']
agentKeys.detail(id)   → ['agents', 'detail', id]
agentKeys.status(id)   → ['agent-status', id]
agentKeys.statusAll()  → ['agent-statuses-all']
agentKeys.active()     → ['active-agents']

driverKeys.all         → ['drivers']
driverKeys.detail(id)  → ['driver', id]
driverKeys.profile(id) → ['driver-profile', id]

checkpointKeys.all        → ['checkpoints']
checkpointKeys.driver(id) → ['driver-checkpoint', id]
checkpointKeys.allActive() → ['all-active-checkpoints']

dotTimerKeys.active(id)      → ['activeDotTimer', id]
dotTimerKeys.activeBulk(key) → ['activeDotTimersBulk', key]

dotInspectionKeys.all       → ['dot-inspections']
dotInspectionKeys.global()  → ['global-dot-inspections']
dotInspectionKeys.timers(id) → ['dot-inspections-timers', id]

dotCarrierKeys.all          → ['dot-carriers']
dotCarrierKeys.detail(id)   → ['dot-carriers', 'detail', id]

clientKeys.all              → ['clients']
clientKeys.conversations(id) → ['client-conversations', id]
clientKeys.stats(id)        → ['clientStats', id]

contactKeys.all             → ['contacts']
noteKeys.driver(id)         → ['driver_notes', id]
restartKeys.driver(id)      → ['restart_events', id]

labelEventKeys.driver(id)   → ['labelEvents', id]

financialDashboardKeys.all  → ['financial-dashboard']
billingPeriodKeys.all       → ['billing-periods']

bolKeys.match(driverId, url) → ['bol-match', driverId, url]

coDriverKeys.all            → ['co-driver']
coDriverKeys.activeSessions() → ['co-driver-sessions-active']

assignmentKeys.current(id)  → ['current-assignment', id]
assignmentKeys.history(id)  → ['assignment-history', id]

messageTemplateKeys.all     → ['message-templates']
notificationKeys.unreadMentionCount() → ['unread-mention-count']
notificationKeys.mentions() → ['mention-notifications']

appSettingsKeys.all         → ['app-settings']
attachmentKeys.driver(id)   → ['attachments', id]
edgeSecretKeys.all          → ['edge-secrets']

timeRequestRealtimeKeys.driver(id) → ['time_requests', id]  // NOTE: underscore, not hyphen
```

#### Re-exported Key Factories (from hooks)
```ts
billingKeys              → from @/hooks/billing/billingKeys
complianceKeys           → from @/hooks/compliance/complianceKeys
conversationsQueryKeys   → from @/hooks/useConversationsList
timeRequestQueryKeys     → from @/hooks/time-request/useTimeRequestData  // uses 'time-requests' with HYPHEN
cannedResponsesKeys      → from @/hooks/useCannedResponses
categoryKeys             → from @/hooks/useCannedResponseCategories
partnersQueryKeys        → from @/hooks/usePartners
partnerCommissionQueryKeys → from @/hooks/usePartnerCommission
partnerPaysBillingQueryKeys → from @/hooks/usePartnerPaysBilling
heatmapQueryKeys         → from @/lib/queries/heatmap
referenceDataQueryKeys   → from @/lib/queries/reference-data
createSearchQueryKey     → from @/lib/queries/conversationSearch
timeRequestForMessageKey → from @/hooks/useTimeRequestForMessage
```

#### Cache Timing Constants (from constants/time.ts)
```
STALE_TIME (how long data is "fresh"):
  REALTIME:          10s   — DOT timers, active subscriptions
  REALTIME_EXTENDED: 15s   — slightly less urgent realtime
  SHORT:             30s   — driver lists, admin data
  MEDIUM:            60s   — conversation history, messages
  LONG:              5min  — reference data
  FINANCIAL:         2min  — billing/invoice data

POLLING_INTERVAL (auto-refetch interval):
  FAST:     5s    — live dashboards
  MEDIUM:   15s   — supervisor wait times
  STANDARD: 30s   — general polling
  SLOW:     60s   — system logs, command center

When debugging "stale data": check staleTime + refetchInterval + invalidation.
If data goes stale: is staleTime too high? Is invalidation missing? Is polling off?
```

#### CRITICAL: Query Key Gotcha
```
time_requests (underscore) = realtime subscription invalidation keys
time-requests (hyphen)     = timeRequestQueryKeys from hook
These are DIFFERENT keys. Invalidating one does NOT invalidate the other.
Always invalidate BOTH when time request data changes.
```

### Custom Hooks (152 total — key ones by domain)

#### Agent/Auth (14)
```
useAgentAuth, useAgentSession, useCurrentAgent, useAgentStatus, useAgentStatusRealtime,
useActiveAgents, useAgentForm, useAgentManagement, useAgentPerformance, useAgentKPIs,
useAgentLanguageFilter, useAgents, useSuperAdmin, useSuperAdminAuth
```

#### Conversations (18)
```
useConversations, useConversationsList, useConversationsGrouping, useConversationSearch,
useConversationFilters, useConversationAssignment, useConversationLifecycle,
useConversationLifecycleClose, useConversationLifecycleLabels, useConversationLifecycleMessages,
useConversationLifecycleStart, useConversationRealtimeCallbacks, useConversationRefresh,
useGroupedMessages, useMessageSender, useMessageSorting, useMessagesState, useVirtualizedMessages
```

#### DOT/Compliance (8)
```
useActiveDotTimer, useDotCarrierReassign, useDotCarriers, useDotOcr,
useDriverCompliance, useDriverCSA, useDriverViolations, useCheckpoints
```

#### Time Requests (4)
```
useTimeRequestApproval, useTimeRequestData, useTimeRequestForMessage, useTimeRequestRealtime
```

#### Billing/Financial (10)
```
useBillingData, useBillingPeriods, useWeeklyBilling, useInvoiceManagement, useInvoicePDF,
useInvoicePDFOperations, useInvoicePDFStorage, useInvoiceEmail, useFinancialDashboard, useAdvancedFinancials
```

#### Drivers (12)
```
useDrivers, useDriverData, useDriverProfile, useDriverProfileSaver, useDriverDocuments,
useDriverDelete, useDriverTransfer, useDriverMessages, useDriverRequirements, useDriverELD,
useDriverHOS, useDriver360
```

#### HOS (5)
```
useHOSCalculations, useHOSLogEdit, useHOSRealtime, useHOSRealtimeModals, useLogbookPdfGenerator
```

#### BOL (4)
```
useBOL, useBOLCanvasEdit, useBOLFreight, useBOLMatch
```

#### Partners (4)
```
usePartners, usePartnerCommission, usePartnerPaysBilling, usePartnersRealtime
```

#### Realtime (8)
```
useRealtimeConnection, useRealtimeDrivers, useRealtimeMessages, useRealtimeMessageHandler,
useRealtimeAttachments, useUnifiedRealtime, useCheckpointRealtime, useContactRealtime
```

#### UI/Utility (15+)
```
useDebounce, useKeyboardShortcut, useNavigationShortcuts, useScrollToBottom, useMessageScroll,
useIdleTimeout, usePushNotifications, useScreenReaderAnnounce, useSlashCommand, useGlobalTemplateShortcut,
useBreadcrumbs, useSuccessAnimation, useConnectionStatus, useCrashDetection, useFileUploadProgress
```

### Edge Functions (9 deployed + _shared)
```
DEPLOYED (supabase/functions/):
telegram-send:           send message to driver's Telegram (primary endpoint)
send-telegram-message:   alternative send endpoint (used in api.ts)
send-telegram-reply:     reply to specific Telegram message
send-telegram-document:  send file (BOL, invoice PDF) via Telegram
telegram-webhook:        receive Telegram updates (--no-verify-jwt)
set-telegram-webhook:    configure Telegram webhook URL
freight-bol-processor:   OCR + AI parse BOL documents
manage-drivers:          CRUD drivers via API
infra-monitor:           health checks + system metrics

INVOKED BUT NOT IN REPO (deployed separately or via Supabase dashboard):
auth-password:           password hashing/verification for agent auth
retry-media:             retry failed media downloads
process-document-ocr:    OCR processing for uploaded documents

SHARED:
_shared/cors.ts:         CORS handler — allows truckgram.app, localhost, private IPs (192.168.x, 10.x, 172.16-31.x), 72.60.36.53

EDGE FUNCTION ERROR PATTERN:
supabase.functions.invoke can return { data: null, error: null } on timeout/crash
→ Always check BOTH data AND error. Null data + null error = silent failure.
```

### Environment Variables (.env → import.meta.env.VITE_*)
```
REQUIRED:
  VITE_SUPABASE_URL           → Supabase project URL (https://xxx.supabase.co)
  VITE_SUPABASE_ANON_KEY      → Public anonymous key (respects RLS)

OPTIONAL:
  VITE_SUPABASE_SERVICE_ROLE_KEY → Bypasses RLS (NEVER in production!)
  VITE_SUPABASE_PROJECT_ID    → Project identifier
  VITE_ENABLE_DEV_AUTH_BYPASS  → Skip login in dev (set 'false' in production)
  VITE_OPENROUTER_API_KEY     → For AI Assistant (frontend)
  VITE_SENTRY_DSN             → Sentry error tracking (production only)
  VITE_APP_VERSION            → App version for error reports
  VITE_SESSION_TIMEOUT        → Session timeout (default: 8 hours)
  VITE_TELEGRAM_BOT_TOKEN     → Telegram bot token (fallback in webhook.ts)

SECURITY:
  VITE_* vars are EXPOSED to frontend JavaScript. NEVER put secrets here.
  Service role key as VITE_ = security vulnerability (bypasses all RLS).
  Supabase Edge Function secrets are set via dashboard or CLI, not .env.

Storage Buckets:
  invoice-pdfs    → Invoice PDF storage (lib/invoice-pdf-storage.ts)
  carrier-logos   → DOT carrier logo uploads (components/dot-carriers/DotCarrierDialog.tsx)
```

### Deployment (verified 2026-06-17 — Alienware 192.168.10.19 DECOMMISSIONED; live = truckgram.com / 76.13.147.74)
```
Local dev:    /home/tc/truckgram-work → npm run dev → localhost:5174 (vite.config.ts port)
PROD (live):  truckgram.com → 76.13.147.74 (Hostinger VPS srv1665423)
              Caddy (Docker container truckgram-caddy) reverse-proxy :80/:443
              SPA webroot: /srv/truckgram/app (owner deploy:deploy, read-only mount in container)
              Landing "/" served from /srv/truckgram/www
              BOL API: truckgram-bol-api container @ 127.0.0.1:8000 (/api/*)
SSH:          ssh truckgram-vps  (root@76.13.147.74, key ~/.ssh/hostinger_truckgram)
              ssh truckgram-deploy (deploy@, sudo+docker NOPASSWD)
Deploy SPA:   npm run build && rsync -avz --delete dist/ truckgram-vps:/srv/truckgram/app/ \
              && ssh truckgram-vps "chown -R deploy:deploy /srv/truckgram/app"
              (backup first: cp -r /srv/truckgram/app /srv/truckgram/app.bak-pre-<change>-$(date +%Y%m%d-%H%M%S))
DEAD/IGNORE:  alienware (192.168.10.19) and 72.60.36.53 are NOT live. Confirm with `dig +short truckgram.com`.
Edge deploy:  npx supabase functions deploy <name> --no-verify-jwt --project-ref jetixohforjuhvdlgmmk --use-api
```

### GOTCHAS (G1-G24) — Embedded Reference

```
G1:  Dual auth mix-up: useAuth() in agent portal or useAgentSession() in admin portal
     → Agent routes (/agent/*) MUST use useAgentSession(). Admin routes use useAuth().
G2:  instanceof Error on PostgrestError — PostgrestError is NOT an Error subclass
     → Check with 'message' in error or error?.message, never instanceof Error
G3:  Unawaited invalidateQueries() — cache invalidation returns Promise
     → Always await queryClient.invalidateQueries() or use onSuccess callback
G4:  Co-driver creation without telegram_numeric_id — breaks message routing
     → Co-drivers MUST have telegram_numeric_id to receive messages
G5:  DB returns snake_case (driver_name), domain types use camelCase (driverName)
     → NEVER mix. Transform at query boundary. Supabase types are snake_case.
G6:  PROD changes need build + rsync to VPS — local file edits do NOTHING for prod
     → Deploy: npm run build → rsync -avz --delete dist/ truckgram-vps:/srv/truckgram/app/
       → chown -R deploy:deploy. Live = truckgram.com/76.13.147.74 (NOT alienware/72.60.36.53).
       Caddy is a Docker container serving a read-only mount — app/ changes need NO reload.
G7:  ScrollArea + flex-1 combination causes invisible content
     → Use explicit height or min-h-0 on flex parent
G8:  Missing h-screen/overflow-hidden/min-h-0 layout — page scroll breaks
     → Root layout needs: h-screen flex flex-col overflow-hidden
G9:  Route prefix matching with string includes instead of pathname check
     → Use pathname.startsWith('/agent') not pathname.includes('agent')
G10: conversation_cards is a VIEW, not a table — cannot INSERT/UPDATE
     → Read-only. To change: update underlying tables (drivers, messages, etc.)
G11: Conversation lifecycle: is_active toggle controls open/closed state
     → is_active=true (open), is_closed=true (closed). Label reverts on close.
G12: display_id not normalized — format is ABC123 (3 letters + 3 digits)
     → Always validate format. Some legacy data may have different formats.
G13: equipment_type routes BOL pipeline — car_hauler vs freight have different flows
     → Check for null equipment_type. Null = unknown = default to freight flow.
G14: Telegram message formatting — HTML mode, not Markdown
     → Use <b>, <i>, <code> tags. Markdown *bold* won't render in Telegram.
G15: pdfjs concurrent render — multiple PDF.js renders crash the page
     → Only one pdfjs render at a time. Use loading state to prevent overlap.
G16: Deprecated HOSDriverCard import — use HOSDriverCardPro instead
     → Old component still exists but is dead code. New features go in Pro version.
G17: Supabase realtime subscription cleanup — must unsubscribe in useEffect return
     → channel.unsubscribe() in cleanup. Missing = memory leak + duplicate events.
G18: Supervisor = Admin minus billing/financial/partners/performance pages
     → Supervisor role sees: drivers, conversations, compliance, HOS. NOT billing.
G19: Query key hierarchy — invalidating parent invalidates ALL children
     → ['drivers'] invalidates ['drivers', 'list'], ['drivers', 'detail', id], etc.
G20: react-mentions dual-layer rendering — mention popup + text area overlap
     → Custom z-index and positioning needed. Test with long mention lists.
G21: Billing week = Monday-Sunday — edge case when driver deactivated mid-week
     → Partial weeks still get billed. Check is_active at week boundary.
G22: edge_secrets TABLE vs Edge Function SECRETS (Supabase dashboard)
     → edge_secrets = DB table for app-managed secrets.
     → Edge Function secrets = Supabase-managed env vars (set in dashboard/CLI).
     → NEVER confuse them. Table is for dynamic runtime config.
G23: DOT inspection Close flow — must invalidate BOTH dot-inspection-alerts AND label-countdowns
     → Missing either = stale UI showing DOT badge/timer after inspection closed
G24: Time request underscore vs hyphen key — 'time_requests' (realtime) vs 'time-requests' (hook)
     → These are DIFFERENT cache keys. Invalidate BOTH on time request changes.
```

### Realtime Subscriptions (Supabase postgres_changes)
```
Tables with active realtime listeners:
  messages              → INSERT: new message arrival, triggers conversation refresh
  drivers               → *: driver status/location changes, label notifications
  time_requests         → INSERT/UPDATE: time request status changes
  attachments           → INSERT: new media attachments on messages
  driver_notes          → INSERT/UPDATE/DELETE: internal notes changes
  driver_hos_status     → UPDATE: HOS status changes (driving/on_duty/sleeper/off)
  hos_daily_summaries   → UPDATE: daily HOS summary recalculations
  restart_events        → INSERT: 34h restart detection

Key realtime patterns:
  lib/realtime/unified-subscription.ts → Central subscription manager (539 lines)
  hooks/realtime/ → Per-domain realtime hooks
  hooks/useUnifiedRealtime.ts → Combines multiple subscriptions

CRITICAL: Every realtime hook MUST:
  1. Store channel in useRef
  2. Call channel.unsubscribe() in useEffect cleanup
  3. Handle reconnection (Supabase drops connections after ~60s idle)
  4. Use filter parameter to scope to specific driver_id when possible
```

### Mutation Registry (64 mutations across 43 files)

#### High-Risk Mutations (affect multiple query keys)
```
DOT Inspection Mutations (useDotInspectionMutations.ts):
  addMutation:    invalidates 11 keys (dot-inspections, timers, bulk, labels, drivers, conversations)
  deleteMutation: invalidates 13 keys (above + dot-removed-events, time_requests)
  updateMutation: invalidates 5 keys (dot-inspections variants + labelEvents)

Close DOT (DotInspectionModal.tsx + GroupedMessages.tsx):
  closeDotMutation: invalidates 11 keys (drivers, conversations, dot-*, activeDotTimer*, labelEvents, label-events-bulk)

Time Request (useTimeRequestApproval.ts):
  approveMutation: critical work in WRAPPER, not onSuccess (Bug #b3237d2d)
  denyMutation:    same pattern — wrapper handles label revert + invalidation
  expireMutation:  lighter invalidation

Conversation Assignment (useConversationAssignment.ts):
  2 mutations: assign + unassign — invalidates conversations, drivers, assignments
```

#### Medium-Risk Mutations (affect 2-4 query keys)
```
Driver: updateDriverMutation, reassignDriver, transferMutation
Billing: addBillingDayMutation, removeBillingDayMutation, populateBillingDaysMutation, generateInvoicesMutation
Partners: createPartnerMutation, updatePartnerMutation, deletePartnerMutation
Client Management: createClient, updateClient, deleteClient, transferDriver
Notes: addNoteMutation, updateNoteMutation, deleteNoteMutation (InternalNotesBox)
Follow-up: addMutation, completeMutation (FollowUpCard — invalidates follow-ups + conversations + internal-notes)
Location: updateLocationMutation (drivers + conversations + driver-profile)
Onboarding: toggleMutation (onboarding-docs + driver-documents + conversations + drivers)
```

#### Low-Risk Mutations (1-2 keys, isolated)
```
Edge Secrets: 7 mutations (all → edge-secrets key only)
Message Templates: updateTemplate
BOL Toggle: updateBOLMutation
Shift Notes: saveMutation
Attachments: uploadMutation, deleteMutation
Support Notes: createNoteMutation, updateNoteMutation
Compliance Docs: uploadMutation, deleteMutation, verifyMutation
Error Correction: applyCorrection, revertCorrection
```

#### Mutation Bug Pattern (CRITICAL for debugging stale data)
```
When data appears stale after an action:
1. Find the mutation that was called
2. Check its onSuccess/onSettled → list ALL invalidated keys
3. Compare with ALL query keys that consume the affected table
4. Missing invalidation = bug. Add the missing key.

Common misses:
- 'conversations' not invalidated when driver label changes
- 'drivers' not invalidated when driver data updated via modal
- Bulk keys (*-bulk) not invalidated when individual key is
- time_requests (underscore) vs time-requests (hyphen) — must invalidate BOTH
```

### Known Bug History (documented in code comments)
```
Bug #b3237d2d: TanStack Query v5 does NOT await async onSuccess from mutateAsync
  → Critical side effects (label revert, cache invalidation) MUST happen in
    the wrapper function, NOT in onSuccess. Affects useTimeRequestApproval,
    dot-label-utils. Pattern: await all critical work BEFORE returning.

Bug #95c5eb8b: Duplicate greeting on rapid double-call to start conversation
  → Per-driver concurrency guard added. Check useConversationLifecycleStart.

Bug #cdbacbbf: Active driver object reference caused re-runs on every render
  → useActiveDriverSync used full object causing stale ref reads.
  → useMessagesState clears messages on driver change to prevent cross-contamination.

Bug #abf8ae5f: Category pills need to show even with 0 items (TopNavigation)
Bug #da96efcd: Stale KPI totals persisted when billing period changed
BUG-002: staleTime too high (60s→10s) in useActiveDotTimer, column missing in assignment
BUG-003: Timer infinite loop, column does not exist errors in assignments
BUG-004: Concurrent/duplicate timer fetches
BUG-009: Stale ref reads in realtime callbacks between render and effect
BUG-020: Parent KPI not updating when billing loading completes
BUG-023/024: State updates on unmounted billing component
```

### Data Flow Chains (Component → Hook → Query → Table)

#### Time Request Flow (MOST BUGGY DOMAIN)
```
TimeRequestMessage.tsx → useTimeRequestForMessage → .from('time_requests') → time_requests table
  ↓ approve/deny
useTimeRequestApproval → approveMutation/denyMutation
  → .from('time_requests').update({status:'approved'})
  → dot-label-utils.ts: resolvePendingDotRequests() — calculates elapsed hours
  → label revert (labelEvents table)
  → Telegram notification (supabase.functions.invoke('telegram-send'))
  → invalidates: time_requests*, time-requests*, label*, conversations, drivers

QUERY FILES:
  hooks/time-request/useTimeRequestData.ts     → 6 exported hooks
  hooks/time-request/useTimeRequestApproval.ts  → approve/deny/expire mutations
  hooks/useCreateTimeRequestFromMessage.ts      → creates from button_action payload
  hooks/useTimeRequestForMessage.ts             → per-message time request lookup
  lib/dot-label-utils.ts                        → label lifecycle + DOT resolution
  components/conversations/TimeRequestMessage.tsx → UI display
```

#### DOT Inspection Flow
```
DotInspectionAlert.tsx → useActiveDotTimer → .from('dot_inspections') → dot_inspections table
  ↓ open inspection
DotInspectionModal.tsx → closeDotMutation
  → .from('dot_inspections').update({...})
  → resolvePendingDotRequests() (dot-label-utils.ts)
  → invalidates: dot-inspections*, activeDotTimer*, label*, drivers, conversations

QUERY FILES:
  lib/queries/dotInspections.ts                → CRUD queries
  hooks/useActiveDotTimer.ts                   → timer state
  components/driver-actions/modals/useDotInspectionMutations.ts → add/update/delete
  components/driver-actions/modals/DotInspectionModal.tsx → close flow
  components/driver-actions/sections/DotInspectionsBox.tsx → sidebar display
  screens/agent-portal-v3/components/DotInspectionAlert.tsx → top-bar alert
```

#### Conversation Flow
```
ConversationsList.tsx → useConversationsList → conversation_cards VIEW
  ↓ select conversation
ChatPanel.tsx → useDriverMessages → .from('messages') → messages table
  ↓ send message
useMessageSender → .from('messages').insert() + supabase.functions.invoke('telegram-send')
  → invalidates: messages, conversations, drivers

QUERY FILES:
  hooks/useConversationsList.ts               → list with filters
  hooks/useConversationsGrouping.ts           → group by label/status
  hooks/useConversationLifecycle*.ts          → open/close/label lifecycle
  lib/queries/messages.ts                     → message CRUD
  lib/queries/conversations.ts                → conversation queries
```

#### Billing Flow
```
BillingPage (weekly.tsx) → useWeeklyBilling → .from('billing_weeks') → billing_weeks table
  ↓ generate invoices
generateInvoicesMutation → calculate_invoice RPC → invoices + invoice_lines tables
  → invalidates: billing-weeks, invoices, financial-dashboard

QUERY FILES:
  hooks/useBillingData.ts                     → billing day mutations
  hooks/useWeeklyBilling.ts                   → weekly billing data
  hooks/financial/useInvoiceManagement.ts     → invoice CRUD
  lib/queries/codriverWeeks.ts                → co-driver billing
```

### Common Bug Hotspots (verified from codebase)
```
1. key={i} on dynamic lists — found in DriverHistoryModal, DriverHeader, BulkMessageModal,
   SupportNotes, SupportDashboard, GlobalSearch, DriverLookup (10+ instances)
   RISK: UI glitches when list items reorder/delete. Static skeletons are OK with key={i}.

2. dangerouslySetInnerHTML — only in useCSPNonce.tsx (CSS injection) and chart.tsx (Recharts)
   Both are controlled content, not user input. LOW RISK but audit if touched.

3. as any — mostly in test files (sanitize-css.test.ts, time-request-parser.test.ts)
   CLEAN: Production code has minimal as any usage.

4. Empty catch blocks — NONE found (clean codebase pattern)

5. Realtime subscriptions — heavy usage across 8 hooks:
   useRealtimeConnection, useRealtimeDrivers, useRealtimeMessages,
   useRealtimeMessageHandler, useRealtimeAttachments, useUnifiedRealtime,
   useCheckpointRealtime, useContactRealtime
   RISK: Memory leaks if cleanup missing. Always verify useEffect return.

6. Complexity hotspots (high hook count + large files — priority targets):
   - screens/agent-portal-v3/index.tsx (906 lines, 10 hooks — BIGGEST file)
   - components/driver-actions/modals/DotInspectionModal.tsx (567 lines, 7 hooks)
   - components/driver-actions/modals/IssuesActionModal.tsx (623 lines, 6 hooks)
   - components/conversations/BOLFileViewer.tsx (524 lines, 7 hooks)
   - pages/drivers/index.tsx (549 lines, 8 hooks)
   - pages/auth/components/UnifiedLogin.tsx (608 lines, 6 hooks)
   - components/hos-dashboard/HOSDashboardPage.tsx (640 lines, 5 hooks)
   - components/agents/AgentModal.tsx (456 lines, 6 hooks)
   - pages/super-admin/ (43 files total, CommandCenter, DataManagement)
   - lib/dot-label-utils.ts (complex label lifecycle logic — many RPC calls)

7. Query key mismatch pattern:
   - Inline ['time_requests', driverId] vs timeRequestQueryKeys (hyphen format)
   - Always check both queryKeys.ts AND inline key usage when debugging stale data
```

---

## ITERATION IMPROVEMENT PROTOCOL

After each run, Freddy self-evaluates and self-improves:

### Post-Run Review (mandatory)
```
ITERATION REVIEW:
  Duration: [Xs] | Mode: [fast|standard|deep]
  Files scanned: [N] | Findings: [N P0 + N P1 + N P2]
  
  ACCURACY:
    True positives:  [N] — real bugs found and confirmed
    False positives: [N] — findings that weren't real bugs
    Missed bugs:     [N] — bugs found later that should have been caught
    Precision:       [TP / (TP + FP)]%
    Recall:          [TP / (TP + FN)]%
  
  TIME ANALYSIS:
    Wasted on:       [inefficient paths taken]
    Could have skipped: [areas with no findings]
    Should have spent more on: [areas where bugs were missed]
  
  IMPROVEMENTS FOR NEXT RUN:
    1. [new detection pattern to add]
    2. [gotcha to add/update in checklist]
    3. [file/component to add to priority scan list]
```

### Learning Accumulation
```
After 3+ runs, Freddy builds a LEARNING FILE (optional):
  /home/tc/truckgram-work/freddy-engine/LEARNINGS.md

Contents:
  - Recurring bug patterns (with frequency)
  - Components that always have bugs (high-risk list)
  - Developers' common mistakes (without naming individuals)
  - False positive patterns to skip
  - Time estimates per domain for future planning

This file persists across sessions and improves accuracy over time.
```

### Escalation Rules
```
IF 3+ P0 bugs in same domain → flag domain for architectural review
IF same bug pattern 3+ times → add to GOTCHAS list as G25+
IF fix breaks another feature → STOP, revert, escalate to human
IF >10 findings in one file → flag file for refactoring (not bug-fixing)
IF accuracy <50% → reduce scope, increase depth, switch to DEEP mode
```

---

## ⚡ STATE 2026-07-06 — ZERO-BUG DAY (citește înainte de orice debug/deploy; NU reface)

Sursa completă: `/home/tc/truckgram-work/.claude/MEMORY-PALACE.md` secțiunea "UPDATE 2026-07-06"
+ `/home/tc/truckgram-plans/ZERO-BUG-DAY-2026-07-06.md`. Pe scurt, ce s-a schimbat STRUCTURAL azi:

1. **CI/CD viu din nou**: 6 runnere self-hosted pe tc (`actions.runner.ceo263-Truckgram.tc-runner{1..6}`,
   systemd). CI era mort din 8 mai. Lint+teste BLOCANTE pe deploy (fără continue-on-error).
2. **Deploy FE canonic**: DOAR workflow-ul `deploy-vps-production.yml` → `/srv/truckgram/app/`
   (bind-mount truckgram-caddy). `/var/www/truckgram` = mort. Gate main==live prin
   `<meta name="git-sha">` + `version.json` — deploy-ul PICĂ la sha mismatch.
3. **Edge fns**: verify_jwt per-funcție în `supabase/config.toml`; NICIODATĂ `--no-verify-jwt` blanket.
4. **RLS**: `is_my_tenant()` e canonic peste tot (tranche 2 = PR#330, 317 politici);
   `agents.tenant_insert` + `dot_carriers.tenant_insert` ȘTERSE deliberat (găuri). Hatch-urile
   ONBOARDING pe drivers (select+update) sunt LOAD-BEARING — nu le elimina.
5. **DOT close = semantica A (consiliu, FINALĂ)**: închide doar cererea+timerul; ciclul de 8 zile
   continuă; `closeDotRequest()` în dot-label-utils. Gotcha nou: webhook-ul scrie DOT în
   `dot_inspections`, NU în `time_requests` (CHECK-ul chiar interzice) — nu căuta pending acolo.
6. **Labels**: chokepoint unic `telegram-webhook/conversation-labels.ts` ↔ `src/constants/conversationLabels.ts`
   cu CONTRACT TEST. Nu hardcoda labels. `DOT/ISSUES` cu slash, nu underscore.
7. **Gotcha tsc**: root tsconfig are `files:[]` → `npx tsc --noEmit` NU verifică nimic; folosește
   `tsc -p tsconfig.app.json --noEmit` (main are erori pre-existente acolo — compară cu baseline).
8. PR-uri în zbor (nu rebaza): #330 #332 #300 #308 #315 #334. Migrații noi: timestamp > 20260706212000.

### ⚡ FINAL ZERO-BUG DAY 2026-07-06 (23:50) — completează STATE-ul de mai sus
9. **RLS canonic e LIVE PE PROD** (nu doar în PR): 14 migrări aplicate via Mgmt API — live: 255 politici
   is_my_tenant / 0 get_my_client_id; impersonare 84/84/0-leak; advisors 0 critice noi. NU re-aplica.
10. **Secrete GitHub reparate azi**: VPS_HOST_PRODUCTION=76.13.147.74 + VPS_SSH_KEY (erau host fantomă
    din 4 mai — deploy-urile "verzi" nu ajungeau nicăieri) + SUPABASE_ACCESS_TOKEN (edge auto-deploy
    funcționează acum). NU le atinge.
11. **🤖 BOT DRIVER — FAPT DEFINITIV**: @TruckGram_bot (underscore!) id 8952676774; token =
    `public.settings.telegram_bot_token` (Admin→Settings, validate-first getMe). `@truckgrambot` = alt
    bot, nefolosit. `client_telegram_bots` = rând LEGACY stale (martie, token mort) — nu e sursă de adevăr.
    Lecție: verdictul "incident prod Telegram" din 2026-07-06 a fost FALS-pozitiv de harness din cauza
    acestor valori greșite (corectate în ~/.hermes/.env + PR#338). Înainte de a declara transportul mort:
    getMe + getWebhookInfo PE TOKENUL DIN SETTINGS.
12. Toate PR-urile bug MERGED (#300/#308/#315/#330/#332/#334/#335); main==live==f451337; 8 tichete PASS
    E2E pe prod (TG-110/113/114/116/117/118/119 + RLS). Deschise: #309 (amânat consiliu), #338 (docs bot),
    chore/remove-committed-service-key (rotire = maintenance window Tony).
