# Missä olen?

Paikanarvauspeli. Saat katukuvan jostain päin maailmaa ja merkitset kartalle, missä luulet sen olevan. Peli on kokonaan ilmainen: ei kirjautumista, ei API-avaimia eikä luottokorttia.

**Pelaa netissä: https://leevi-peltonen.github.io/missa-olen/**

## Alueet

Maailma, Eurooppa, Suomi, Pohjois-Amerikka, Etelä-Amerikka, Aasia, Afrikka ja Oseania. Maailma-tilassa jokainen kierros arvotaan ensin satunnaiselle mantereelle, jotta Eurooppa ei vie kaikkia kierroksia.

## 360°-kuvat

Kun **Vain 360°-kuvat** on valittuna, kaikki paikat ovat panoraamoja, joissa voi katsella ympärilleen kuten Street View'ssä:

- Vedä hiirellä tai sormella kääntyäksesi. Rulla tai +/− lähentää.
- Maassa olevat nuolet vievät seuraavaan kuvaan siihen suuntaan. Katselusuunta säilyy, kun liikut.
- Kompassi oikeassa yläkulmassa näyttää pohjoisen.

Tavallisissa kuvissa voi vain lähentää ja liikkua Taakse/Eteen-painikkeilla. Suomessa 360°-kuvia on lähinnä pääkaupunkiseudulla, joten Suomi pelataan aina tavallisilla kuvilla.

## Käynnistys omalla koneella (valinnainen)

Tuplaklikkaa `kaynnista.bat`. Peli aukeaa selaimeen osoitteeseen http://localhost:8000/. Sulje musta ikkuna, kun lopetat.

Tämä vaatii Pythonin. Jos sitä ei ole, asenna se osoitteesta python.org tai käytä alla olevaa nettiversiota.

## 1 vs 1 kaveria vastaan

1. Kirjoita nimesi ja paina **Luo peli**. Saat viisimerkkisen huonekoodin.
2. Kerro koodi kaverille. Kaveri kirjoittaa sen kenttään **Huonekoodi** ja painaa **Liity**.
3. Kun kaveri on mukana, paina **Aloita ottelu**.

Molemmat saavat samat paikat. Kun toinen arvaa, toisella on enää 30 sekuntia aikaa. Pisteet näkyvät jokaisen kierroksen jälkeen. Alue, kierrosmäärä ja aikaraja tulevat pelin luojan asetuksista.

Pelatkaa molemmat nettiosoitteessa. Siellä **Kopioi liittymislinkki** kopioi suoran linkin, jonka voi lähettää kaverille sellaisenaan: linkki avaa pelin koodi valmiiksi täytettynä.

## Käytetyt rajapinnat (kaikki ilmaisia)

| Mihin | Palvelu | Avain? |
|---|---|---|
| Katukuvat ja niiden sijainnit | Panoramax API (`api.panoramax.xyz`), kuvat CC BY-SA 4.0 | Ei |
| Arvauskartta | OpenStreetMap-karttatiilet + Leaflet | Ei |
| Paikan nimi tulosruudulla | Nominatim (OpenStreetMap) | Ei |
| 360°-kuvien katselu | Pannellum | Ei |
| 1 vs 1 -yhteys | PeerJS:n ilmainen yhteyspalvelin + WebRTC (selaimet suoraan toisiinsa) | Ei |

## Rajoitukset

- Panoramaxissa on eniten kuvia Euroopasta, varsinkin Ranskasta. Muualla kuvia on vähemmän, ja kuvat ovat vapaaehtoisten ottamia, joten laatu vaihtelee.
- OpenStreetMapin ja Nominatimin ilmaiskäyttö on tarkoitettu kevyeen käyttöön. Kavereiden kesken se riittää hyvin, mutta isolle yleisölle tarvittaisiin oma karttapalvelu.
- PeerJS:n ilmaisella palvelimella ei ole käytettävyystakuuta. Jotkin yritys- ja mobiiliverkot voivat estää suoran yhteyden.
- Jos kaveri sulkee pelin kesken, ottelu päättyy ja molemmat palaavat alkuun.
