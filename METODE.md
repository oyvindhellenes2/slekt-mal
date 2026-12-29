# Metode

Desse reglane gjeld alltid. Dei er henta frå eit fungerande prosjekt og kan justerast av eigaren.

**Målet er eit tre som kan etterprøvast, ikkje eit stort tre.** Kvar kopling mellom forelder og barn skal ha ei kjelde og ein tryggleiksgrad.

## 1. Tre ting som blir graderte kvar for seg

**A. Koplinga mellom to personar** (forelder–barn eller par), feltet `confidence` i `tree.json`:

| Verdi | Tyder | Krav | I treet |
|---|---|---|---|
| `documented` | stadfesta | Står i ei primærkjelde vi har lese, eller er fortalt av nær familie om dei nyaste ledda. | heil line |
| `probable` | sannsynleg | Fleire uavhengige spor peikar same veg, men direkte kjelde manglar. | stipla |
| `candidate` | mogleg | Namnelikskap, andre sitt slektstre eller eit spor som ikkje er kontrollert. | prikka |
| `refuted` | avkrefta | Ei kjelde motseier koplinga. Blir teken vare på med grunngjeving. | blir ikkje teikna |

**B. Einskildopplysninga** (dato, stad, namn, yrke), feltet `status`: `stadfesta`, `uavklart` eller `avkrefta`.
Ei stadfesta kopling kan godt ha eit uavklart fødselsår.

**C. Identiteten:** Er personen i kjelde 1 den same som i kjelde 2?
Ei kopling kan aldri vere sikrare enn identiteten ho byggjer på.

Oppgraderingar blir grunngjevne i eit kjeldenotat **før** dataa blir endra.

## 2. Korleis vi avgjer om det er same person

- Namn åleine er aldri nok. Krev namn, tid, stad og minst eitt punkt til: foreldre, ektefelle, yrke eller adresse.
- Leit aktivt etter namnebrør og andre forklaringar. Prøv å avkrefte før du stadfestar.
- Gardsnamn er ei adresse, ikkje eit fast etternamn. Folk bytte gardsnamn når dei flytte.
- Stavemåtar varierte (t.d. Aalen/Ålen, Haaland/Håland). Søk på alle former, og behald formene slik kjelda skriv dei.
- Alder i folketeljingar bommar ofte med eitt til tre år.
- Forlovarar og fadrar er spor. Dei prov ikkje slektskap.
- Yrke og status skal stå i kjelda, ikkje gjettast.

## 3. Kor mykje ei kjelde er verd

Feltet `kind` på kjelda:

1. `primær`: kyrkjebok, folketeljing, skifte, protokoll, samtidig dokument.
2. `sekundær`: bygdebøker og anna lokalhistorie. Gode vegvisarar, men kontroller mot primærkjelde.
3. `tips`: andre sine slektstre (Geni, MyHeritage, Ancestry o.a.). Berre tips, aldri prov.
4. `munnleg`: fortalt av familien. Noter kven og når.

Ti nettstader som gjentek same avskrift, er **éi** kjelde.
Eit søkjetreff, ei avskrift eller maskinlesen tekst er eit mogleg treff til originalbiletet er lese (`originalChecked`). Kan ikkje originalen lesast, skriv det rett ut.

## 4. Når vi les ei kjelde

- Les **heile** innførselen: yrke, bustad, sivilstand, alder, forlovarar, fadrar og merknader.
- Skil mellom `ikkje oppgitt`, `uleseleg` og `ikkje kontrollert`.
- Skriv av ordrett først, tolk etterpå. Merk usikker handskrift som førebels, og la eigaren sjå på henne.
- Lagre heile sida med overskrifter når det er lovleg, i `originalar/`. Noter lenkje, arkivreferanse, side, dato og SHA-256 (eit fingeravtrykk som viser at fila er uendra).
- Kontroller at biletet faktisk viser rett person. Filnamnet prov ingenting.

**Kjeldenotat** (`greiner/<grein>/kjelder/kNNN-namn.md`): kva kjelda er → ordrett avskrift → kva ho prov → kjeldekritikk → konklusjon → neste kontroll.

## 5. Når vi søkjer

1. Sjekk loggen først: Er dette prøvd før?
2. Skriv eitt avgrensa spørsmål, korleis eit treff ser ut, og kva som ville avkrefte det.
3. Vel 3–6 kjelder som kan svare. Ikkje søk overalt.
4. Før kvart søk i loggen med teneste, søkjeord, filter, dato og resultat.
5. Stopp når spørsmålet er svara på, eller når du kan seie nøyaktig kva som manglar.

| Resultat | Tyder |
|---|---|
| `negative-search` | Heile det planlagde søket er gjort utan treff, med alle namneformer. |
| `partial-search` | Berre ein del er gjort. Skriv kva som står att. |
| `access-barrier` | Kjelda finst, men krev innlogging, betaling, menneskeprov eller lesesal. |
| `network-error` | Søket feila teknisk. |
| `context-only` | Fortel om stad eller miljø, men ikkje om personen. |

Berre `negative-search` er eit nulltreff, og heller ikkje det prov at noko ikkje finst.

## 6. Ingenting forsvinn

- Avkrefta spor blir aldri sletta. Dei blir flytte til `greiner/<grein>/avkrefta.md` med grunn og kjelde, og koplinga får `refuted`.
- Motstridande opplysningar blir viste begge to til dei er avklarte. Ei kjend datomotsegn kan merkjast med `acknowledged` på koplinga; då blir kontrollfeilen ei åtvaring.
- Alt nyttig blir skrive til fil undervegs. Chatten er ikkje eit lager.
- Familiehistorier blir førte som påstandar som skal testast, med ein konklusjon.
- Import frå GEDCOM eller andre sine tre startar alltid som `candidate`.
- ID-ar (`p001`, `k001`, `q001`) blir aldri endra eller gjenbrukte.

## 7. Personvern og rettar

- Alle utan kjend død og fødde dei siste 110 åra blir rekna som levande (`living: true`). Kontrollen stoppar om dette ikkje stemmer.
- Levande: berre det som trengst for slektslina. Fødselsår og bustad høgst på kommunenivå. Ingen adresse, kontaktinformasjon, fødselsnummer eller helseopplysningar.
- Den lokale sida (`make bygg`) er berre for eigaren. Levande blir viste med namn.
- Nettutgåva (`make nett`, sjå `PUBLISERING.md`) er for familien og er kryptert med passord. Levande blir viste med namn, fødselsår og kommune, etter avgjerd frå eigaren (skriv datoen inn i `PUBLISERING.md`). Dei skal ha fått spørsmål først. Den som seier nei, får `hidden: true`. Blir sida ein gong open for alle, gjeld «Nolevande» for alle levande.
- `hidden: true` og `privateNote` kjem aldri med i den bygde fila. Bygginga kontrollerer det og stoppar.
- Ikkje send private dokument eller opplysningar om levande til andre tenester utan eigaren sitt ja.
- Gratis å lese tyder ikkje fritt å publisere. Nyare artiklar: ta fakta, korte sitat og nøyaktig tilvising.

## 8. Kvar arbeidsøkt

1. Les `STATUS.md`, `METODE.md` og dei siste loggane i `logg/`.
2. Vel eitt spørsmål frå `data/research-status.json`, og sei kva for eitt.
3. Søk, les og loggfør undervegs (`logg/ÅÅÅÅ-MM-DD-nr.md`: mål → søk → funn → rettingar → neste steg).
4. Skriv kjeldenotat → oppdater greinoversikta → oppdater `data/tree.json`.
5. Køyr `make bygg` (kontroll + nettside), og oppdater `STATUS.md`, `TODO.md` og `MANUELLE-STEG.md`.
6. Rapporter kort: kva vi fann, kor sikkert det er, kva eigaren må gjere, og neste steg.

## 9. Git

- Commit når eigaren ber om det. Push og publisering berre når han seier frå.
- Spør før du installerer noko, slettar noko, brukar pengar eller sender noko.
- Elles: rutinearbeid innanfor planen blir gjort utan å spørje.
