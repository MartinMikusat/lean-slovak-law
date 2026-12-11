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
			metaTitle: 'Meta-vety, 100 % dôkazy nečlenstva a brána axióm',
			metaBody:
				'Formálne meta-vety v SkLaw.Proofs a SkLaw.GapCert ({metaTheorems}) dokazujú správnosť a úplnosť overovacích predikátov aj O(log N) certifikátov medzier v utriedených stromoch. Moduly SkLaw.VerifyGaps.* a SkLaw.Verify* dokazujú {nonMembershipProofs} vetami skutočné nečlenstvo (target ∉ tree.toList) pre 100 % všetkých {uniqueTargetsCertified} chýbajúcich cieľov naprieč všetkými 5 triedami chýb — bez závislosti na správnosti Python ciest. Napokon SkLaw.AuditAxioms pri kompilácii cez Lean.collectAxioms vynucuje bránu: nula sorryAx, nula native_decide a nula vlastných axióm.',
			syncTitle: 'Automatické sledovanie zmien v zákone',
			syncBody:
				'Prírastkový synchronizátor (tools/sync_slovlex.py) kontroluje nové ročníky, nedávne predpisy, novelizácie a zrušenia na static.slov-lex.sk, nanovo vygeneruje moduly Lean 4, overí všetky vety cez lake build, zapíše nový bod do histórie a cez plánovaný GitHub Actions workflow každý týždeň aktualizuje túto stránku.',
			telemetryLine: (modules: string, theorems: string, rss: string) =>
				`${modules} modulov Lean 4 · ${theorems} viet · špičková pamäť ${rss} MB RSS`,
			precisionTitle: 'Stratifikovaný audit právnej presnosti',
			precisionDesc:
				'Deterministická stratifikovaná vzorka (seed 20261210) overená priamo voči surovému HTML zo Slov-Lexu oddeľuje chyby parsera od skutočných legislatívnych chýb v normatívnom texte, poznámok pod čiarou a prechodných ustanovení.',
			precisionKpiParser: 'Presnosť parsera (HTML)',
			precisionKpiParserSub: (k: string, n: string) => `${k} / ${n} skutočne chýba v HTML (0 % falošných hlásení)`,
			precisionKpiSubst: 'Vážená vecná presnosť',
			precisionKpiSubstSub: (lo: string, hi: string) => `95 % interval spoľahlivosti: ${lo}–${hi}`,
			precisionCols: {
				stratum: 'Strata',
				pop: 'Populácia N',
				sample: 'Vzorka n',
				parser: 'Parser (HTML)',
				substantive: 'Vecná chyba',
				ci: 'Wilson 95 % IS'
			},
			precisionStrata: {
				A: 'A · Medzizákonné kotvy (SR ≥ 1993)',
				B: 'B · Medzizákonné kotvy (ČSR < 1993)',
				C: 'C · Textové vnútorné (SR ≥ 1993)',
				D: 'D · Textové vnútorné (ČSR < 1993)',
				E: 'E · Označené vnútorné (úplný cenzus)',
				F: 'F · Neoznačené medzizákonné § (úplný cenzus)'
			} as Record<string, string>,
			precisionFootnote:
				'Vecná chyba = odkaz v normatívnom texte na odstránený paragraf alebo chýbajúce podčlenenie (bez poznámok pod čiarou, prechodných/záverečných ustanovení a posunu DOM kotiev).',
			l3Title: 'Pilot L3: spustiteľné pravidlá Zákonníka práce',
			l3Desc:
				'Nad rámec štrukturálnej a odkazovej verifikácie (L1–L2) formalizuje modul SkLaw.Rules.LabourCode priamo normatívnu logiku §§ 62 a 76 Zákonníka práce (311/2001 Z. z.) voči doslovnému zneniu zo Slov-Lexu.',
			l3Badge: (total: string, general: string, boundary: string) =>
				`${total} viet v jadre Lean 4 (${general} všeobecných · ${boundary} hraničných)`,
			l3OpenSlovlex: 'Otvoriť 311/2001 Z. z. v Slov-Lexe',
			l3Items: [
				{
					ref: '§ 62 ods. 2–6',
					title: 'Minimálna výpovedná doba a monotónnosť',
					body: 'Dokazuje pre každú dĺžku trvania pracovného pomeru, že minimálna výpovedná doba leží vždy v rozmedzí 1 až 3 mesiace, neklesá s odpracovanými rokmi a pri výpovedi zamestnanca (§ 62 ods. 6) sa zhoduje so všeobecnou dobou zamestnávateľa (§ 62 ods. 4).'
				},
				{
					ref: '§ 76 ods. 1 vs. ods. 2',
					title: 'Dohoda vždy prevyšuje výpoveď presne o 1 mesačný zárobok',
					body: 'Veta severance_agreement_strictly_dominates_notice dokazuje pre ľubovoľný počet odpracovaných rokov, že odstupné pri skončení dohodou z organizačných alebo zdravotných dôvodov je vždy presne o jeden priemerný mesačný zárobok vyššie než pri výpovedi.'
				},
				{
					ref: '§ 62 + § 76',
					title: 'Súčet výpovednej doby a odstupného',
					body: 'Presne charakterizuje ekonomický kompromis oboch ciest: pri dĺžke pomeru pod 1 rok sa celkový počet mesiacov zhoduje, pri 1–4 rokoch vedie výpoveď o 1 mesiac a od 5 rokov o 2 mesiace.'
				},
				{
					ref: '§ 76 ods. 3 & ods. 5',
					title: '10-násobok pri pracovnom úraze a výluky',
					body: 'Dokazuje, že 10-násobné odstupné pri pracovnom úraze alebo chorobe z povolania dominuje všetkým ostatným sadzbám, pri zavinení zamestnanca alebo alkohole klesá na nulu a pri prechode práv na iného zamestnávateľa (§ 76 ods. 5) odstupné nevzniká.'
				}
			],
			l3TaxTitle: 'Pilot L3: Zákon o dani z príjmov (595/2003 Z. z.)',
			l3TaxDesc:
				'Modul SkLaw.Rules.TaxAct formalizuje sedem jadier Zákona o dani z príjmov v presnej celočíselnej aritmetike (eurocenty a desatiny životného minima, bez plávajúcej desatinnej čiarky) priamo podľa znenia zo Slov-Lexu.',
			l3TaxOpenSlovlex: 'Otvoriť 595/2003 Z. z. v Slov-Lexe',
			l3TaxItems: [
				{
					ref: '§ 11 ods. 2 & 3',
					title: 'Spojitosť nezdaniteľných častí a skryté hrby hraničnej sadzby (25,33 % a 33,33 %)',
					body: 'Dokazuje presnú spojitosť krátenia NČZD na daňovníka (91,8× → 154,8× ŽM) aj na manžela/ku (154,8× → 212,4× ŽM) a dokazuje, že 1/3 krátenie vytvára efektívnu hraničnú sadzbu 25,33 % (vyššiu než 25 % pásmo nad 154,8× ŽM) a pri manželovi/ke až 33,33 % (vyššiu než 30 % pásmo nad 212,4× ŽM).'
				},
				{
					ref: '§ 15 písm. a) & b)',
					title: 'Progresívna daň FO (19–35 %) a útesy pri 100 000 € a 5 000 000 €',
					body: 'Dokazuje monotónnosť a spojitosť 19 % / 25 % / 30 % / 35 % pásiem, útes SZČO pri 100 000 € (15 % → ≥19 %) aj útesy PO pri 100 000 € (10 % → 21 %, viac než zdvojnásobenie dane) a 5 000 000 € (21 % → 24 %) s konkrétnymi protipríkladmi poklesu čistého zisku.'
				},
				{
					ref: '§ 46b & § 46a',
					title: 'Minimálna daň PO (340–11 520 €) a 17 € bagateľná výnimka FO',
					body: 'Dokazuje všetkých 5 pásiem minimálnej dane PO (340 / 960 / 1 920 / 3 840 / 11 520 € s presnými 2× a 3× skokmi), presné polovičné zníženie pri ≥20 % ZŤP zamestnancoch, alikvotné krátenie pod 12 mesiacov, zákon zachovania zápočtu aj bagateľnú hranicu 17 € / 50 % NČZD pre FO.'
				},
				{
					ref: '§ 33 & § 43',
					title: 'Daňový bonus na dieťa (22 + 7k %) a zrážkové sadzby (7–54 %)',
					body: 'Dokazuje vekové schody bonusu v 15 a 18 rokoch (100 € → 50 € → 0 €), uzavretý vzorec stropu 22 + 7k % (saturácia na 64 %), zákon zachovania preplatku aj dominanciu 35 % sadzby pre nespolupracujúce štáty a 54 % osobitnej sadzby.'
				}
			],
			l3CrimTitle: 'Pilot L3: Trestný zákon (300/2005 Z. z.)',
			l3CrimDesc:
				'Modul SkLaw.Rules.CriminalCode formalizuje kľúčové pravidlá kategorizácie trestných činov, úprav trestných sadzieb a hraníc škody (po reforme 2024) v presných mesiacoch a eurách priamo zo Slov-Lexu.',
			l3CrimOpenSlovlex: 'Otvoriť 300/2005 Z. z. v Slov-Lexe',
			l3CrimItems: [
				{
					ref: '§ 10 & § 11',
					title: 'Kategorizácia činov: prečin, zločin a obzvlášť závažný zločin',
					body: 'Dokazuje úplné a disjunktné rozdelenie všetkých trestných činov (nedbanlivosť je vždy prečin; úmysel nad 5 rokov je zločin; dolná hranica ≥ 10 rokov je obzvlášť závažný zločin) a monotónnosť triedy voči hornej hranici.'
				},
				{
					ref: '§ 38 ods. 3, 4 & 6',
					title: 'Recidíva: zvýšenie dolnej hranice o 1/3 a 1/2 v rámci sadzby',
					body: 'Dokazuje, že pri opätovnom spáchaní zločinu (+1/3 rozpätia) a obzvlášť závažného zločinu (+1/2 rozpätia, bez súbehu s ods. 3) zostáva upravená dolná hranica vždy v rámci zákonnej sadzby a zachováva usporiadanie prečin ≤ zločin ≤ obzvlášť závažný zločin.'
				},
				{
					ref: '§ 39 ods. 3 & § 41',
					title: 'Mimoriadne zníženie trestu (6 mes.–20 r.) a asperačná zásada (strop 25 r.)',
					body: 'Dokazuje prísne zníženie dolnej hranice pri § 39 ods. 3 písm. b)–e) a zachovanie platného intervalu úhrnného trestu (§ 41 ods. 1–2) pri zvýšení hornej hranice o 1/3 so stropom 25 rokov (300 mesiacov).'
				},
				{
					ref: '§ 125 ods. 1',
					title: 'Hranice škody (700 € / 20 000 € / 250 000 € / 650 000 €)',
					body: 'Dokazuje monotónnosť a presné ostré prechody medzi malou, väčšou, značnou škodou a škodou veľkého rozsahu na hraniciach 700/701 €, 20 000/20 001 €, 250 000/250 001 € a 650 000/650 001 €.'
				}
			],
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
			metaTitle: 'Meta-theorems, 100% non-membership proofs & axiom gate',
			metaBody:
				'Formal meta-theorems in SkLaw.Proofs and SkLaw.GapCert ({metaTheorems}) prove the soundness and completeness of every kernel checker predicate and O(log N) sorted-tree gap certificate. SkLaw.VerifyGaps.* and SkLaw.Verify* prove {nonMembershipProofs} non-membership theorems certifying 100% of all {uniqueTargetsCertified} missing targets (target ∉ tree.toList) across all 5 fault classes — removing any remaining trust in Python witness-path omission. Finally, SkLaw.AuditAxioms runs Lean.collectAxioms at compile time enforcing zero sorryAx, zero native_decide, and zero custom axioms.',
			syncTitle: 'Keeping up with future laws',
			syncBody:
				'An incremental updater (tools/sync_slovlex.py) checks new years, recent acts, amendments, and repeals on static.slov-lex.sk, regenerates the Lean 4 shards, verifies all proofs with lake build, appends a snapshot to history, and rebuilds this static site automatically via weekly GitHub Actions.',
			telemetryLine: (modules: string, theorems: string, rss: string) =>
				`${modules} Lean 4 modules · ${theorems} theorems · ${rss} MB peak child RSS`,
			precisionTitle: 'Stratified legal-precision audit',
			precisionDesc:
				'A deterministic seeded sample (seed 20261210) audited directly against raw Slov-Lex HTML separates parser accuracy from substantive drafting defects in operative text, footnotes, and transitional clauses.',
			precisionKpiParser: 'Parser precision (raw HTML)',
			precisionKpiParserSub: (k: string, n: string) => `${k} / ${n} verified absent in HTML (0% parser false positives)`,
			precisionKpiSubst: 'Weighted substantive precision',
			precisionKpiSubstSub: (lo: string, hi: string) => `95% confidence interval: ${lo}–${hi}`,
			precisionCols: {
				stratum: 'Stratum',
				pop: 'Population N',
				sample: 'Sample n',
				parser: 'Parser (HTML)',
				substantive: 'Substantive',
				ci: 'Wilson 95% CI'
			},
			precisionStrata: {
				A: 'A · Cross-statute anchors (SK ≥ 1993)',
				B: 'B · Cross-statute anchors (CS < 1993)',
				C: 'C · Plain-text internal (SK ≥ 1993)',
				D: 'D · Plain-text internal (CS < 1993)',
				E: 'E · Tagged internal (full census)',
				F: 'F · Untagged cross-law § (full census)'
			} as Record<string, string>,
			precisionFootnote:
				'Substantive defect = operative-body citation to a deleted section or missing subdivision (excluding footnotes, transitional/final clauses, and DOM container drift).',
			l3Title: 'L3 pilot: executable Slovak Labour Code rules',
			l3Desc:
				'Beyond structural and cross-reference verification (L1–L2), SkLaw.Rules.LabourCode models the operative rules of Slovak Labour Code (311/2001 Z. z.) §§ 62 and 76 directly against verbatim Slov-Lex text.',
			l3Badge: (total: string, general: string, boundary: string) =>
				`${total} kernel-checked theorems (${general} general · ${boundary} boundary)`,
			l3OpenSlovlex: 'Open 311/2001 Z. z. on Slov-Lex',
			l3Items: [
				{
					ref: '§ 62(2)–(6)',
					title: 'Minimum notice period & monotonicity',
					body: 'Proves for every tenure in years that the statutory notice period is bounded between 1 and 3 months, is monotonically non-decreasing in service length, and matches between employee notice (§ 62(6)) and general employer notice (§ 62(4)).'
				},
				{
					ref: '§ 76(1) vs. (2)',
					title: 'Agreement severance strictly dominates notice by +1 monthly wage',
					body: 'Theorem severance_agreement_strictly_dominates_notice proves for every tenure that severance upon mutual agreement for organizational or health grounds is always exactly one average monthly wage higher than upon employer notice.'
				},
				{
					ref: '§ 62 + § 76',
					title: 'Combined notice + severance trade-off',
					body: 'Characterizes the exact total-months trade-off across both routes: tied under 1 year of service, while notice yields +1 total month for 1–4 years and +2 total months from 5 years onward.'
				},
				{
					ref: '§ 76(3) & (5)',
					title: '10× occupational-injury floor & statutory exclusions',
					body: 'Proves that the 10× occupational-injury or disease multiplier dominates all other statutory tiers, drops to zero upon employee safety fault or intoxication, and is excluded on transfer of undertaking (§ 76(5)).'
				}
			],
			l3TaxTitle: 'L3 pilot: Slovak Income Tax Act (595/2003 Z. z.)',
			l3TaxDesc:
				'SkLaw.Rules.TaxAct formalizes seven core subsystems of the Income Tax Act in exact integer arithmetic (euro cents and tenths of the statutory subsistence minimum, zero floats) directly against official Slov-Lex text.',
			l3TaxOpenSlovlex: 'Open 595/2003 Z. z. on Slov-Lex',
			l3TaxItems: [
				{
					ref: '§ 11(2) & (3)',
					title: 'Allowance continuity & hidden marginal-rate humps (25.33% & 33.33%)',
					body: 'Proves exact continuity of the personal (91.8× → 154.8× SM) and spousal (154.8× → 212.4× SM) allowance phase-outs, and proves that the 1/3 clawback creates hidden effective marginal rates of 25.33% (> 25% next bracket) and 33.33% (> 30% next bracket).'
				},
				{
					ref: '§ 15(a) & (b)',
					title: 'Progressive PIT (19–35%) & revenue cliffs at €100,000 and €5,000,000',
					body: 'Proves monotonicity and continuity of the 19% / 25% / 30% / 35% schedule, the €100,000 SZČO cliff (15% → ≥19%), and corporate cliffs at €100,000 (10% → 21%, more than doubling tax) and €5,000,000 (21% → 24%) with explicit net-profit-drop witnesses.'
				},
				{
					ref: '§ 46b & § 46a',
					title: 'Corporate minimum tax (€340–€11,520) & €17 individual de minimis rule',
					body: 'Proves all 5 corporate minimum-tax tiers (€340 / €960 / €1,920 / €3,840 / €11,520 with exact 2× and 3× steps), exact halving for ≥20% disabled workforces, short-period pro-rata, carry-forward conservation, and the €17 / 50%-allowance individual exemption.'
				},
				{
					ref: '§ 33 & § 43',
					title: 'Child tax bonus (22 + 7k%) & withholding / special rates (7–54%)',
					body: 'Proves exact age cliffs at 15 and 18 (€100 → €50 → €0), the closed-form 22 + 7k% tax-base cap (saturating at 64%), refund conservation, and dominance of the 35% non-cooperative withholding rate and 54% special rate.'
				}
			],
			l3CrimTitle: 'L3 pilot: Slovak Criminal Code (300/2005 Z. z.)',
			l3CrimDesc:
				'SkLaw.Rules.CriminalCode formalizes offense classification, recidivism and extraordinary sentencing bounds, aggregate asperation, and 2024 damage thresholds in exact integer months and euros from Slov-Lex.',
			l3CrimOpenSlovlex: 'Open 300/2005 Z. z. on Slov-Lex',
			l3CrimItems: [
				{
					ref: '§ 10 & § 11',
					title: 'Offense classification: misdemeanour, felony & especially serious felony',
					body: 'Proves an exhaustive, mutually exclusive partition of all offenses (negligence is always prečin; intentional >5y is zločin; statutory floor ≥10y is obzvlášť závažný zločin) and monotonicity in the statutory upper bound.'
				},
				{
					ref: '§ 38(3), (4) & (6)',
					title: 'Recidivism floor adjustments (+1/3 and +1/2 within statutory range)',
					body: 'Proves that repeat-offender floor increases (+1/3 span for zločin; +1/2 span for obzvlášť závažný zločin, excluding § 38(3)) always remain bounded within the statutory range and preserve the ordering prečin ≤ zločin ≤ obzvlášť závažný zločin.'
				},
				{
					ref: '§ 39(3) & § 41',
					title: 'Extraordinary reduction floors (6m–20y) & 1/3 asperation (25y cap)',
					body: 'Proves strict floor reduction under § 39(3)(b)–(e) and valid-range preservation for aggregate sentences (§ 41(1)–(2)) under the 1/3 asperation rule capped at 25 years (300 months).'
				},
				{
					ref: '§ 125(1)',
					title: 'Statutory damage thresholds (€700 / €20k / €250k / €650k)',
					body: 'Proves monotonicity and exact strict-inequality cliffs across small, larger, substantial, and large-scale damage at €700/701, €20,000/20,001, €250,000/250,001, and €650,000/650,001.'
				}
			],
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
