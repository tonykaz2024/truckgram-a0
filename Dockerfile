# Agent Zero v2.6 + specializare TruckGram (repo via volume, NU COPY)
FROM agent0ai/agent-zero:v2.6

LABEL project="truckgram"
LABEL specialization="freddy + tg-supervisor + memento"
LABEL version="2.6-tg"

# Skill Freddy + Procedura G0-G5 (fisiere mici, COPY rapid)
COPY skills/freddy-truckgram /a0/usr/skills/freddy-truckgram

# Agent profiles (mici)
COPY agents/freddy /a0/agents/freddy
COPY agents/tg-supervisor /a0/agents/tg-supervisor

# Config OmniRoute pentru A0
COPY usr.env /a0/usr/.env

# Repo TruckGram vine via VOLUME in docker-compose (nu COPY — prea mare)
# .memento-tg si qa-evidence de asemenea via volume

EXPOSE 22 80 9000-9009

CMD ["/exe/initialize.sh", "local"]
