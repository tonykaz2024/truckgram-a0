# PROCEDURA COMPLEXĂ DE VERIFICARE — TruckGram

> Paradigmă: **„gata" fără dovadă mecanică pe LIVE = minciună.**
> Adaptat după dresstores G0–G5, + cele 3 capcane specifice TruckGram (realtime, Telegram, dual-auth).

Regula de aur: un fix care pică la orice poartă se întoarce la cod. **Niciun bug nu se închide fără rând PASS în tabelul final.**

---

## G0 — Condiția de acceptare, ÎNAINTE de cod

Pentru fiecare bug din Multica/Plane se scrie, înainte de prima linie de cod:

| Element | Ce conține |
|---|---|
| **URL sau flux exact de test** | ex. agent portal `/conversations` → deschide conversație cu DOT activ |
| **Condiție mecanică PASS** | verificabilă de script, fără opinie. Ex: „`messages` cu `type=dot_notification` sunt unice per `conversation_id` după DELETE inspection" |
| **Stare FAIL curentă** | screenshot ÎNAINTE + query DB care dovedește bug-ul. Dacă nu reușesc să reproduc → raportez „nereproductibil", NU repar orbește |
| **Domeniu afectat** | DOT / BOL / Billing / Conversations / Time / Telegram (pentru anti-regresie G3) |
| **Se atinge realtime?** | da/nu → dacă da, testul G2 include așteptare subscription |

**Bug nereproductibil = blocat, cer detalii de la Tony.** Nu inventez fix.

---

## G1 — Verificare locală (înainte de deploy)

1. `cd /a0/usr/workdir/truckgram-work && npx vitest run <fișier>` — testul izolat pică prima dată (confirmă bug-ul), apoi trece după fix (TDD).
2. `bash .claude/hooks/verify.sh` → **HASH_<ts>_<exit>** obligatoriu. HASH fără exit 0 = invalid.
3. Diff revizuit: doar fișierele necesare fix-ului. Zero refactor colateral (regula Karpathy: „Every changed line traces to the bug").
4. Commit cu `fix(TG-<id>): <descriere>` — trasabilitate 1 bug = 1..n commits.

**Ratchet-e:** dacă `supabase-import-ratchet` sau `typecheck-ratchet` pică → NU e regresia mea dacă working tree e murdar (hazard paralel §6). Izolez cu `vitest run <file>`; trece singur = pollution, nu bug.

---

## G2 — Deploy + verificare automată pe LIVE

### Deploy (STRICT)
1. Tag rollback: `git tag rollback-TG-<id>-<ts> HEAD` — există ÎNAINTE de deploy.
2. Deploy per pipeline (opencode `ef8f3748` are SSH + mgmt token). Nu deploy unilateral.
3. Clear fetch-cache + restart.
4. **Pentru bug-uri care ating edge functions:** redeploy `freight-bol-processor` / `telegram-webhook` etc. — NU doar frontend.

### Test Playwright pe truckgram.com (NU localhost)
Per bug, testul:
- autentifică ca rolul corect (admin = Supabase JWT, agent = cookie `tg_agent_session`) — **regula dual-auth, niciodată mix**
- așteaptă hidratare + 1s pentru realtime subscription
- verifică exact condiția PASS din G0
- salvează: `qa-evidence/TG-<id>/<data>-<commit>-AFTER.png` + log assertion

### Capcane specifice TruckGram
- **Realtime lag:** modificările DB apar în UI cu 200–800ms. Testul așteaptă `waitFor` pe element, NU `sleep`.
- **Webhook flapping:** botul e golit de hermes la ~40–120s. Pentru bug-uri Telegram: re-setează webhook (`§5 infra blockers`) imediat înainte de test, altfel rezultat fals.
- **Supabase WAF:** query-uri DB în teste prin `curl` (HTTP), NU `urllib` (primește 403 Cloudflare 1010).

### Telegram (pentru bug-uri care implică driver bot)
1. Simulează acțiune driver real via Telethon (sau Bot API sendMessage/sendDocument).
2. Verifică mesajul aterizat în DB (`messages` table) — dovadă.
3. Screenshot agent portal + Telegram Web.
4. Verifică edge function logs fără erori.

**Fără screenshot + assertion verde pe LIVE → bug rămâne „în lucru".**

---

## G3 — Anti-regresie (cele mai importante pentru TruckGram)

După fiecare bug reparat, **domeniul atins** declanșează checklist-ul lui:

| Domeniu fix | Ce se re-verifică (NU doar bug-ul curent) |
|---|---|
| **DOT** | toate timerele (countdown, 8-day cycle), counterul DOT în inbox, filtrul DOT/Issue, cleanup la Close, re-deschidere conversație |
| **BOL** | View (PDF curățat), Send to Driver (PDF editat ajunge), Manual vs Auto mode, freight-bol-processor edge fn |
| **Billing** | co-driver display, Weekly Report PDF = UI, total corect cu/ fără co-driver, labels „msg" |
| **Conversations** | panou dreapta, checkpoint manual, deschidere din Search vs listă, listă după ștergere driver |
| **Time** | modal layout (ADDED/REQUESTED nu acoperă Driver's Message), Update & Notify, status Approved după aprobare |
| **Telegram bot** | /start (idempotent după ștergere), meniu comenzi (doar autorizate), DOT/Time butoane după ștergere |

Orice regresie = **bug nou P0**, se repară ÎNAINTE de a continua lotul. Motivul: 6 din 21 bug-uri sunt DOT, și toate se calcă reciproc — un fix la timer afectează counterul.

---

## G4 — Smoke E2E final (după fiecare lot P0/P1/P2)

Flux complet driver real, desktop + mobil:
```
/start (driver nou) → trimite DOT → agent deschide inbox → aprobă/închide DOT →
trimite BOL → agent View/Send editat → Time Request → agent aprobă →
shift start → delivery confirm → billing verify
```
Screenshot la fiecare pas în `qa-evidence/smoke/<lot>/`. Cu driver real prin Telethon, NU mock.

---

## G5 — Verificarea TA (singura care închide bug-ul)

1. Îți arăt fiecare fix în browser, **unul câte unul**, pe URL/fluxul exact din G0.
2. Ordine: după prioritate (urgent → high → medium), DOT primul (cel mai fragil).
3. Doar după „done"/„următorul" de la tine → mut în Multica/Plane pe „QA verification".
4. „Nu e bine" → card rămâne, notez ce nu corespunde, reiau de la G1.
5. **Max 2 încercări** pe aceeași abordare; a treia = re-diagnostic scris înainte de cod nou.

---

## Reguli permanente

1. **Raportare sinceră PRIMUL** — orice eșec/pas sărit se zice înainte de „am terminat".
2. **Rollback pregătit** — tag-ul există înainte de deploy; live stricat = întâi rollback, apoi diagnostic.
3. **Fără secrete** în comenzi/log/commit/răspuns.
4. **Edge function redeploy** dacă bug-ul atinge `supabase/functions/*` — frontend-only deploy NU repară edge bugs.
5. **Prod ≠ HEAD** — prod rulează la `6defc8a`, commits după NU sunt live. Dacă bug-ul e „deja reparat în cod" → probabil trebuie redeploy.

---

## Raport final per lot (obligatoriu)

| TG-ID | Domeniu | Commit | HASH verify | Test LIVE | Screenshot | Status |
|---|---|---|---|---|---|---|
| TG-19 | BOL | `abc123` | HASH_.._0 | PASS | qa-evidence/TG-19/..png | ✅ |
| TG-55 | DOT | `def456` | HASH_.._0 | PASS | qa-evidence/TG-55/..png | ✅ |
| ... | | | | | | |

**Nimic fără rând PASS în tabel nu se consideră livrat.**

---

## Cum verifici TU că am respectat procedura

- `git log --oneline | grep TG-<id>` → exact ce s-a schimbat
- `ls qa-evidence/TG-<id>/` → screenshot ÎNAINTE + DUPĂ + log test
- Tabelul final pe un ecran = status real
- Prod commit hash arătat → verifici că live ≠ stale
