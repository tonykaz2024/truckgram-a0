# truckgram-a0 — Agent Zero dedicat TruckGram

Container izolat cu Agent Zero v2.6 + specializare completă TruckGram.
**Niciun alt proiect înăuntru — doar TruckGram.**

## Ce conține
- **Agent Zero v2.6** (ultima versiune, 23 Iulie 2026)
- **Agent Freddy** — debug specialist (DEVIL 8-pass, 1572-linie SKILL, 24 gotchas)
- **Agent TG-Supervisor** — superior care delegă + verifică adversarial
- **Repo TruckGram** complet (`/a0/usr/workdir/truckgram-work`)
- **Memoria Memento** (6 cartonașe domeniu)
- **PROCEDURA G0-G5** (6 porți mecanice anti-done-fals)
- **OmniRoute** local aihub (435 modele, streaming)
- **qa-evidence** harness (Playwright LIVE + anti-regresie + memento-gate)

## Porturi
- `50021` — Web UI dedicat (doar TruckGram)
- `9005-9014` — tool ports A0

## Acces
```bash
# Web UI
http://192.168.10.50:50021

# SSH in container (pentru debugging)
ssh root@192.168.10.50 -p <mapped>
# parola: tgFreddy2026Secure
```

## Build + Deploy pe aihub
```bash
# Pe tc
cd ~/truckgram-a0
docker build -t truckgram-a0:v2.6 .

# Transfer pe aihub
docker save truckgram-a0:v2.6 | gzip > /tmp/truckgram-a0.tar.gz
scp /tmp/truckgram-a0.tar.gz ai@192.168.10.50:/tmp/

# Pe aihub
ssh ai@192.168.10.50 "docker load < /tmp/truckgram-a0.tar.gz"
# + docker-compose.yml transferat
ssh ai@192.168.10.50 "cd /srv/aihub-data/home/ai/aihub-stack/truckgram-a0 && docker compose up -d"
```

## Volume persistente
- `truckgram-a0-data` — state A0 (runtime, auth, history)
- `.memento-tg/` — memorie editabilă fără rebuild
- `qa-evidence/` — dovezi editabile fără rebuild

## Când îl folosești
- Orice bug TruckGram → Freddy (în containerul ăsta)
- Verificare adversarială → TG-Supervisor (în containerul ăsta)
- NU amesteca cu proiecte alte pe agent-zero generic (:50001)

## Flux complet
```
Multica (bug asignat) → TG-Supervisor (delegă) → Freddy (repară G0-G4) 
  → memento-gate.sh (verifică dovezi) → TG-Supervisor (confirmă) 
  → Tony (G5 final) → bug închis → Memento actualizat
```
