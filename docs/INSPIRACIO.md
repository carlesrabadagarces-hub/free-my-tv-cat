# Inspiració de disseny per a Free My TV

Llançadors oberts d'Android TV / Google TV que val la pena mirar abans de la fase «Apple TV, pujant el nivell».
Llicència i darrera activitat comprovades clonant cada repositori (desembre 2026). Les estrelles no les he pogut
verificar.

| Projecte | Llicència | Llengua | Darrer commit | Per què mirar-lo |
|---|---|---|---|---|
| [techgenius1/tvOS-Launcher](https://github.com/techgenius1/tvOS-Launcher) | Apache-2.0 | Java, sense dependències | 2026-12-01 | El més proper a tvOS: *dock* de vidre, escenes de nit amb profunditat, rellotge gran de vidre, sons d'Apple TV, panell de control. |
| [cookedzera/aura-tv](https://github.com/cookedzera/aura-tv) | MIT | Java, sense AndroidX | 2026-11-16 | Vidre esmerilat sobre fotos vives, fila «Continue watching», vora lluminosa de focus, salvapantalles molt cuidats. |
| [0xRampey/material-tv-launcher](https://github.com/0xRampey/material-tv-launcher) | Apache-2.0 | Java | 2026-10-28 | Color de tot el fons segons l'app enfocada (material-color-utilities), targeta «Now playing», moviment amb molls. |
| [svrooij/flauncher](https://github.com/svrooij/flauncher) | GPL-3.0 | Flutter | 2021-11-02 | Només com a referència de funcions; abandonat, i la GPL no es pot barrejar amb codi MIT. |

Altres que he trobat i no he revisat a fons: nielsvanvelzen/tv-launcher (GPL-3.0, Kotlin, fase inicial),
kulwantnagi/android-tv-makeover, leanback-on-fire/LeanbackLauncher (arxivat) i
[Awesome-Android-TV-FOSS-Apps](https://github.com/Generator/Awesome-Android-TV-FOSS-Apps).

## Què podem agafar (idees, no còpia de codi)

1. **Profunditat de fons** (tvOS-Launcher): foto a pantalla completa amb rellotge gran de vidre *darrere* de la
   muntanya. Per a nosaltres: la foto de la notícia o del lloc (Girona, Costa Brava) com a fons de la pestanya.
2. **Color d'accent per app** (material-tv-launcher): quan enfoques 3Cat, el to de la pantalla s'inclina cap al
   vermell de 3Cat; amb Movistar, cap al blau; amb DAZN, cap al fosc.
3. **«Continue watching»** (aura-tv, tvOS-Launcher): fila amb el que estaves mirant, via `TvContract` / Watch Next.
   És la peça que més s'assembla a l'Apple TV real.
4. **Vora de focus lluminosa** i *dock* de vidre amb l'app enfocada una mica més gran.
5. **Sons de navegació** suaus (tvOS-Launcher els té; cal comprovar-ne la llicència abans de reutilitzar-los).

## Llicències

Els nostres fitxers són MIT. Es pot inspirar en el disseny de qualsevol d'aquests, però no copiar-ne codi o recursos
(imatges, sons, tipus de lletra) sense revisar la seva llicència. De flauncher, ni mirar el codi per copiar-lo: és GPL.

## Pla per a la propera sessió (amb la Chromecast)

1. `tools/chromecast-check.sh <IP>`: connecta, confirma el model, comprova els paquets reals de 3Cat, Movistar
   Plus+ i DAZN, i fa captures reals.
2. Corregir els noms de paquet a `HomeApps.SHELF` i `Recs.SERVICES` segons el resultat.
3. Instal·lar l'APK i comprovar el rendiment de les fotos difuminades de les notícies.
4. Grabar el GIF (`screenrecord`) i triar què fem de l'apartat anterior.
