# Changelog

## [0.3.16](https://github.com/mark-brannan/colregs/compare/v0.3.15...v0.3.16) (2026-12-31)


### Fixed

* **data:** picture descriptions name the right end and side ([#286](https://github.com/mark-brannan/colregs/issues/286)) ([0efa240](https://github.com/mark-brannan/colregs/commit/0efa240d471f210e9f5416c6e40a18eb777a12c5))

## [0.3.15](https://github.com/mark-brannan/colregs/compare/v0.3.14...v0.3.15) (2026-12-27)


### Fixed

* **data:** name the US inland cone entry for what it makes optional ([#283](https://github.com/mark-brannan/colregs/issues/283)) ([41fc16f](https://github.com/mark-brannan/colregs/commit/41fc16f739e650a11445d76c850cb94c4bac7ea2))
* **data:** record the rule gaps the table does not code ([#280](https://github.com/mark-brannan/colregs/issues/280)) ([169adee](https://github.com/mark-brannan/colregs/commit/169adee2d1744ba6bcacd54d19c6f50141f71980))
* **data:** Rule 25 lights a sailing or rowing vessel that pushes or tows ([#278](https://github.com/mark-brannan/colregs/issues/278)) ([671f6f1](https://github.com/mark-brannan/colregs/commit/671f6f1670136315b1af458a04e3d8eb81677171))
* **data:** US inland Rules 24(g) and 25 give their own answers ([#282](https://github.com/mark-brannan/colregs/issues/282)) ([9e9df28](https://github.com/mark-brannan/colregs/commit/9e9df282671720915585c61f4d35ba9b46f37f03))

## [0.3.14](https://github.com/mark-brannan/colregs/compare/v0.3.13...v0.3.14) (2026-12-20)


### Added

* **fixtures:** render the fixtures as a Gherkin spec ([#265](https://github.com/mark-brannan/colregs/issues/265)) ([973e765](https://github.com/mark-brannan/colregs/commit/973e76576b6e835112b4d2742765ed1c2c81b663))
* **schema:** the unified result carries observing's keys ([#275](https://github.com/mark-brannan/colregs/issues/275)) ([06d1df6](https://github.com/mark-brannan/colregs/commit/06d1df6104f5f5bfcfa5149ae27d5bc06cc0f554))


### Fixed

* **data:** four displays the pointer sweep found wrong against the Rule text ([#267](https://github.com/mark-brannan/colregs/issues/267)) ([d8dbc81](https://github.com/mark-brannan/colregs/commit/d8dbc8157880fc6368c21d6128afdf7ec719d8da))

## [0.3.13](https://github.com/mark-brannan/colregs/compare/v0.3.12...v0.3.13) (2026-12-15)


### Added

* **python:** publish colregs data to PyPI ([#264](https://github.com/mark-brannan/colregs/issues/264)) ([875aa45](https://github.com/mark-brannan/colregs/commit/875aa45f3526881795d9ff8f9b809fa3f9353448))


### Fixed

* **data:** 27(g) no longer darkens a mine-clearance vessel under 12 m ([#261](https://github.com/mark-brannan/colregs/issues/261)) ([07e9bc8](https://github.com/mark-brannan/colregs/commit/07e9bc8ecbeab49fe372ab26dd32e1739585432e))

## [0.3.12](https://github.com/mark-brannan/colregs/compare/v0.3.11...v0.3.12) (2026-12-13)


### Added

* **data:** Annex I 2(k) reaches Inland mooring buoy ([#256](https://github.com/mark-brannan/colregs/issues/256)) ([759dc6f](https://github.com/mark-brannan/colregs/commit/759dc6f40293cc36e08bb3f80b8f4b9b3f45b27c))
* **geometry:** Annex I 5 sidelight screens as a sector record ([#254](https://github.com/mark-brannan/colregs/issues/254)) ([a4c474d](https://github.com/mark-brannan/colregs/commit/a4c474dc9b06f0b3c71562af3c7160c4fc14e0b2))


### Fixed

* **data:** gate Rule 24(c) on a power-driven vessel ([#262](https://github.com/mark-brannan/colregs/issues/262)) ([221e06d](https://github.com/mark-brannan/colregs/commit/221e06d92ce2145dc9a1689a92c428cfd51ae059))

## [0.3.11](https://github.com/mark-brannan/colregs/compare/v0.3.10...v0.3.11) (2026-11-05)


### Added

* **rules:** the skeleton is a forest, CEVNI a second root with its own article grammar ([#240](https://github.com/mark-brannan/colregs/issues/240)) ([46be878](https://github.com/mark-brannan/colregs/commit/46be878ebe0b265b40277d8011c4df1f906a0785))

## [0.3.10](https://github.com/mark-brannan/colregs/compare/v0.3.9...v0.3.10) (2026-11-03)


### Added

* **data:** Annex I 3(a) International figures, Inland delta, sectors 9 and 10 ([#239](https://github.com/mark-brannan/colregs/issues/239)) ([ee9c6ea](https://github.com/mark-brannan/colregs/commit/ee9c6ea3611cd746aa15f00ac4f95dd0aa8dd234))
* **lights:** special flashing light and its us/inland 24(f) entries ([#238](https://github.com/mark-brannan/colregs/issues/238)) ([26d84ad](https://github.com/mark-brannan/colregs/commit/26d84ad81f2fc186349997c24c23029136411694))
* **package:** ship the XML projection as dist/xml ([#244](https://github.com/mark-brannan/colregs/issues/244)) ([afb9d9c](https://github.com/mark-brannan/colregs/commit/afb9d9cc6b4d0212c23e525d9d27bca5e1cf26d5))


### Fixed

* **applicability:** gate 25(d)(ii) on no activity; document empty all-may display ([#237](https://github.com/mark-brannan/colregs/issues/237)) ([1ae1bd1](https://github.com/mark-brannan/colregs/commit/1ae1bd1a21152023df24762d7b1c536e0a7a08ed))

## [0.3.9](https://github.com/mark-brannan/colregs/compare/v0.3.8...v0.3.9) (2026-10-18)


### Fixed

* **ci:** fetch the prose-budget engine from mark-brannan/claude in publish ([#234](https://github.com/mark-brannan/colregs/issues/234)) ([c326c69](https://github.com/mark-brannan/colregs/commit/c326c6970865d67dff5d8fc88075b21b858dbaf8))

## [0.3.8](https://github.com/mark-brannan/colregs/compare/v0.3.7...v0.3.8) (2026-10-17)


### Added

* evaluate(circumstances) enters the operations manifest as a straw man ([#231](https://github.com/mark-brannan/colregs/issues/231)) ([d06783c](https://github.com/mark-brannan/colregs/commit/d06783c2e98a830c2db4f7dba5d98ffe71afb8c9))

## [0.3.7](https://github.com/mark-brannan/colregs/compare/v0.3.6...v0.3.7) (2026-10-17)


### ⚠ BREAKING CHANGES

* scoping item WC, vocabulary renames (W2, W6, W5) ([#229](https://github.com/mark-brannan/colregs/issues/229))

### Changed

* scoping item WC, vocabulary renames (W2, W6, W5) ([#229](https://github.com/mark-brannan/colregs/issues/229)) ([ec5b846](https://github.com/mark-brannan/colregs/commit/ec5b84617ccf4e617b7e9bd21e1bc0562c80d621))

## [0.3.6](https://github.com/mark-brannan/colregs/compare/v0.3.5...v0.3.6) (2026-10-16)


### ⚠ BREAKING CHANGES

* the operation ids, three schema file names and $ids, the situation key traffic, the key prefix traffic: and $defs/subject are all renamed.

### Changed

* evaluateCompliance, evaluateCircumstances, Vessel; the traffic class becomes others ([#226](https://github.com/mark-brannan/colregs/issues/226)) ([747415f](https://github.com/mark-brannan/colregs/commit/747415f0ddb3b192305ad1fd2ee149d556258196))

## [0.3.5](https://github.com/mark-brannan/colregs/compare/v0.3.4...v0.3.5) (2026-10-16)


### Added

* **data:** 24(d), 27(c) and Rule 31 entries, out of known_omissions ([#217](https://github.com/mark-brannan/colregs/issues/217)) ([5a9ea58](https://github.com/mark-brannan/colregs/commit/5a9ea58b96947f7263e8826159963a834ad6792e)), closes [#169](https://github.com/mark-brannan/colregs/issues/169)
* **data:** gate Rule 18/12 role entries on the other side's overtaking history (Q-58) ([#177](https://github.com/mark-brannan/colregs/issues/177)) ([7c5defb](https://github.com/mark-brannan/colregs/commit/7c5defb46a93367ffa72db455a81253f89b8b35e))
* **data:** Part C day shapes for intl — shapes.json, fact:time and the Rule 24–30 shape entries ([#175](https://github.com/mark-brannan/colregs/issues/175)) ([678378e](https://github.com/mark-brannan/colregs/commit/678378e522216c1d5d2555504f7da1f4d3ec6cbe))
* **data:** Part D in the corpus; ADR 0026 -- signals vs display (proposal, not a ruling) ([#195](https://github.com/mark-brannan/colregs/issues/195)) ([0d422e4](https://github.com/mark-brannan/colregs/commit/0d422e4ddf42012f47df1cb0dc0916dce33e8875))
* **data:** Part D signals -- sounds.json, the act class, and the Rule 34/35 entries ([#206](https://github.com/mark-brannan/colregs/issues/206)) ([338c034](https://github.com/mark-brannan/colregs/commit/338c0342880a6cedae47f6b63f2bfd309484aff2))
* **data:** Rule 20(c) as a modality shift -- fact:visibility and modality_shifts ([#182](https://github.com/mark-brannan/colregs/issues/182)) ([#184](https://github.com/mark-brannan/colregs/issues/184)) ([8fe3dbf](https://github.com/mark-brannan/colregs/commit/8fe3dbf0f98b3db1966f38d5e8e59fa5b75891fd))
* **schema:** known_omissions on evaluation provenance ([#211](https://github.com/mark-brannan/colregs/issues/211)) ([28e28da](https://github.com/mark-brannan/colregs/commit/28e28da22c988ad865ba6a93794b590630951577))
* **schema:** Situation admits traffic; traffic-facts.schema.json ([#201](https://github.com/mark-brannan/colregs/issues/201)) ([#215](https://github.com/mark-brannan/colregs/issues/215)) ([23c9e98](https://github.com/mark-brannan/colregs/commit/23c9e985efe0364bbb80aac23a75dd8981810271))


### Fixed

* **ci:** hold publish on npm 11, not latest ([#219](https://github.com/mark-brannan/colregs/issues/219)) ([799418d](https://github.com/mark-brannan/colregs/commit/799418d0d6250dfccf2692c8529bb663e18bcb63))
* **data:** 27(e) is 27(d)'s small-vessel exception, gated on a boolean fact ([#208](https://github.com/mark-brannan/colregs/issues/208)) ([#210](https://github.com/mark-brannan/colregs/issues/210)) ([f00b361](https://github.com/mark-brannan/colregs/commit/f00b361a5fb3ba77186b72aa6b2e7c4f346133dd))
* **data:** record gaps for 30(d)(i) and 30(d)(ii) in the reference corpus ([#214](https://github.com/mark-brannan/colregs/issues/214)) ([7b3185f](https://github.com/mark-brannan/colregs/commit/7b3185f2dd79ec8ba6285bede73d0a117eaacb26)), closes [#185](https://github.com/mark-brannan/colregs/issues/185)
* **data:** update stale Q-11 note on us/inland ecfr stub ([#205](https://github.com/mark-brannan/colregs/issues/205)) ([d74ee3b](https://github.com/mark-brannan/colregs/commit/d74ee3bfd347135ccbcee5e6ecd39c9cdd8735f5))
* **schema:** allow category:scope in the evaluation envelope's representedParagraph ([#189](https://github.com/mark-brannan/colregs/issues/189)) ([962937c](https://github.com/mark-brannan/colregs/commit/962937c938235b6b3f3e2cbc71732fee29b75848))

## [0.3.4](https://github.com/mark-brannan/colregs/compare/v0.3.3...v0.3.4) (2026-09-17)


### ⚠ BREAKING CHANGES

* **data:** the skeleton is a delta; us/inland Part C skeleton lands (ADR 0020) ([#163](https://github.com/mark-brannan/colregs/issues/163))

### Added

* **data:** the skeleton is a delta; us/inland Part C skeleton lands (ADR 0020) ([#163](https://github.com/mark-brannan/colregs/issues/163)) ([ec1a35f](https://github.com/mark-brannan/colregs/commit/ec1a35fb06bb1f45374bfcff2a0eda575fabf21d))
* **data:** us/inland Rule 24(c) towing lights — the first verified replace case ([#162](https://github.com/mark-brannan/colregs/issues/162)) ([3577fb9](https://github.com/mark-brannan/colregs/commit/3577fb967bfb92f574b700ab1ed0af4282d5f46b))


### Fixed

* drop excluded from display-evaluation envelope (ADR 0019 [#156](https://github.com/mark-brannan/colregs/issues/156)) ([#171](https://github.com/mark-brannan/colregs/issues/171)) ([62cdc53](https://github.com/mark-brannan/colregs/commit/62cdc53ddfaca10946a6af76d0d3f8664e052933))

## [0.3.3](https://github.com/mark-brannan/colregs/compare/v0.3.2...v0.3.3) (2026-09-17)


### ⚠ BREAKING CHANGES

* **data:** rename colregs_term to term in lights.json, drop name ([#152](https://github.com/mark-brannan/colregs/issues/152))
* **data:** jurisdiction delta is an RFC 7396 merge patch; tombstones land for us/inland (ADR 0018) ([#149](https://github.com/mark-brannan/colregs/issues/149))

### Added

* **data:** jurisdiction delta is an RFC 7396 merge patch; tombstones land for us/inland (ADR 0018) ([#149](https://github.com/mark-brannan/colregs/issues/149)) ([ff4756f](https://github.com/mark-brannan/colregs/commit/ff4756fb5c6310ed09d8c0b534a2adbcd4aac63f))
* **data:** rename colregs_term to term in lights.json, drop name ([#152](https://github.com/mark-brannan/colregs/issues/152)) ([199e6b3](https://github.com/mark-brannan/colregs/commit/199e6b31e09b15051a2e2ed6b2ccb336c23291a2)), closes [#120](https://github.com/mark-brannan/colregs/issues/120)

## [0.3.2](https://github.com/mark-brannan/colregs/compare/v0.3.1...v0.3.2) (2026-09-16)


### ⚠ BREAKING CHANGES

* closed vocabularies are prefixed identifiers (ADR 0017) ([#148](https://github.com/mark-brannan/colregs/issues/148))

### Added

* closed vocabularies are prefixed identifiers (ADR 0017) ([#148](https://github.com/mark-brannan/colregs/issues/148)) ([39d110a](https://github.com/mark-brannan/colregs/commit/39d110af4519b57a7b3b1f723a9c0ac3654542ea))
* encounter roles are the pooled two-frame read (ADR 0016) ([#144](https://github.com/mark-brannan/colregs/issues/144)) ([13e4251](https://github.com/mark-brannan/colregs/commit/13e42515b356aae3aa87c4f08a7ebf53424087f0))


### Fixed

* **data:** correct 13a's gap note, no longer claims the swapped read ([#145](https://github.com/mark-brannan/colregs/issues/145)) ([321aa7c](https://github.com/mark-brannan/colregs/commit/321aa7c5a72b2483f88356d41032b59c0653a0b6))

## [0.3.1](https://github.com/mark-brannan/colregs/compare/v0.3.0...v0.3.1) (2026-09-16)


### ⚠ BREAKING CHANGES

* rule ids are paragraph keys in the rule: namespace (ADR 0015) ([#136](https://github.com/mark-brannan/colregs/issues/136))

### Added

* display-catalog schema and an English example (ADR 0003 step 2) ([#101](https://github.com/mark-brannan/colregs/issues/101)) ([3f5a4de](https://github.com/mark-brannan/colregs/commit/3f5a4de51d4e7dc01ec7662684f736bbf647a8e1))
* engine interface owned by colregs — operations manifest and result schemas (ADR 0014) ([#129](https://github.com/mark-brannan/colregs/issues/129)) ([91114bc](https://github.com/mark-brannan/colregs/commit/91114bc34f3a3942383357a1e5fc7372ad41d084))
* entry ids are names in the entry: namespace (ADR 0015) ([#132](https://github.com/mark-brannan/colregs/issues/132)) ([34db10c](https://github.com/mark-brannan/colregs/commit/34db10cc2ee7919358e4630fb294725f137106ac))
* rule ids are paragraph keys in the rule: namespace (ADR 0015) ([#136](https://github.com/mark-brannan/colregs/issues/136)) ([a331e84](https://github.com/mark-brannan/colregs/commit/a331e843ebb6e3a923452581c4e0accba2c37e85))


### Fixed

* stop release-please from bumping minor version pre-1.0 ([#123](https://github.com/mark-brannan/colregs/issues/123)) ([8f83f63](https://github.com/mark-brannan/colregs/commit/8f83f6393c7eaa7f23180c898380c41685ff2eb1))

## [0.3.0](https://github.com/mark-brannan/colregs/compare/v0.2.4...v0.3.0) (2026-09-14)


### ⚠ BREAKING CHANGES

* data/rules.json no longer carries text or rule_title.

### Added

* **schema:** edition_status enum on every corpus ([#102](https://github.com/mark-brannan/colregs/issues/102)) ([81fe7ba](https://github.com/mark-brannan/colregs/commit/81fe7ba7bf4d1d483d0b2decf3a6f51d0233e9fe))
* split rule text into corpus files under an edition registry (ADR 0013, proposed, GATE-2 adopted) ([#100](https://github.com/mark-brannan/colregs/issues/100)) ([8b70785](https://github.com/mark-brannan/colregs/commit/8b707850216755ec652a12690a04175cac83abe9))


### Fixed

* **scripts:** text-slug reads the en-US corpus file, not the skeleton ([#109](https://github.com/mark-brannan/colregs/issues/109)) ([29be5b1](https://github.com/mark-brannan/colregs/commit/29be5b1644e902bd54b697d6e16fc88b67b38edf))

## [0.2.4](https://github.com/mark-brannan/colregs/compare/v0.2.3...v0.2.4) (2026-09-10)


### Added

* record the day shapes each figure draws as a structured field ([#93](https://github.com/mark-brannan/colregs/issues/93)) ([0e5adb1](https://github.com/mark-brannan/colregs/commit/0e5adb13d372a1ada7c9f27755daf496e03d905c))
* transcribe the printed text of every figure and describe what it draws ([#90](https://github.com/mark-brannan/colregs/issues/90)) ([aa9a690](https://github.com/mark-brannan/colregs/commit/aa9a690a22ba9f11d4a6a0d729247d79da46f669))


### Fixed

* audit which clause each USCG figure depicts ([#86](https://github.com/mark-brannan/colregs/issues/86)) ([946515d](https://github.com/mark-brannan/colregs/commit/946515d5acdd27a5f510d756a07fb847bb0fd8dc))
* **schema:** require retrieved when a document has withheld paragraphs ([#87](https://github.com/mark-brannan/colregs/issues/87)) ([86d9d18](https://github.com/mark-brannan/colregs/commit/86d9d18c00af8269902b2a67deed5c9353ea2c78))

## [0.2.3](https://github.com/mark-brannan/colregs/compare/v0.2.2...v0.2.3) (2026-09-09)


### Added

* data/version.json — single version stamp for data/ ([#48](https://github.com/mark-brannan/colregs/issues/48)) ([#65](https://github.com/mark-brannan/colregs/issues/65)) ([4409f1a](https://github.com/mark-brannan/colregs/commit/4409f1a5a8a79521ea7d9dd396d7bd940b7df893))


### Fixed

* pin position:underway on Rule 24 entries' Rule 23 imports ([#44](https://github.com/mark-brannan/colregs/issues/44)) ([#64](https://github.com/mark-brannan/colregs/issues/64)) ([3d35443](https://github.com/mark-brannan/colregs/commit/3d354431be84bd581ae065ffa1583c7e452d9177))
* rename PROSE_BUDGET_SKIP to PROSE_BUDGET_ALLOW_MISSING_ENGINE ([#63](https://github.com/mark-brannan/colregs/issues/63)) ([bc3c5b2](https://github.com/mark-brannan/colregs/commit/bc3c5b23d4e8f884b4e6c4fe67b4b62708bdc5f6))

## [0.2.2](https://github.com/mark-brannan/colregs/compare/v0.2.1...v0.2.2) (2026-09-08)


### Fixed

* fetch prose-budget in publish workflow before npm test ([#61](https://github.com/mark-brannan/colregs/issues/61)) ([e4112aa](https://github.com/mark-brannan/colregs/commit/e4112aac3c640697953a06d61cd298e909cfcb6b))

## [0.2.1](https://github.com/mark-brannan/colregs/compare/v0.2.0...v0.2.1) (2026-09-08)


### Added

* fact:on_mooring_buoy refines position:moored; the buoy case is a us/inland delta (ADR 0008) ([#60](https://github.com/mark-brannan/colregs/issues/60)) ([75aafc2](https://github.com/mark-brannan/colregs/commit/75aafc2bb2b7f84f5cc0cb5404663d912abee2ef))


### Fixed

* Rule 26 prevails over Rule 30 by rel:overrides, and never reaches a vessel aground ([#56](https://github.com/mark-brannan/colregs/issues/56)) ([6f07ec6](https://github.com/mark-brannan/colregs/commit/6f07ec64d13cf67edb09af0ad9dfc347922f6e32))

## [0.2.0](https://github.com/mark-brannan/colregs/compare/v0.1.3...v0.2.0) (2026-09-06)


### ⚠ BREAKING CHANGES

* every vocabulary identifier is renamed with a type prefix (light:masthead, fact:activity, activity:nuc, rel:includes) in lights.json, facts.json, applicability.json, geometry.json and the fixtures; bare 0.1.1 names no longer resolve. Renaming an identifier is a major version under REQ-PKG-4 (a minor while pre-1.0 per release-please-config.json), and this is the single rename REQ-MODEL-10's immutability baseline (0.1.1) authorises. Citation-derived identifiers -- paragraph paths and entry ids -- are not affected. Migration table in README.md, "Migrating from 0.1.x".

### Added

* geometric consistency check for situation records (Q-48) ([#34](https://github.com/mark-brannan/colregs/issues/34)) ([24a745d](https://github.com/mark-brannan/colregs/commit/24a745d12f3f97ccc8157afd20041554e6b7bfdb))
* Rule 12 reads 3(c), and Rules 13 and 18 override it (Q-40) ([#35](https://github.com/mark-brannan/colregs/issues/35)) ([0ce976f](https://github.com/mark-brannan/colregs/commit/0ce976f1c12ae239c10f09fe8287492c113424e4))
* Rule 15 reads 3(b), and Rule 18 overrides it (Q-40) ([#46](https://github.com/mark-brannan/colregs/issues/46)) ([d5e4bc5](https://github.com/mark-brannan/colregs/commit/d5e4bc57045f78f7d9c7e24fc3001e954d0efdb4))
* the protected-vessel fact for 9(b)/9(d) and 10(i)/10(j) (Q-34) ([#42](https://github.com/mark-brannan/colregs/issues/42)) ([2489e0a](https://github.com/mark-brannan/colregs/commit/2489e0aa25f8d4b9ed07e10f1368f98dc07132b7))
* type-prefixed identifier vocabulary (0.2.0) ([#38](https://github.com/mark-brannan/colregs/issues/38)) ([de09519](https://github.com/mark-brannan/colregs/commit/de095192354bd85d055a92e564bfb44e125c532f)), closes [#13](https://github.com/mark-brannan/colregs/issues/13)


### Fixed

* gate 27(f)'s Rule 23 import on underway and pin Rule 28 to underway ([#39](https://github.com/mark-brannan/colregs/issues/39)) ([b522ea5](https://github.com/mark-brannan/colregs/commit/b522ea511d4d6485f0ab0f00bdf526cb747c53ae))
* the head-on classification cites 14(b), the deeming paragraph (Q-45) ([#36](https://github.com/mark-brannan/colregs/issues/36)) ([1ade0ac](https://github.com/mark-brannan/colregs/commit/1ade0acf41c81fabf96cb5c176298271361bde56))

## [0.1.3](https://github.com/mark-brannan/colregs/compare/v0.1.2...v0.1.3) (2026-09-05)


### Added

* care/meta registry, Rule 2 records, and ADR-0005 vocabulary additions ([#23](https://github.com/mark-brannan/colregs/issues/23)) ([a043773](https://github.com/mark-brannan/colregs/commit/a04377336da92043e34e986741f78dc9307dab9c))
* implement REQ-MODEL-11 deprecation registry under data/ ([#31](https://github.com/mark-brannan/colregs/issues/31)) ([a4fd324](https://github.com/mark-brannan/colregs/commit/a4fd324500965cdf29b905ee895abd47f0188f61))
* JSON Schema 2020-12 validation for data/*.json and fixtures ([#28](https://github.com/mark-brannan/colregs/issues/28)) ([fddda52](https://github.com/mark-brannan/colregs/commit/fddda52517e2fab8571ee9298a540f1125c30949))
* the classification norms — risk of collision and the encounter partition ([#26](https://github.com/mark-brannan/colregs/issues/26)) ([382f224](https://github.com/mark-brannan/colregs/commit/382f2242f948400f5264e02682bc918c3463babd))
* the first two-subject norms — Part B scope and Rule 18 precedence ([#24](https://github.com/mark-brannan/colregs/issues/24)) ([aec8809](https://github.com/mark-brannan/colregs/commit/aec880989debe90d24584a46f530c1b69fca37fb))
* two-subject predicate namespace and the situation fixture schema ([#22](https://github.com/mark-brannan/colregs/issues/22)) ([9ebe7d4](https://github.com/mark-brannan/colregs/commit/9ebe7d4bec9ab36a6b1b497a8114dd80e8b012d2))


### Fixed

* correct Rule 3(m) quote style and scope to match USCG source ([#30](https://github.com/mark-brannan/colregs/issues/30)) ([d6eb9ba](https://github.com/mark-brannan/colregs/commit/d6eb9bab73e8f161d4a9fcb9a559cdad88f5862c))
* restore PR [#25](https://github.com/mark-brannan/colregs/issues/25)'s content, dropped by a rebase before [#24](https://github.com/mark-brannan/colregs/issues/24) merged ([#33](https://github.com/mark-brannan/colregs/issues/33)) ([48486ff](https://github.com/mark-brannan/colregs/commit/48486ff6a4f4433ea9d0215d4da3bd6ed2760717))

## [0.1.2](https://github.com/mark-brannan/colregs/compare/v0.1.1...v0.1.2) (2026-09-03)


### Added

* i18n design — language as a dimension, reversibility gates, gate registry ([#4](https://github.com/mark-brannan/colregs/issues/4)) ([e3e1153](https://github.com/mark-brannan/colregs/commit/e3e1153510531403d402e422c4b5d52188020396))


### Fixed

* **ci:** bump create-github-app-token to v3 for client-id support ([#9](https://github.com/mark-brannan/colregs/issues/9)) ([24861dd](https://github.com/mark-brannan/colregs/commit/24861dd46dd602c7f29a3ad0621ce8ed4b933104))
* **ci:** refuse publish.yml runs off a branch, not a tag ([#7](https://github.com/mark-brannan/colregs/issues/7)) ([82eb42f](https://github.com/mark-brannan/colregs/commit/82eb42fce9918151d41bd99fa91a5dd8ae079990))
* **ci:** use client-id, not the deprecated app-id, for the App token ([#8](https://github.com/mark-brannan/colregs/issues/8)) ([fc0719a](https://github.com/mark-brannan/colregs/commit/fc0719af06f14289f944403773d602bc089e5858))
