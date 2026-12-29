# Publisering av nettsida

Fyll ut saman med eigaren før noko blir lagt ut.

| Spørsmål | Val |
|---|---|
| Kven kan sjå sida? | [t.d. familien, med passord] |
| Levande | [t.d. namn, fødselsår og kommune, etter at dei har sagt ja] |
| Kvar? | [domene, t.d. slekt.eksempel.no] |
| Greiner som ikkje skal med | [ingen / grein-id-ar i `data/nett.json`] |

## Slik verkar det
- Webappen ligg i `../verktøy/nettstad` (Go). Sjå `README.md` og `CLAUDE.md` der.
- `make nett` lagar `eksport/nett/data.json` (treet etter personvernkontrollen) og `passord.hash` (PBKDF2). Mappa er utanfor git.
- Passordet skriv eigaren sjølv i `privat/nettside-passord.txt`. Bruk 4–5 tilfeldige ord.
- Tenaren sender ingenting før nokon har logga inn. Etter 8 feil forsøk frå same adresse blir det stengt i eit kvarter.
- Kjeldenotat, logg, originalar, `hidden` og `privateNote` kjem aldri med.
- Familien kan sende inn rettingar og bilete frå sida. Dei blir lagra i ei eiga innspel-mappe på tenaren.
