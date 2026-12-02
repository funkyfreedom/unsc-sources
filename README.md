# Security Council Record: source snapshot

A frozen copy of the three open datasets that build [securitycouncilrecord.org](https://securitycouncilrecord.org), so the site can be rebuilt exactly even if a source changes or disappears. The code lives in [funkyfreedom/unsc](https://github.com/funkyfreedom/unsc).

## What's here

| Archive | Source | Version | Licence |
|---|---|---|---|
| `archives/cr-unsc_2026-08-19.tar.xz` | [Corpus of Resolutions: UN Security Council (CR-UNSC)](https://doi.org/10.5281/zenodo.7319780), Seán Fobbe, Lorenzo Gasbarri and Niccolò Ridi. The files EN_TXT_BEST, ALL_CSV_META and CITATIONS_GRAPHML | 2026-08-19 | CC0 |
| `archives/SCresolutions_8a657d0.tar.xz` | [Machine-readable Security Council resolutions](https://github.com/UNxml/SCresolutions), United Nations | commit `8a657d0`, 23 November 2026 | UN documents. The United Nations is the source of this information |
| `archives/bd-unsc_a7e64be.tar.xz` | [UNSC votes since 1946 database](https://github.com/AtelierCartographie/bd-unsc), Benoît Martin, Sciences Po Atelier de cartographie and GRAM | commit `a7e64be`, 19 June 2026 | CC BY 4.0 |

`archives/SHA256SUMS` has a checksum for each archive. The git histories of the two cloned repositories are left out; the commit each was taken from is given above.

These are the original files, unchanged. Please cite the original authors when you use them.

## Rebuild the site from this snapshot

```
git clone https://github.com/funkyfreedom/unsc.git
git clone https://github.com/funkyfreedom/unsc-sources.git
./unsc-sources/restore.sh unsc/sources
cd unsc && npm install && pip install pillow
npm run build && npm run verify
```

Tested on 28 November 2026: the rebuild was identical, file for file, to the published site, and all 54 checks passed.

## Sister projects

Also public record:
- [africanstandards](https://github.com/funkyfreedom/africanstandards) and [achpr-sources](https://github.com/funkyfreedom/achpr-sources): African Standards, africanstandards.org
- [interamerican-sources](https://github.com/funkyfreedom/interamerican-sources): Africamericas, africamericas.org
