# Oppsett – til KI-agenten som opnar denne mappa første gong

Denne mappa er ein **mal** for eit slektsprosjekt. Malen er laga ut frå eit prosjekt som er i bruk. Verktøya ligg i eit eige repo, <https://github.com/oyvindhellenes2/slekt-verktoy-open>. Gå gjennom stega under saman med eigaren, éitt om gongen.

Under oppsettet gjeld vanlege reglar:
- Spør før du installerer noko, endrar noko på serveren, kjøper noko eller sender noko ut.
- Ikkje les eller be om passord.

Når alt er gjort: slett denne fila, fjern merknaden om `OPPSETT.md` i `CLAUDE.md`/`AGENTS.md`, og oppdater `STATUS.md`.

---

## 1. Mappeoppsett og krav

Dei to repoa skal liggje ved sida av kvarandre. `Makefile` finn verktøya i `../verktøy`:

```
~/slekt/
  verktøy/      ← git clone av slekt-verktoy-open (mappenamnet MÅ vere «verktøy», med ø)
  <id>/         ← denne malen, omdøypt til ein kort id utan mellomrom, t.d. «nordmann»
```

- **Krav:** Go 1.25 eller nyare (sjå `go.mod` i `../verktøy`), `make` og `git`. `make pdf` krev i tillegg Chrome eller Chromium.
- **Test:** køyr `make bygg` i prosjektmappa. Han skal skrive «0 feil» og lage `eksport/index.html`.
- **Mappa heiter `verktøy` på disken.** Klonar ein repoet utan å oppgi mappenamn, får mappa namnet `slekt-verktoy-open`. Bruk `git clone https://github.com/oyvindhellenes2/slekt-verktoy-open.git verktøy`, eller endre `VERKTOY` i `Makefile`.
- **macOS:** `make opne` brukar `open`, som ikkje finst på Linux. Der kan eigaren bruke `xdg-open eksport/index.html`.

## 2. Gjer prosjektet til eigaren sitt

Spør eigaren om det som manglar, og fyll ut:

| Fil | Kva som må endrast |
|---|---|
| `CLAUDE.md` og `AGENTS.md` | Alt i `[...]`: startperson, namnet til eigaren og målform (nynorsk/bokmål). Dei to filene skal vere like. Brukar eigaren berre Claude Code, kan `AGENTS.md` slettast. |
| `METODE.md` | Kan stå som han er. Han nemner «eigaren». Vil eigaren ha andre reglar, til dømes for levande, skal det avgjerast og daterast. |
| `KJELDER.md` | Kva landsdel og kommunar slekta kjem frå. Legg til lokale kjelder: bygdebøker, lokalhistorielag og fylkesarkiv. |
| `data/tree.json` | `meta.title`, namnet til p001, `sex` og `living`. `branches`: éi grein per hovudline, til dømes farssida og morssida, med kvar sin rotperson. Ein grein-id er ei mappe i `greiner/`. |
| `greiner/` | Gi `hovud/` nytt namn, eller lag fleire mapper, slik at dei svarar til `branches`. Kvar grein får `kjelder/`. |
| `intervju/sporsmal.md` | Spørsmåla til familien. Start her: det er den raskaste kjelda til dei nyaste ledda. |
| `README.md` | Tittel og startperson. Ta bort «(mal)». |
| `PUBLISERING.md` | Fyll ut tabellen før nettsida blir sett opp (steg 4). |

Les også `../verktøy/README.md`, som forklarer dataformatet. Typane står i `../verktøy/modell.go`.

## 3. Eige repo

1. Lag eit **privat** repo hos eigaren, til dømes `slekt-<id>`. Dataa inneheld levande personar, så repoet skal aldri vere offentleg.
2. `git init`, `git remote add origin …`, første commit. Det gjer du først når eigaren ber om det.
3. Sjekk at `privat/` og `eksport/nett/` står i `.gitignore`. Det gjer dei i malen.

## 4. Familiesida på nett (webappen i `../verktøy/nettstad`)

Webappen er skriven for éin bestemt server. Desse stega gjeld eigaren sin server.

- **Les først:** `../verktøy/nettstad/README.md` og `../verktøy/nettstad/CLAUDE.md`.
- **Lag ein eigen gren:** Endringane er spesifikke for denne serveren. Gjer dei i ein eigen fork av `slekt-verktoy-open`.

### Ting som er skrivne fast for det første prosjektet

| Kvar | Kva | Endre til |
|---|---|---|
| `nettstad/oppdater.sh` | `HELLENES=../../hellenes` (hovudtreet) | `../../<id>` (gjerne òg nytt variabelnamn) |
| `nettstad/oppdater.sh` | `TREAR=(storkas)`: ekstra tre med eige passord | `TREAR=()`, med mindre eigaren vil ha fleire tre |
| `nettstad/oppdater.sh` | `DIR=/opt/slekt` og kommentarane om `slekt.hellenes.it` og port 3009 | Mappe, domene og port på eigaren sin server |
| `nettstad/deploy/slekt.service` | `-tre storkas=/opt/slekt/storkas` | Ta bort (eller eigne tre) |
| `nettstad/deploy/slekt.service` | `Environment=PORT=3009` | Ein ledig port på serveren. Sjekk med `ss -ltn`. |
| `nettstad/deploy/slekt.service` | `User=oyvind` | Blir bytt automatisk til `$USER` av `installer.sh` og `oppdater.sh`. Ingen endring trengst. |
| `nettstad/cmd/slekt/main.go` | Standardporten `3009` | Valfritt. `PORT` i tenestefila overstyrer. |
| `nettstad/deploy/cloudflared.yml` | `slekt.hellenes.it` og Cloudflare-tunnelen | Eigaren sitt domene. Brukar eigaren ikkje Cloudflare, trengst ein annan omvend proxy (sjå under). |
| `nettstad/deploy/slekt-innspel-push.*` og `README.md` | Push av innspel til `oyvindhellenes2/slekt-innspel` | Eit eige privat repo hos eigaren, eller slå av timeren og path-eininga |
| `nettstad/README.md` og `nettstad/CLAUDE.md` | Namn, stiar og domene frå det første prosjektet | Oppdater, så seinare økter ikkje blir villeidde |
| `nettstad/cmd/slekt/templates/panel.html` | «Øyvind går gjennom det …» i tre meldingar til familien | Namnet til eigaren |

### Omvend proxy og HTTPS

- Programmet lyttar berre på `127.0.0.1:<port>`.
- Det første prosjektet brukar ein Cloudflare-tunnel. Ein historisk `deploy/Caddyfile` finst i git-loggen.
- Har eigaren ein vanleg server med domene, er Caddy det enklaste valet:

```
slekt.eksempel.no {
    reverse_proxy 127.0.0.1:<port>
}
```

- Informasjonskapselen er sett opp for HTTPS. Sida må difor gå over HTTPS, utanom `-dev` lokalt.

### Rekkjefølgje på serveren

Desse stega gjer eigaren, eller du med eigaren sitt ja for kvart steg:

1. Eigaren skriv passordet sjølv i `privat/nettside-passord.txt`. Ikkje les fila.
2. `make nett` i prosjektmappa lagar `eksport/nett/`.
3. `cd ../verktøy/nettstad && ./deploy/installer.sh` éin gong. Skriptet krev `sudo`, lagar `/opt/slekt` og systemd-tenesta.
4. Set opp proxy og DNS for domenet.
5. `./oppdater.sh` etter kvar endring.
6. Sjekk: `systemctl is-active slekt`. `curl -I https://<domene>/` skal gi 303 (omdirigering til innlogginga).

### Ting å vite

- Kartflisene kjem frå OpenFreeMap og HTMX frå unpkg. Begge er eksterne tenester som ser IP-adressa til den som besøkjer sida.
- Familien kan redigere døde personar frå sida. Endringane blir viste med ein gong. Sjå `nettstad/CLAUDE.md` før dette blir endra.
- `import-buanes` i verktøya er laga for éi bestemt nettside. Han er ikkje relevant her.
- Skrifta på kartet er ikkje med i den offentlege kopien. Kartet brukar då Noto Sans frå OpenFreeMap. Sjå `../verktøy/nettside/kart/glyphs/README.md` for å leggje inn ei eiga skrift.

## 5. Første arbeidsøkt

1. Fyll inn det eigaren veit frå `intervju/sporsmal.md`, med kjelda `munnleg` (kven og når).
2. Lag spørsmåla i `data/research-status.json`, til dømes «Kven var foreldra til …?».
3. Følg `METODE.md` §8 for kvar økt: logg → kjeldenotat → `tree.json` → `make bygg` → STATUS/TODO → kort rapport.

Formatet i `research-status.json`. `status` kan vere `open`, `svart`, `sett-på-vent` eller `delt`. Andre felt får bygginga til å stoppe.

```json
{
  "updated": "ÅÅÅÅ-MM-DD",
  "questions": [
    {
      "id": "q001",
      "question": "Kven var foreldra til …?",
      "persons": ["p001"],
      "priority": 1,
      "status": "open",
      "missing": "Kva vi manglar.",
      "plan": "Kvar vi skal leite."
    }
  ]
}
```

## Nyttige knep frå det første prosjektet

Desse er verdt å vite i tillegg til `KJELDER.md`:

- **Digitalarkivet:** Det detaljerte personsøket (`https://www.digitalarkivet.no/search/persons/advanced?firstname=…&lastname=…&birth_year_from=…&domicile=…`) gir treff som vanleg HTML og fungerer med `curl`. Hald pausar mellom søka, og send ein enkel User-Agent.
- **Nasjonalbiblioteket:** Det opne søket `https://api.nb.no/catalog/v1/items?q="Fornamn Etternamn"&searchType=FULL_TEXT_SEARCH` finn namn i aviser og bøker. Aviser med `viewability: ALL` kan lesast som sidebilete:
  `https://www.nb.no/services/image/resolver/<URN for sida>/full/2400,/0/native.jpg`
  Les biletet før treffet blir rekna som stadfesta.
- **Kartverket:** Stadnamnregisteret gir koordinatar til `data/stader.json`. Send aldri personopplysningar dit.
- **Levande:** Kontrollen stoppar når ein person er fødd for under 110 år sidan og manglar dødshending. Er personen død utan kjend dato, legg inn ei dødshending med tom dato og ei kjelde.
