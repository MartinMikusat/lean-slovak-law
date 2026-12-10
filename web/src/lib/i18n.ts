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
		notableSubtitleCount: (n: string) => `4 vybrané príklady z ${n} nájdených vnútorných chýb`,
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
			dangling: 'Nefunkčné vnútorné odkazy',
			danglingSub: (tagged: string, modern: string) => `${tagged} označených · ${modern} v zákonoch od 1993`,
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
				dups: 'Duplicitné označenia paragrafov'
			},
			decadeTitle: 'Textové vnútorné chyby podľa desaťročia prijatia',
			decadeNote: (pre: string, post: string) =>
				`Federálne československé predpisy spred roku 1993 (vrátane zákonov Českej národnej rady vedených v Slov-Lexe ako účinné) tvoria ${pre} záznamov; zákony Slovenskej republiky od roku 1993 tvoria ${post} záznamov.`,
			legendPre: 'Pred 1993 (ČSR)',
			legendPost: 'Od 1993 (SR)'
		},
		explorer: {
			title: 'Register chýb a odkazov',
			desc: (n: string) =>
				`Prehľadávajte všetky strojovo overené chyby a odkazy na zrušené zákony naprieč ${n} účinnými predpismi. Kliknutím na citáciu otvoríte oficiálne znenie v Slov-Lexe.`,
			tabs: {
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
			archTitle: 'Ako Lean 4 overí 277 602 odkazov',
			archBody:
				'Lineárne vyhľadávanie v zozname 25 922 zákonov v jadre Lean 4 vyčerpá pamäť. Každý register (allActsTree, repealedActsTree, anchorTree a footnoteTree) preto generujeme ako vyvážený binárny strom (IdxTree String) rozdelený do @[noinline] podstromov. Každý odkaz nesie vopred vypočítanú bitovú cestu, takže taktika by decide overí každý odkaz v čase O(log N) (~15 krokov jadra) bez jediného sorry alebo native_decide.',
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
		notableSubtitleCount: (n: string) => `4 selected examples out of ${n} internal faults`,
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
			dangling: 'Dangling internal refs',
			danglingSub: (tagged: string, modern: string) => `${tagged} tagged · ${modern} in post-1993 acts`,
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
				dups: 'Duplicate section designations'
			},
			decadeTitle: 'Plain-text internal faults by enactment decade',
			decadeNote: (pre: string, post: string) =>
				`Pre-1993 federal Czechoslovak acts (including Czech National Council laws still marked active in Slov-Lex) account for ${pre} rows; post-1993 Slovak Republic acts account for ${post} rows.`,
			legendPre: 'Pre-1993 (CS)',
			legendPost: 'Post-1993 (SK)'
		},
		explorer: {
			title: 'Fault & reference register',
			desc: (n: string) =>
				`Search every kernel-proved defect and repealed-statute citation across ${n} active instruments. Click any citation to open the official text on Slov-Lex.`,
			tabs: {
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
			archTitle: 'How Lean 4 checks 277,602 references',
			archBody:
				'Linear list scans over 25,922 statutes inside Lean’s kernel exhaust memory. Instead, every index (allActsTree, repealedActsTree, anchorTree, and footnoteTree) is emitted as a balanced binary tree (IdxTree String) split into @[noinline] subtrees. Each reference carries its bit-path witness, so by decide verifies every resolution in O(log N) (~15 kernel steps) with zero sorry and zero native_decide.',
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
