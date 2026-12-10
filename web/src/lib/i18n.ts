export type Lang = 'sk' | 'en';

export interface NotableCopy {
	iri: string;
	citation: string;
	name: string;
	site: string;
	target: string;
	kind: string;
	explanation: string;
	url: string;
}

export const translations = {
	sk: {
		pageTitle: 'Slovenské právo v Lean 4 — Formálna verifikácia Zbierky zákonov SR',
		brandTitle: 'Slovenské právo v Lean 4',
		brandSub: 'Zbierka zákonov SR · Formálna verifikácia',
		nav: {
			overview: 'Prehľad',
			corpus: 'Korpus',
			explorer: 'Register chýb',
			methodology: 'Metodológia'
		},
		openFullRegister: (n: string) => `Otvoriť celý register (${n} nálezov)`,
		notableSubtitleCount: (n: string) => `6 vybraných príkladov z ${n} nájdených vnútorných chýb`,
		plainCrossEntry: (faults: string, refs: string, acts: string) =>
			`Neoznačené medzizákonné § — ${faults} chýb z ${refs} citácií (${acts} citujúcich predpisov)`,
		proofNote: (meta: string, nonMembership: string) =>
			`${meta} formálnych meta-viet · ${nonMembership} dôkazov nečlenstva`,
		themeToDark: 'Prepnúť na tmavý režim',
		themeToLight: 'Prepnúť na svetlý režim',
		hero: {
			title: 'Zbierka zákonov Slovenskej republiky, overená dokazovačom viet.',
			leadPre: 'Formalizovali sme všetkých ',
			leadInstruments: ' účinných konsolidovaných predpisov SR',
			leadMid: ' — spolu ',
			leadSections: ' paragrafov a článkov a ',
			leadSubs: ' podčlenení — do dátových štruktúr Lean 4 a strojovo overili ',
			leadTheorems: ' viet v jadre Lean 4 naprieč ',
			leadRefs: ' právnymi odkazmi.',
			metaVerified: 'Jadro Lean 4.23.0 · 0 sorry',
			metaSnapshot: 'Stav k',
			metaSource: 'Zdroj: Slov-Lex'
		},
		kpi: {
			instruments: 'Účinné predpisy',
			instrumentsSub: (total: string) => `z ${total} v Zbierke (1918–2026)`,
			refs: 'Overené odkazy',
			refsSub: (shards: string, theorems: string) => `${shards} modulov · ${theorems} viet`,
			dangling: 'Nefunkčné vnútorné a medzizákonné odkazy',
			danglingSub: (tagged: string, cross: string, plainCross: string, modern: string) =>
				`${tagged} označených · ${cross} medzizákonných · ${plainCross} neoznačených medzizákonných · ${modern} v zákonoch od 1993`,
			crossSub: (checked: string, faults: string) =>
				`${faults} z ${checked} overených medzizákonných odkazov`,
			repealed: 'Odkazy na zrušené zákony',
			repealedSub: (targets: string) => `smerujú na ${targets} zrušených predpisov`
		},
		notable: {
			title: 'Overené chyby v kľúčových kódexoch',
			desc: 'Konkrétne legislatívne nedostatky v aktuálne účinných zákonoch SR dokázané jadrom Lean 4 a overené priamo voči zdrojovému HTML zo Slov-Lexu.',
			openSlovlex: 'Otvoriť v Slov-Lexe',
			cases: [
				{
					iri: '2005/300',
					citation: '300/2005 Z. z.',
					name: 'Trestný zákon',
					site: '§ 39 ods. 3 písm. a)',
					target: '§ 425 ods. 2',
					kind: 'Chybný textový odkaz',
					explanation:
						'Pri mimoriadnom znížení trestu odkazuje na „neľudskosť podľa § 425 ods. 2“. Paragraf 425 (Neľudskosť) však nemá odsek 2 — pozostáva z jediného nečíslovaného odseku.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/2005/300/'
				},
				{
					iri: '2005/300',
					citation: '300/2005 Z. z.',
					name: 'Trestný zákon',
					site: '§ 135d ods. 1 písm. a)',
					target: '§ 135 ods. 2',
					kind: 'Chybný textový odkaz',
					explanation:
						'Definícia malého množstva omamnej látky odkazuje na „§ 135 ods. 2“. Paragraf 135 sa však v konsolidovanom znení Trestného zákona po jeho nahradení ustanoveniami § 135a až 135d už nenachádza.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/2005/300/'
				},
				{
					iri: '2005/301',
					citation: '301/2005 Z. z.',
					name: 'Trestný poriadok',
					site: '§ 567a ods. 1',
					target: '§ 12 ods. 1 písm. b)',
					kind: 'Nefunkčný odkaz v Slov-Lexe',
					explanation:
						'Obsahuje označený hypertextový odkaz na kotvu #paragraf-12.odsek-1.pismeno-b, ktorá v účinnom znení Trestného poriadku neexistuje.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/2005/301/'
				},
				{
					iri: '1964/40',
					citation: '40/1964 Zb.',
					name: 'Občiansky zákonník',
					site: '§ 20a ods. 4',
					target: '513/1991 · #likvidacia_spolocnosti',
					kind: 'Nefunkčná medzizákonná kotva',
					explanation:
						'Odkazuje na „likvidácia spoločnosti“ v Obchodnom zákone 513/1991, no kotva #likvidacia_spolocnosti v jeho účinnom znení neexistuje — hypertextový odkaz zo Slov-Lexu tak vedie do prázdna.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/1964/40/'
				},
				{
					iri: '1991/455',
					citation: '455/1991 Zb.',
					name: 'Živnostenský zákon',
					site: '§ 80e',
					target: '§ 80e (dvakrát)',
					kind: 'Duplicitné označenie paragrafu',
					explanation:
						'Paragraf § 80e sa v účinnom znení vyskytuje dvakrát s rovnakou kotvou, takže naň nemožno jednoznačne odkazovať.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/1991/455/'
				},
				{
					iri: '1976/50',
					citation: '50/1976 Zb.',
					name: 'Stavebný zákon (1976)',
					site: '526 aktívnych odkazov',
					target: 'Zrušený predpis',
					kind: 'Odkaz na zrušený zákon',
					explanation:
						'Najčastejšie citovaný zrušený predpis v platnom slovenskom práve — v účinných zákonoch, vyhláškach a poznámkach pod čiarou naň stále smeruje 526 odkazov.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/1976/50/'
				}
			] satisfies NotableCopy[]
		},
		corpus: {
			title: 'Zloženie korpusu a matica dôkazov',
			desc: (amending: string, hist: string) =>
				`Všetky čísla sú vygenerované deterministicky zo Slov-Lexu. Novelizačné články v zmiešaných zákonoch (${amending} článkov) a výslovne historické odkazy „v znení účinnom do…“ (${hist}) sú oddelené, aby nespôsobovali falošné hlásenia.`,
			byKindTitle: 'Formalizované predpisy podľa druhu',
			kindLabels: {
				vyhlaska: 'Vyhlášky',
				zakon: 'Zákony',
				nariadenie: 'Nariadenia vlády',
				opatrenie: 'Opatrenia',
				ustavny_zakon: 'Ústavné zákony'
			} as Record<string, string>,
			matrixTitle: 'Matica strojových dôkazov',
			matrixColCheck: 'Trieda kontroly',
			matrixColChecked: 'Overené',
			matrixColFindings: 'Nálezy',
			matrixRows: {
				taggedInt: 'Označené vnútorné odkazy',
				taggedFn: 'Odkazy na poznámky pod čiarou',
				taggedExt: 'Označené externé odkazy v Zbierke',
				repealedExt: 'Externé odkazy → zrušené predpisy',
				plainInt: 'Neoznačené textové vnútorné odkazy',
				crossAnchor: 'Medzizákonné kotvy medzi predpismi',
				plainExt: 'Neoznačené textové externé citácie',
				dups: 'Duplicitné označenia paragrafov'
			},
			decadeTitle: 'Textové vnútorné chyby podľa desaťročia prijatia',
			decadeNote: (pre: string, post: string) =>
				`Federálne československé predpisy spred roku 1993 (vrátane zákonov Českej národnej rady vedených v Slov-Lexe ako účinné) tvoria ${pre} záznamov; zákony Slovenskej republiky od roku 1993 tvoria ${post} záznamov.`,
			legendPre: 'Pred 1993 (ČSR)',
			legendPost: 'Od 1993 (SR)',
			crossTitle: 'Cieľové predpisy s najväčším počtom nefunkčných medzizákonných odkazov',
			crossDesc: (n: string) =>
				`${n} nefunkčných fragmentových odkazov medzi dvoma účinnými predpismi — cieľový predpis takú kotvu vôbec neobsahuje.`,
			crossColTarget: 'Cieľový predpis',
			crossColFaults: 'Nefunkčné odkazy',
			crossColCiting: 'Citujúce predpisy'
		},
		explorer: {
			title: 'Register chýb a odkazov',
			desc: (n: string) =>
				`Prehľadávajte všetky strojovo overené chyby a odkazy na zrušené zákony naprieč ${n} účinnými predpismi. Kliknutím na citáciu otvoríte oficiálne znenie v Slov-Lexe.`,
			tabs: {
				cross_anchor: 'Medzizákonné odkazy',
				plainCross: 'Neoznačené medzizákonné',
				internal: 'Označené vnútorné',
				plain_internal: 'Textové vnútorné',
				repealed: 'Zrušené zákony',
				duplicates: 'Duplicitné §',
				plain_external: 'Textové externé'
			},
			searchPlaceholder: 'Hľadať podľa čísla (napr. 300/2005), názvu alebo §…',
			era: {
				post1993: (n: string) => `SR od 1993 (${n})`,
				all: (n: string) => `Všetky (${n})`,
				pre1993: 'ČSR pred 1993'
			},
			loading: 'Načítavam overené tabuľky chýb…',
			empty: (q: string) => `Žiadne záznamy pre „${q}“.`,
			errorPrefix: 'Nepodarilo sa načítať dáta: ',
			cols: {
				statute: 'Predpis',
				title: 'Názov',
				site: 'Miesto odkazu',
				citingStatute: 'Citujúci predpis',
				targetStatute: 'Cieľový predpis',
				missingAnchor: 'Chýbajúca kotva',
				missingTarget: 'Chýbajúci cieľ',
				repealedStatute: 'Zrušený predpis',
				activeRefs: 'Aktívne odkazy',
				citingLaws: 'Citujúce zákony',
				sampleCiters: 'Príklady citujúcich',
				ctx: 'Kontext',
				dupLabel: 'Duplicitné označenie',
				domAnchor: 'Kotva DOM',
				unresolvedCitation: 'Nenájdená citácia'
			},
			showing: (from: string, to: string, total: string) => `Zobrazené ${from}–${to} z ${total}`,
			prev: 'Predchádzajúca',
			next: 'Ďalšia',
			pageOf: (p: number, t: number) => `Strana ${p} / ${t}`
		},
		methodology: {
			title: 'Architektúra dôkazov a priebežná aktualizácia',
			desc: 'Projekt je navrhnutý tak, aby automaticky sledoval nové zákony, novely a zrušenia v Zbierke zákonov SR.',
			archTitle: 'Ako Lean 4 overí {totalRefs} odkazov',
			archBody:
				'Overenie prebieha v piatich vrstvách: SkLaw.Basic definuje dátové typy a strom IdxTree, SkLaw.Index obsahuje registre všetkých predpisov, SkLaw.Acts.* preveruje vnútorné odkazy každého predpisu, SkLaw.Cross.* páruje fragmentové kotvy medzi dvoma účinnými predpismi a piata vrstva SkLaw.PlainCross páruje neoznačené textové medzizákonné citácie § a ústavných článkov medzi predpismi Z. z. a Zb. Dáta sú označené noncomputable, aby ich jadro prijalo bez vyhodnotenia, a každý register je vyvážený binárny strom IdxTree String delený do @[noinline] podstromov. Každý odkaz nesie vopred vypočítanú bitovú cestu, takže by decide overí rozlíšenie v čase O(log N) (~15 krokov jadra) bez jediného sorry alebo native_decide.',
			plainCrossTitle: 'Piata vrstva: neoznačené medzizákonné citácie',
			plainCrossBody:
				'Piata vrstva SkLaw.PlainCross pokrýva {plainCrossRefs} neoznačených textových medzizákonných citácií § a ústavných článkov naprieč predpismi Zbierky Z. z. a Zb., z ktorých je {plainCrossFaults} nefunkčných v {plainCrossFaultyActs} citujúcich predpisoch (vrátane odkazu zákona č. 185/2002 Z. z. na neexistujúci čl. 141a ods. 5 písm. a) Ústavy SR). Každý záznam bol overený priamo voči surovému HTML zo Slov-Lexu s nulovým podielom falošných hlásení.',
			metaTitle: 'Meta-vety, dôkazy nečlenstva a brána axióm',
			metaBody:
				'Formálne meta-vety v SkLaw.Proofs ({metaTheorems}) dokazujú správnosť a úplnosť všetkých overovacích predikátov priamo v jadre Lean 4. Päť modulov SkLaw.Verify* dokazuje {nonMembershipProofs} vybraných chýb naprieč všetkými 5 triedami ako skutočné nečlenstvo cieľa (target ∉ tree.toList) vyčerpávajúcim memLinear — vrátane 9/9 označených vnútorných chýb a čl. 141a ods. 5 písm. a) Ústavy SR. Napokon SkLaw.AuditAxioms pri kompilácii prejde Lean.collectAxioms cez všetky importované vety a vynucuje bránu: nula sorryAx, nula native_decide a nula vlastných axióm.',
			syncTitle: 'Automatické sledovanie zmien v zákone',
			syncBody:
				'Prírastkový synchronizátor (tools/sync_slovlex.py) kontroluje nové ročníky, nedávne predpisy, novelizácie a zrušenia na static.slov-lex.sk, nanovo vygeneruje moduly Lean 4, overí všetky vety cez lake build, zapíše nový bod do histórie a cez plánovaný GitHub Actions workflow každý týždeň aktualizuje túto stránku.',
			historyTitle: 'História snímok',
			historyNote: 'Každá plánovaná aktualizácia pridá overený záznam, čo umožňuje sledovať vývoj kvality legislatívy v čase.',
			historyCols: {
				date: 'Dátum',
				acts: 'Predpisy',
				sections: 'Paragrafy',
				tagged: 'Označené',
				plain: 'Textové',
				cross: 'Medzizákonné',
				repealed: 'Zrušené'
			}
		},
		footer: {
			project: 'Slovenské právo v Lean 4',
			source: 'Údaje z oficiálneho portálu',
			verified: 'Overené v Lean 4.23.0',
			snapshot: 'Stav k'
		}
	},
	en: {
		pageTitle: 'Lean Slovak Law — Formal Verification of Zbierka zákonov SR',
		brandTitle: 'Lean Slovak Law',
		brandSub: 'Zbierka zákonov SR · Formal Verification',
		nav: {
			overview: 'Overview',
			corpus: 'Corpus',
			explorer: 'Fault Register',
			methodology: 'Methodology'
		},
		openFullRegister: (n: string) => `Browse full register (${n} findings)`,
		notableSubtitleCount: (n: string) => `6 selected examples out of ${n} internal faults`,
		plainCrossEntry: (faults: string, refs: string, acts: string) =>
			`Untagged cross-law § — ${faults} faults among ${refs} citations (${acts} citing acts)`,
		proofNote: (meta: string, nonMembership: string) =>
			`${meta} formal meta-theorems · ${nonMembership} non-membership proofs`,
		themeToDark: 'Switch to dark theme',
		themeToLight: 'Switch to light theme',
		hero: {
			title: 'Every active consolidated law of Slovakia, machine-checked by a theorem prover.',
			leadPre: 'We formalized all ',
			leadInstruments: ' in-force Slovak acts, decrees, and constitutional laws',
			leadMid: ' — spanning ',
			leadSections: ' sections and ',
			leadSubs: ' subdivisions — into Lean 4 structural data and proved ',
			leadTheorems: ' kernel-checked theorems across ',
			leadRefs: ' legal citations.',
			metaVerified: 'Lean 4.23.0 Kernel · 0 sorry',
			metaSnapshot: 'Snapshot',
			metaSource: 'Source: Slov-Lex'
		},
		kpi: {
			instruments: 'Active instruments',
			instrumentsSub: (total: string) => `of ${total} cataloged (1918–2026)`,
			refs: 'Kernel-checked refs',
			refsSub: (shards: string, theorems: string) => `${shards} shards · ${theorems} theorems`,
			dangling: 'Broken internal & cross-law refs',
			danglingSub: (tagged: string, cross: string, plainCross: string, modern: string) =>
				`${tagged} tagged · ${cross} cross-law · ${plainCross} untagged cross-law · ${modern} post-1993 plain`,
			crossSub: (checked: string, faults: string) =>
				`${faults} of ${checked} checked cross-statute links`,
			repealed: 'Refs to repealed laws',
			repealedSub: (targets: string) => `pointing to ${targets} repealed statutes`
		},
		notable: {
			title: 'Verified defects in core Slovak codes',
			desc: 'Concrete drafting errors in active Slovak statutes proved by the Lean 4 kernel and verified directly against official Slov-Lex HTML.',
			openSlovlex: 'Open on Slov-Lex',
			cases: [
				{
					iri: '2005/300',
					citation: '300/2005 Z. z.',
					name: 'Criminal Code (Trestný zákon)',
					site: '§ 39 ods. 3 písm. a)',
					target: '§ 425 ods. 2',
					kind: 'Plain-text internal fault',
					explanation:
						'Cites “neľudskosti podľa § 425 ods. 2” for extraordinary sentence reduction, but § 425 (Crimes against humanity) has no ods. 2 — it is a single unnumbered paragraph.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/2005/300/'
				},
				{
					iri: '2005/300',
					citation: '300/2005 Z. z.',
					name: 'Criminal Code (Trestný zákon)',
					site: '§ 135d ods. 1 písm. a)',
					target: '§ 135 ods. 2',
					kind: 'Plain-text internal fault',
					explanation:
						'The active drug-quantity threshold definition cites “v § 135 ods. 2”, but § 135 no longer exists in the consolidated Criminal Code after being replaced by § 135a–135d.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/2005/300/'
				},
				{
					iri: '2005/301',
					citation: '301/2005 Z. z.',
					name: 'Criminal Procedure Code (Trestný poriadok)',
					site: '§ 567a ods. 1',
					target: '§ 12 ods. 1 písm. b)',
					kind: 'Broken Slov-Lex link',
					explanation:
						'Carries a tagged hyperlink pointing to #paragraf-12.odsek-1.pismeno-b, which does not exist in the consolidated Criminal Procedure Code.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/2005/301/'
				},
				{
					iri: '1964/40',
					citation: '40/1964 Zb.',
					name: 'Civil Code (Občiansky zákonník)',
					site: '§ 20a ods. 4',
					target: '513/1991 · #likvidacia_spolocnosti',
					kind: 'Broken cross-statute anchor',
					explanation:
						'Links to “likvidácia spoločnosti” in Commercial Code 513/1991, but the anchor #likvidacia_spolocnosti does not exist in its consolidated text, so the Slov-Lex hyperlink leads nowhere.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/1964/40/'
				},
				{
					iri: '1991/455',
					citation: '455/1991 Zb.',
					name: 'Trade Licensing Act (Živnostenský zákon)',
					site: '§ 80e',
					target: '§ 80e (twice)',
					kind: 'Duplicate section designation',
					explanation:
						'Section § 80e appears twice in the consolidated text with the same anchor, so it cannot be referenced unambiguously.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/1991/455/'
				},
				{
					iri: '1976/50',
					citation: '50/1976 Zb.',
					name: '1976 Building Act (Stavebný zákon)',
					site: '526 active references',
					target: 'Repealed statute',
					kind: 'Repealed external reference',
					explanation:
						'The most frequently cited repealed statute in live Slovak law, still referenced 526 times across active laws, regulations, and footnotes.',
					url: 'https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/1976/50/'
				}
			] satisfies NotableCopy[]
		},
		corpus: {
			title: 'Corpus composition & proof matrix',
			desc: (amending: string, hist: string) =>
				`All figures are generated deterministically from official Slov-Lex HTML. Amending articles in mixed omnibus acts (${amending} articles) and explicit historical-version citations (${hist}) are separated out to eliminate false positives.`,
			byKindTitle: 'Formalized instruments by kind',
			kindLabels: {
				vyhlaska: 'Ministerial decrees (Vyhlášky)',
				zakon: 'Acts of Parliament (Zákony)',
				nariadenie: 'Government regulations (Nariadenia vlády)',
				opatrenie: 'Measures (Opatrenia)',
				ustavny_zakon: 'Constitutional acts (Ústavné zákony)'
			} as Record<string, string>,
			matrixTitle: 'Kernel proof matrix',
			matrixColCheck: 'Check class',
			matrixColChecked: 'Checked',
			matrixColFindings: 'Findings',
			matrixRows: {
				taggedInt: 'Tagged internal links',
				taggedFn: 'Tagged footnote links',
				taggedExt: 'Tagged external catalog links',
				repealedExt: 'External links → repealed acts',
				plainInt: 'Plain-text internal citations',
				crossAnchor: 'Cross-statute fragment anchors',
				plainExt: 'Plain-text external citations',
				dups: 'Duplicate section designations'
			},
			decadeTitle: 'Plain-text internal faults by enactment decade',
			decadeNote: (pre: string, post: string) =>
				`Pre-1993 federal Czechoslovak acts (including Czech National Council laws still marked active in Slov-Lex) account for ${pre} rows; post-1993 Slovak Republic acts account for ${post} rows.`,
			legendPre: 'Pre-1993 (CS)',
			legendPost: 'Post-1993 (SK)',
			crossTitle: 'Target statutes with the most broken incoming cross-statute links',
			crossDesc: (n: string) =>
				`${n} broken fragment links between two active statutes — the target act contains no such anchor at all.`,
			crossColTarget: 'Target statute',
			crossColFaults: 'Broken links',
			crossColCiting: 'Citing statutes'
		},
		explorer: {
			title: 'Fault & reference register',
			desc: (n: string) =>
				`Search every kernel-proved defect and repealed-statute citation across ${n} active instruments. Click any citation to open the official text on Slov-Lex.`,
			tabs: {
				cross_anchor: 'Cross-statute anchors',
				plainCross: 'Untagged cross-law §',
				internal: 'Tagged internal',
				plain_internal: 'Plain-text internal',
				repealed: 'Repealed laws cited',
				duplicates: 'Duplicate sections',
				plain_external: 'Plain-text external'
			},
			searchPlaceholder: 'Search by act (e.g. 300/2005), title, or §…',
			era: {
				post1993: (n: string) => `Post-1993 SK (${n})`,
				all: (n: string) => `All (${n})`,
				pre1993: 'Pre-1993 CS'
			},
			loading: 'Loading verified fault tables…',
			empty: (q: string) => `No matching entries for “${q}”.`,
			errorPrefix: 'Failed to load dataset: ',
			cols: {
				statute: 'Statute',
				title: 'Title',
				site: 'Citing site',
				citingStatute: 'Citing statute',
				targetStatute: 'Target statute',
				missingAnchor: 'Missing anchor',
				missingTarget: 'Missing target',
				repealedStatute: 'Repealed statute',
				activeRefs: 'Active refs',
				citingLaws: 'Citing laws',
				sampleCiters: 'Sample citing laws',
				ctx: 'Context',
				dupLabel: 'Duplicate label',
				domAnchor: 'DOM anchor',
				unresolvedCitation: 'Unresolved citation'
			},
			showing: (from: string, to: string, total: string) => `Showing ${from}–${to} of ${total}`,
			prev: 'Previous',
			next: 'Next',
			pageOf: (p: number, t: number) => `Page ${p} / ${t}`
		},
		methodology: {
			title: 'Kernel architecture & continuous sync',
			desc: 'Built to stay synchronized with Zbierka zákonov SR automatically as Parliament enacts new laws and amendments.',
			archTitle: 'How Lean 4 checks {totalRefs} references',
			archBody:
				'Verification runs in five layers: SkLaw.Basic defines the data types and the IdxTree, SkLaw.Index holds the catalog registers, SkLaw.Acts.* checks every internal reference of each act, SkLaw.Cross.* resolves fragment anchors between two active statutes, and a fifth layer, SkLaw.PlainCross, resolves untagged plain-text cross-statute § and constitutional-article citations across Z. z. and Zb. acts. The data is marked noncomputable so the kernel accepts it without evaluation, and every register is a balanced IdxTree String split into @[noinline] subtrees. Each reference carries its bit-path witness, so by decide verifies every resolution in O(log N) (~15 kernel steps) with zero sorry and zero native_decide.',
			plainCrossTitle: 'Layer 5: untagged cross-statute citations',
			plainCrossBody:
				'Layer 5 (SkLaw.PlainCross) covers {plainCrossRefs} untagged plain-text cross-statute § and constitutional-article citations across Z. z. and Zb. acts; {plainCrossFaults} are broken across {plainCrossFaultyActs} citing acts (including Judicial Council Act 185/2002 Z. z. citing nonexistent Art. 141a(5)(a) of the Slovak Constitution). Every finding was verified directly against the raw Slov-Lex HTML with a 0% false-positive rate.',
			metaTitle: 'Meta-theorems, non-membership proofs, and the axiom gate',
			metaBody:
				'Formal meta-theorems in SkLaw.Proofs ({metaTheorems}) prove the soundness and completeness of every kernel checker predicate directly in Lean 4. Five SkLaw.Verify* modules prove {nonMembershipProofs} defects across all 5 fault classes as true non-membership (target ∉ tree.toList) via exhaustive memLinear — including 9/9 tagged internal faults and Art. 141a(5)(a) of the Slovak Constitution. Finally, SkLaw.AuditAxioms runs Lean.collectAxioms over imported theorems at compile time and enforces a hard gate: zero sorryAx, zero native_decide, and zero custom axioms.',
			syncTitle: 'Keeping up with future laws',
			syncBody:
				'An incremental updater (tools/sync_slovlex.py) checks new years, recent acts, amendments, and repeals on static.slov-lex.sk, regenerates the Lean 4 shards, verifies all proofs with lake build, appends a snapshot to history, and rebuilds this static site automatically via weekly GitHub Actions.',
			historyTitle: 'Snapshot history',
			historyNote: 'Every scheduled sync appends a verified snapshot so legislative defects can be tracked over time.',
			historyCols: {
				date: 'Date',
				acts: 'Acts',
				sections: 'Sections',
				tagged: 'Tagged',
				plain: 'Plain',
				cross: 'Cross-law',
				repealed: 'Repealed'
			}
		},
		footer: {
			project: 'Lean Slovak Law',
			source: 'Data from official',
			verified: 'Verified with Lean 4.23.0',
			snapshot: 'Snapshot'
		}
	}
} as const;
