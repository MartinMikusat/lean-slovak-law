<script lang="ts">
	import { onMount } from 'svelte';
	import { base } from '$app/paths';
	import summary from '$lib/data/summary.json';
	import { translations, type Lang } from '$lib/i18n';

	type TabKey = 'internal' | 'plain_internal' | 'repealed' | 'duplicates' | 'plain_external';
	type EraFilter = 'post1993' | 'all' | 'pre1993';
	type Theme = 'light' | 'dark';

	interface InternalFault {
		iri: string;
		year: number;
		citation: string;
		title: string;
		kind: string;
		site: string;
		target: string;
		url: string;
	}

	interface PlainInternalFault {
		iri: string;
		year: number;
		citation: string;
		title: string;
		kind: string;
		site: string;
		target: string;
	}

	interface DuplicateSection {
		iri: string;
		year: number;
		citation: string;
		title: string;
		kind: string;
		ctx: string;
		label: string;
		id: string;
		url: string;
	}

	interface PlainExternalFault {
		iri: string;
		year: number;
		citation: string;
		title: string;
		site: string;
		target: string;
		url: string;
	}

	interface RepealedTarget {
		iri: string;
		year: number;
		citation: string;
		title: string;
		kind: string;
		ref_count: number;
		citing_acts: number;
		sample_citers: string[];
		url: string;
	}

	interface FaultsBundle {
		internal_faults: InternalFault[];
		duplicate_sections: DuplicateSection[];
		plain_external_faults: PlainExternalFault[];
		plain_internal_faults: PlainInternalFault[];
		repealed_by_target: RepealedTarget[];
	}

	let lang = $state<Lang>('sk');
	let theme = $state<Theme>('light');
	const t = $derived(translations[lang]);

	const c = summary.counts;
	const totalKernelRefs =
		c.tagged_internal_refs +
		c.tagged_footnote_refs +
		c.tagged_external_refs +
		c.tagged_external_footnote_refs +
		c.plain_int_refs;
	const totalTheorems = c.instruments * 5;
	const maxDecadeCount = Math.max(...summary.plain_by_decade.map((d) => Number(d[1])), 1);

	const kindRows = $derived(
		Object.entries(c.by_kind)
			.sort((a, b) => b[1] - a[1])
			.map(([k, v]) => ({
				key: k,
				label: t.corpus.kindLabels[k] ?? k,
				count: v,
				pct: Math.round((v / c.instruments) * 1000) / 10
			}))
	);

	let activeTab = $state<TabKey>('internal');
	let eraFilter = $state<EraFilter>('post1993');
	let search = $state('');
	let page = $state(1);
	const pageSize = 25;

	let faults = $state<FaultsBundle | null>(null);
	let loadError = $state<string | null>(null);

	onMount(async () => {
		try {
			const savedLang = localStorage.getItem('sklaw-lang');
			if (savedLang === 'en' || savedLang === 'sk') lang = savedLang;
			const curTheme = document.documentElement.getAttribute('data-theme');
			if (curTheme === 'dark' || curTheme === 'light') {
				theme = curTheme;
			} else if (window.matchMedia('(prefers-color-scheme: dark)').matches) {
				theme = 'dark';
			}
		} catch {
			// ignore storage errors
		}

		try {
			const res = await fetch(`${base}/data/faults.json`);
			if (!res.ok) throw new Error(`HTTP ${res.status}`);
			faults = await res.json();
		} catch (e) {
			loadError = e instanceof Error ? e.message : 'Failed to load fault dataset';
		}
	});

	function setLang(next: Lang) {
		lang = next;
		document.documentElement.setAttribute('lang', next);
		try {
			localStorage.setItem('sklaw-lang', next);
		} catch {
			// ignore
		}
	}

	function toggleTheme() {
		const next: Theme = theme === 'light' ? 'dark' : 'light';
		theme = next;
		document.documentElement.setAttribute('data-theme', next);
		try {
			localStorage.setItem('sklaw-theme', next);
		} catch {
			// ignore
		}
	}

	function fmt(n: number): string {
		return n.toLocaleString(lang === 'sk' ? 'sk-SK' : 'en-US');
	}

	function fmtDate(iso: string): string {
		const [y, m, d] = iso.split('-');
		if (lang === 'sk' && y && m && d) return `${Number(d)}. ${Number(m)}. ${y}`;
		return iso;
	}

	function slovlexUrl(iri: string): string {
		const [y, num] = iri.split('/');
		return `https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/${y}/${num}/`;
	}

	function formatAnchor(a: string): string {
		const fnLabel = lang === 'sk' ? 'Poznámka ' : 'Footnote ';
		return a
			.replace(/^paragraf-/, '§ ')
			.replace(/\.odsek-/g, ' ods. ')
			.replace(/\.pismeno-/g, ' písm. ')
			.replace(/\.bod-/g, ' bod ')
			.replace(/^ustavnyclanok-/, 'Čl. ')
			.replace(/^poznamky\.poznamka-/, fnLabel);
	}

	function setTab(tab: TabKey) {
		activeTab = tab;
		page = 1;
	}

	const q = $derived(search.trim().toLowerCase());

	const filteredPlainInternal = $derived.by(() => {
		if (!faults) return [];
		return faults.plain_internal_faults.filter((r) => {
			if (eraFilter === 'post1993' && r.year < 1993) return false;
			if (eraFilter === 'pre1993' && r.year >= 1993) return false;
			if (!q) return true;
			return (
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q) ||
				r.site.toLowerCase().includes(q) ||
				r.target.toLowerCase().includes(q)
			);
		});
	});

	const filteredRepealed = $derived.by(() => {
		if (!faults) return [];
		return faults.repealed_by_target.filter((r) => {
			if (!q) return true;
			return (
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q)
			);
		});
	});

	const filteredInternal = $derived.by(() => {
		if (!faults) return [];
		if (!q) return faults.internal_faults;
		return faults.internal_faults.filter(
			(r) =>
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q) ||
				r.site.toLowerCase().includes(q) ||
				r.target.toLowerCase().includes(q)
		);
	});

	const filteredDuplicates = $derived.by(() => {
		if (!faults) return [];
		if (!q) return faults.duplicate_sections;
		return faults.duplicate_sections.filter(
			(r) =>
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q) ||
				r.label.toLowerCase().includes(q)
		);
	});

	const filteredPlainExternal = $derived.by(() => {
		if (!faults) return [];
		if (!q) return faults.plain_external_faults;
		return faults.plain_external_faults.filter(
			(r) =>
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q) ||
				r.target.toLowerCase().includes(q)
		);
	});

	const activeRowCount = $derived.by(() => {
		if (activeTab === 'internal') return filteredInternal.length;
		if (activeTab === 'plain_internal') return filteredPlainInternal.length;
		if (activeTab === 'repealed') return filteredRepealed.length;
		if (activeTab === 'duplicates') return filteredDuplicates.length;
		return filteredPlainExternal.length;
	});

	const totalPages = $derived(Math.max(1, Math.ceil(activeRowCount / pageSize)));
	const safePage = $derived(Math.min(page, totalPages));
	const sliceStart = $derived((safePage - 1) * pageSize);
	const sliceEnd = $derived(sliceStart + pageSize);
</script>

<svelte:head>
	<title>{t.pageTitle}</title>
</svelte:head>

<header class="masthead">
	<div class="container masthead-inner">
		<a href="#top" class="brand">
			<span class="seal" aria-hidden="true">§</span>
			<span class="brand-text">
				<span class="brand-title">{t.brandTitle}</span>
				<span class="brand-sub">{t.brandSub}</span>
			</span>
		</a>

		<nav class="nav" aria-label="Main">
			<a href="#notable">{t.nav.notable}</a>
			<a href="#corpus">{t.nav.corpus}</a>
			<a href="#explorer">{t.nav.explorer}</a>
			<a href="#methodology">{t.nav.methodology}</a>
		</nav>

		<div class="header-controls">
			<div class="lang-switch" role="group" aria-label="Language">
				<button
					type="button"
					class:active={lang === 'sk'}
					onclick={() => setLang('sk')}
					aria-pressed={lang === 'sk'}
				>
					SK
				</button>
				<button
					type="button"
					class:active={lang === 'en'}
					onclick={() => setLang('en')}
					aria-pressed={lang === 'en'}
				>
					EN
				</button>
			</div>

			<button
				type="button"
				class="theme-btn"
				onclick={toggleTheme}
				aria-label={theme === 'light' ? t.themeToDark : t.themeToLight}
				title={theme === 'light' ? t.themeToDark : t.themeToLight}
			>
				{#if theme === 'light'}
					<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
						<path d="M21 12.79A9 9 0 1 1 11.21 3a7 7 0 0 0 9.79 9.79z" />
					</svg>
				{:else}
					<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
						<circle cx="12" cy="12" r="4" />
						<path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41" />
					</svg>
				{/if}
			</button>
		</div>
	</div>
</header>

<main id="top" class="container">
	<!-- Editorial Broadsheet Hero: Asymmetric margin meta + serif statement -->
	<section class="hero">
		<div class="editorial-grid">
			<aside class="margin-col hero-meta">
				<div class="meta-item">
					<span class="meta-dot" aria-hidden="true"></span>
					<span class="mono">{t.hero.metaVerified}</span>
				</div>
				<div class="meta-line">
					{t.hero.metaSnapshot} <span class="mono">{fmtDate(summary.snapshot_date)}</span>
				</div>
				<div class="meta-line">{t.hero.metaSource}</div>
			</aside>

			<div class="main-col">
				<h1>{t.hero.title}</h1>
				<p class="lead">
					{t.hero.leadPre}<strong>{fmt(c.instruments)}</strong>{t.hero.leadInstruments}{t.hero.leadMid}<strong
						>{fmt(c.sections)}</strong
					>{t.hero.leadSections}<strong>{fmt(c.subdivisions)}</strong>{t.hero.leadSubs}<strong
						>{fmt(totalTheorems)}</strong
					>{t.hero.leadTheorems}<strong>{fmt(totalKernelRefs)}</strong>{t.hero.leadRefs}
				</p>
			</div>
		</div>

		<!-- Hairline typographic ledger (no rounded KPI boxes, no accent strips) -->
		<div class="ledger-strip">
			<div class="ledger-cell">
				<div class="ledger-val num">{fmt(c.instruments)}</div>
				<div class="ledger-label">{t.kpi.instruments}</div>
				<div class="ledger-sub">{t.kpi.instrumentsSub(fmt(c.catalog_total_acts))}</div>
			</div>
			<div class="ledger-cell">
				<div class="ledger-val num">{fmt(totalKernelRefs)}</div>
				<div class="ledger-label">{t.kpi.refs}</div>
				<div class="ledger-sub">{t.kpi.refsSub(fmt(c.shards), fmt(totalTheorems))}</div>
			</div>
			<div class="ledger-cell">
				<div class="ledger-val num bad">{fmt(c.tagged_internal_faults + c.plain_int_faults)}</div>
				<div class="ledger-label">{t.kpi.dangling}</div>
				<div class="ledger-sub">
					{t.kpi.danglingSub(fmt(c.tagged_internal_faults), fmt(summary.post_1993_plain_int_faults))}
				</div>
			</div>
			<div class="ledger-cell">
				<div class="ledger-val num warn">{fmt(c.tagged_repealed_external_refs)}</div>
				<div class="ledger-label">{t.kpi.repealed}</div>
				<div class="ledger-sub">
					{t.kpi.repealedSub(fmt(summary.unique_repealed_targets_cited))}
				</div>
			</div>
		</div>
	</section>

	<!-- Notable Defects as an Official Errata Docket -->
	<section id="notable" class="band">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.notable.title}</h2>
				<p class="section-desc">{t.notable.desc}</p>
			</div>

			<div class="main-col docket">
				{#each t.notable.cases as item}
					<article class="docket-row">
						<div class="docket-left">
							<a href={item.url} target="_blank" rel="noreferrer" class="docket-cit mono">
								{item.citation}
								<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
									<path d="M7 17L17 7M7 7h10v10" />
								</svg>
							</a>
							<div class="docket-kind">{item.kind}</div>
						</div>
						<div class="docket-body">
							<h3>{item.name}</h3>
							<div class="proof-line mono">
								<span>{item.site}</span>
								<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
									<path d="M5 12h14M13 6l6 6-6 6" />
								</svg>
								<span class="bad">{item.target}</span>
							</div>
							<p>{item.explanation}</p>
						</div>
					</article>
				{/each}
			</div>
		</div>
	</section>

	<!-- Corpus Composition & Proof Matrix -->
	<section id="corpus" class="band">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.corpus.title}</h2>
				<p class="section-desc">
					{t.corpus.desc(fmt(c.amending_articles_skipped), fmt(c.historical_int_refs))}
				</p>
			</div>

			<div class="main-col corpus-stack">
				<div class="split-ledger">
					<div>
						<h3>{t.corpus.byKindTitle}</h3>
						<div class="bar-list">
							{#each kindRows as row}
								<div class="bar-row">
									<div class="bar-meta">
										<span>{row.label}</span>
										<span class="mono muted">{fmt(row.count)} ({row.pct}%)</span>
									</div>
									<div class="bar-track">
										<div class="bar-fill" style="width: {Math.max(2, row.pct)}%"></div>
									</div>
								</div>
							{/each}
						</div>
					</div>

					<div>
						<h3>{t.corpus.matrixTitle}</h3>
						<table class="ledger-table">
							<thead>
								<tr>
									<th>{t.corpus.matrixColCheck}</th>
									<th class="right">{t.corpus.matrixColChecked}</th>
									<th class="right">{t.corpus.matrixColFindings}</th>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td>{t.corpus.matrixRows.taggedInt}</td>
									<td class="right mono">{fmt(c.tagged_internal_refs)}</td>
									<td class="right mono bad">{fmt(c.tagged_internal_faults)}</td>
								</tr>
								<tr>
									<td>{t.corpus.matrixRows.taggedFn}</td>
									<td class="right mono">{fmt(c.tagged_footnote_refs)}</td>
									<td class="right mono ok">{fmt(c.tagged_footnote_faults)}</td>
								</tr>
								<tr>
									<td>{t.corpus.matrixRows.taggedExt}</td>
									<td class="right mono">
										{fmt(c.tagged_external_refs + c.tagged_external_footnote_refs)}
									</td>
									<td class="right mono ok">{fmt(c.tagged_external_faults)}</td>
								</tr>
								<tr>
									<td>{t.corpus.matrixRows.repealedExt}</td>
									<td class="right mono">
										{fmt(c.tagged_external_refs + c.tagged_external_footnote_refs)}
									</td>
									<td class="right mono warn">{fmt(c.tagged_repealed_external_refs)}</td>
								</tr>
								<tr>
									<td>{t.corpus.matrixRows.plainInt}</td>
									<td class="right mono">{fmt(c.plain_int_refs)}</td>
									<td class="right mono bad">{fmt(c.plain_int_faults)}</td>
								</tr>
								<tr>
									<td>{t.corpus.matrixRows.dups}</td>
									<td class="right mono">{fmt(c.sections)}</td>
									<td class="right mono warn">{fmt(c.duplicate_sections)}</td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>

				<!-- Decade Distribution -->
				<div class="decade-block">
					<div class="decade-head">
						<div>
							<h3>{t.corpus.decadeTitle}</h3>
							<p class="muted small-note">
								{t.corpus.decadeNote(
									fmt(c.plain_int_faults - summary.post_1993_plain_int_faults),
									fmt(summary.post_1993_plain_int_faults)
								)}
							</p>
						</div>
						<div class="legend">
							<span class="legend-item">
								<span class="swatch swatch-pre"></span>{t.corpus.legendPre}
							</span>
							<span class="legend-item">
								<span class="swatch swatch-post"></span>{t.corpus.legendPost}
							</span>
						</div>
					</div>

					<div class="decade-chart" role="img" aria-label={t.corpus.decadeTitle}>
						{#each summary.plain_by_decade as [decade, count]}
							{@const pct = Math.max(3, Math.round((Number(count) / maxDecadeCount) * 100))}
							{@const isModern = Number(String(decade).slice(0, 4)) >= 1990}
							<div class="col-bar">
								<div class="col-val mono">{fmt(Number(count))}</div>
								<div class="col-track">
									<div
										class="col-fill"
										class:col-modern={isModern}
										style="height: {pct}%"
									></div>
								</div>
								<div class="col-label mono">{decade}</div>
							</div>
						{/each}
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- Interactive Fault Register -->
	<section id="explorer" class="band">
		<div class="explorer-head">
			<h2>{t.explorer.title}</h2>
			<p class="section-desc">{t.explorer.desc(fmt(c.instruments))}</p>
		</div>

		<div class="tabs-bar" role="tablist">
			<button
				type="button"
				role="tab"
				aria-selected={activeTab === 'internal'}
				class="tab"
				class:active={activeTab === 'internal'}
				onclick={() => setTab('internal')}
			>
				{t.explorer.tabs.internal} <span class="tab-n mono">{fmt(c.tagged_internal_faults)}</span>
			</button>
			<button
				type="button"
				role="tab"
				aria-selected={activeTab === 'plain_internal'}
				class="tab"
				class:active={activeTab === 'plain_internal'}
				onclick={() => setTab('plain_internal')}
			>
				{t.explorer.tabs.plain_internal} <span class="tab-n mono">{fmt(c.plain_int_faults)}</span>
			</button>
			<button
				type="button"
				role="tab"
				aria-selected={activeTab === 'repealed'}
				class="tab"
				class:active={activeTab === 'repealed'}
				onclick={() => setTab('repealed')}
			>
				{t.explorer.tabs.repealed}
				<span class="tab-n mono">{fmt(summary.unique_repealed_targets_cited)}</span>
			</button>
			<button
				type="button"
				role="tab"
				aria-selected={activeTab === 'duplicates'}
				class="tab"
				class:active={activeTab === 'duplicates'}
				onclick={() => setTab('duplicates')}
			>
				{t.explorer.tabs.duplicates} <span class="tab-n mono">{fmt(c.duplicate_sections)}</span>
			</button>
			<button
				type="button"
				role="tab"
				aria-selected={activeTab === 'plain_external'}
				class="tab"
				class:active={activeTab === 'plain_external'}
				onclick={() => setTab('plain_external')}
			>
				{t.explorer.tabs.plain_external} <span class="tab-n mono">{fmt(c.plain_ext_faults)}</span>
			</button>
		</div>

		<div class="controls">
			<div class="search-wrap">
				<svg class="search-icon" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
					<circle cx="11" cy="11" r="7" />
					<path d="M21 21l-4.35-4.35" />
				</svg>
				<input
					type="search"
					class="search-input"
					placeholder={t.explorer.searchPlaceholder}
					bind:value={search}
					oninput={() => (page = 1)}
				/>
			</div>

			{#if activeTab === 'plain_internal'}
				<div class="era-group" role="group">
					<button
						type="button"
						class="era-btn"
						class:active={eraFilter === 'post1993'}
						onclick={() => {
							eraFilter = 'post1993';
							page = 1;
						}}
					>
						{t.explorer.era.post1993(fmt(summary.post_1993_plain_int_faults))}
					</button>
					<button
						type="button"
						class="era-btn"
						class:active={eraFilter === 'all'}
						onclick={() => {
							eraFilter = 'all';
							page = 1;
						}}
					>
						{t.explorer.era.all(fmt(c.plain_int_faults))}
					</button>
					<button
						type="button"
						class="era-btn"
						class:active={eraFilter === 'pre1993'}
						onclick={() => {
							eraFilter = 'pre1993';
							page = 1;
						}}
					>
						{t.explorer.era.pre1993}
					</button>
				</div>
			{/if}
		</div>

		<div class="table-wrap">
			{#if loadError}
				<div class="empty">{t.explorer.errorPrefix}{loadError}</div>
			{:else if !faults}
				<div class="empty">{t.explorer.loading}</div>
			{:else if activeRowCount === 0}
				<div class="empty">{t.explorer.empty(search)}</div>
			{:else if activeTab === 'internal'}
				<table class="data-table">
					<thead>
						<tr>
							<th>{t.explorer.cols.statute}</th>
							<th>{t.explorer.cols.title}</th>
							<th>{t.explorer.cols.site}</th>
							<th>{t.explorer.cols.missingTarget}</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredInternal.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
								</td>
								<td class="title-cell">{r.title}</td>
								<td class="mono">{formatAnchor(r.site)}</td>
								<td class="mono bad">{formatAnchor(r.target)}</td>
							</tr>
						{/each}
					</tbody>
				</table>
			{:else if activeTab === 'plain_internal'}
				<table class="data-table">
					<thead>
						<tr>
							<th>{t.explorer.cols.statute}</th>
							<th>{t.explorer.cols.title}</th>
							<th>{t.explorer.cols.site}</th>
							<th>{t.explorer.cols.missingTarget}</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredPlainInternal.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={slovlexUrl(r.iri)} target="_blank" rel="noreferrer">{r.citation}</a>
								</td>
								<td class="title-cell">{r.title}</td>
								<td class="mono">{formatAnchor(r.site)}</td>
								<td class="mono bad">{formatAnchor(r.target)}</td>
							</tr>
						{/each}
					</tbody>
				</table>
			{:else if activeTab === 'repealed'}
				<table class="data-table">
					<thead>
						<tr>
							<th>{t.explorer.cols.repealedStatute}</th>
							<th>{t.explorer.cols.title}</th>
							<th class="right">{t.explorer.cols.activeRefs}</th>
							<th class="right">{t.explorer.cols.citingLaws}</th>
							<th>{t.explorer.cols.sampleCiters}</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredRepealed.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
								</td>
								<td class="title-cell">{r.title}</td>
								<td class="right mono warn">{fmt(r.ref_count)}</td>
								<td class="right mono">{fmt(r.citing_acts)}</td>
								<td class="mono small">
									{#each r.sample_citers as cIri, i}
										{#if i > 0}, {/if}
										<a href={slovlexUrl(cIri)} target="_blank" rel="noreferrer">{cIri}</a>
									{/each}
								</td>
							</tr>
						{/each}
					</tbody>
				</table>
			{:else if activeTab === 'duplicates'}
				<table class="data-table">
					<thead>
						<tr>
							<th>{t.explorer.cols.statute}</th>
							<th>{t.explorer.cols.title}</th>
							<th>{t.explorer.cols.ctx}</th>
							<th>{t.explorer.cols.dupLabel}</th>
							<th>{t.explorer.cols.domAnchor}</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredDuplicates.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
								</td>
								<td class="title-cell">{r.title}</td>
								<td class="mono">{r.ctx}</td>
								<td class="mono warn">{r.label}</td>
								<td class="mono small">{r.id}</td>
							</tr>
						{/each}
					</tbody>
				</table>
			{:else}
				<table class="data-table">
					<thead>
						<tr>
							<th>{t.explorer.cols.statute}</th>
							<th>{t.explorer.cols.title}</th>
							<th>{t.explorer.cols.site}</th>
							<th>{t.explorer.cols.unresolvedCitation}</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredPlainExternal.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
								</td>
								<td class="title-cell">{r.title}</td>
								<td class="mono">{formatAnchor(r.site)}</td>
								<td class="mono bad">{r.target}</td>
							</tr>
						{/each}
					</tbody>
				</table>
			{/if}
		</div>

		{#if activeRowCount > pageSize}
			<div class="pager">
				<span class="muted">
					{t.explorer.showing(
						fmt(sliceStart + 1),
						fmt(Math.min(sliceEnd, activeRowCount)),
						fmt(activeRowCount)
					)}
				</span>
				<div class="pager-btns">
					<button type="button" disabled={safePage <= 1} onclick={() => (page = safePage - 1)}>
						{t.explorer.prev}
					</button>
					<span class="mono muted">{t.explorer.pageOf(safePage, totalPages)}</span>
					<button
						type="button"
						disabled={safePage >= totalPages}
						onclick={() => (page = safePage + 1)}
					>
						{t.explorer.next}
					</button>
				</div>
			</div>
		{/if}
	</section>

	<!-- Methodology & Longitudinal Snapshot History -->
	<section id="methodology" class="band band-last">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.methodology.title}</h2>
				<p class="section-desc">{t.methodology.desc}</p>
			</div>

			<div class="main-col method-grid">
				<div class="prose-col">
					<h3>{t.methodology.archTitle}</h3>
					<p>{t.methodology.archBody}</p>
					<h3 class="mt">{t.methodology.syncTitle}</h3>
					<p>{t.methodology.syncBody}</p>
				</div>

				<div class="history-col">
					<h3>{t.methodology.historyTitle}</h3>
					<p class="muted small-note">{t.methodology.historyNote}</p>
					<table class="ledger-table">
						<thead>
							<tr>
								<th>{t.methodology.historyCols.date}</th>
								<th class="right">{t.methodology.historyCols.acts}</th>
								<th class="right">{t.methodology.historyCols.sections}</th>
								<th class="right">{t.methodology.historyCols.tagged}</th>
								<th class="right">{t.methodology.historyCols.plain}</th>
								<th class="right">{t.methodology.historyCols.repealed}</th>
							</tr>
						</thead>
						<tbody>
							{#each [...summary.history].reverse() as h}
								<tr>
									<td class="mono nowrap">{fmtDate(h.date)}</td>
									<td class="right mono">{fmt(h.instruments)}</td>
									<td class="right mono">{fmt(h.sections)}</td>
									<td class="right mono bad">{fmt(h.tagged_internal_faults)}</td>
									<td class="right mono bad">{fmt(h.plain_int_faults)}</td>
									<td class="right mono warn">{fmt(h.tagged_repealed_external_refs)}</td>
								</tr>
							{/each}
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</section>
</main>

<footer class="footer">
	<div class="container footer-inner">
		<div>
			<strong>{t.footer.project}</strong> · {t.footer.source}
			<a href="https://www.slov-lex.sk" target="_blank" rel="noreferrer">Slov-Lex</a>
			· {t.footer.verified}
		</div>
		<div class="mono muted">{t.footer.snapshot} {fmtDate(summary.snapshot_date)}</div>
	</div>
</footer>

<style>
	/* Masthead */
	.masthead {
		position: sticky;
		top: 0;
		z-index: 20;
		background: var(--bg);
		border-bottom: 1px solid var(--rule);
	}
	.masthead-inner {
		display: flex;
		align-items: center;
		justify-content: space-between;
		gap: 20px;
		padding-top: 14px;
		padding-bottom: 14px;
	}
	.brand {
		display: inline-flex;
		align-items: center;
		gap: 12px;
		color: var(--ink);
		text-decoration: none;
	}
	.brand:hover {
		text-decoration: none;
	}
	.seal {
		display: inline-flex;
		align-items: center;
		justify-content: center;
		width: 34px;
		height: 34px;
		border: 1.5px solid var(--ink);
		font-family: var(--serif);
		font-size: 20px;
		font-weight: 600;
		line-height: 1;
		color: var(--ink);
	}
	.brand-text {
		display: flex;
		flex-direction: column;
	}
	.brand-title {
		font-family: var(--serif);
		font-size: 17px;
		font-weight: 600;
		line-height: 1.15;
		letter-spacing: -0.01em;
	}
	.brand-sub {
		font-size: 12px;
		color: var(--ink-muted);
	}
	.nav {
		display: flex;
		gap: 22px;
		font-size: 13.5px;
	}
	.nav a {
		color: var(--ink-muted);
		transition: color 140ms ease-out;
	}
	.nav a:hover {
		color: var(--ink);
		text-decoration: none;
	}
	.header-controls {
		display: flex;
		align-items: center;
		gap: 10px;
	}
	.lang-switch {
		display: inline-flex;
		border: 1px solid var(--rule-strong);
		border-radius: 4px;
		overflow: hidden;
	}
	.lang-switch button {
		appearance: none;
		border: none;
		background: transparent;
		color: var(--ink-muted);
		font-family: var(--mono);
		font-size: 12px;
		font-weight: 500;
		padding: 5px 9px;
		cursor: pointer;
		transition:
			background-color 140ms ease-out,
			color 140ms ease-out;
	}
	.lang-switch button.active {
		background: var(--ink);
		color: var(--bg);
	}
	.theme-btn {
		appearance: none;
		display: inline-flex;
		align-items: center;
		justify-content: center;
		width: 32px;
		height: 30px;
		border: 1px solid var(--rule-strong);
		border-radius: 4px;
		background: transparent;
		color: var(--ink);
		cursor: pointer;
		transition: background-color 140ms ease-out;
	}
	.theme-btn:hover {
		background: var(--bg-subtle);
	}

	/* Editorial Grid */
	.editorial-grid {
		display: grid;
		grid-template-columns: 240px minmax(0, 1fr);
		gap: 40px;
		align-items: start;
	}
	.margin-col h2 {
		font-family: var(--serif);
		font-size: 24px;
		font-weight: 500;
		line-height: 1.2;
		letter-spacing: -0.015em;
		margin: 0 0 10px;
	}
	.section-desc {
		font-size: 13.5px;
		color: var(--ink-muted);
		margin: 0;
		line-height: 1.55;
	}

	/* Hero */
	.hero {
		padding: 56px 0 0;
		border-bottom: 1px solid var(--rule-strong);
	}
	.hero-meta {
		padding-top: 8px;
		font-size: 12.5px;
		color: var(--ink-muted);
		display: flex;
		flex-direction: column;
		gap: 6px;
		border-top: 2px solid var(--ink);
	}
	.meta-item {
		display: inline-flex;
		align-items: center;
		gap: 7px;
		color: var(--ok);
		font-weight: 500;
	}
	.meta-dot {
		width: 7px;
		height: 7px;
		border-radius: 999px;
		background: var(--ok);
		flex-shrink: 0;
	}
	.meta-line {
		color: var(--ink-muted);
	}
	h1 {
		font-family: var(--serif);
		font-size: clamp(34px, 4.6vw, 54px);
		font-weight: 500;
		line-height: 1.08;
		letter-spacing: -0.025em;
		margin: 0 0 20px;
		text-wrap: balance;
	}
	.lead {
		font-size: 17px;
		color: var(--ink-muted);
		max-width: 66ch;
		margin: 0 0 44px;
		line-height: 1.65;
	}
	.lead strong {
		color: var(--ink);
		font-weight: 600;
	}

	/* Hairline Typographic Ledger Strip */
	.ledger-strip {
		display: grid;
		grid-template-columns: repeat(4, 1fr);
		border-top: 1px solid var(--rule);
	}
	.ledger-cell {
		padding: 22px 20px 26px 0;
		border-right: 1px solid var(--rule);
	}
	.ledger-cell:not(:first-child) {
		padding-left: 22px;
	}
	.ledger-cell:last-child {
		border-right: none;
		padding-right: 0;
	}
	.ledger-val {
		font-family: var(--serif);
		font-size: 36px;
		font-weight: 500;
		line-height: 1.05;
		letter-spacing: -0.02em;
		margin-bottom: 6px;
	}
	.ledger-label {
		font-size: 13.5px;
		font-weight: 600;
		color: var(--ink);
		margin-bottom: 2px;
	}
	.ledger-sub {
		font-size: 12.5px;
		color: var(--ink-faint);
	}

	/* Bands */
	.band {
		padding: 56px 0;
		border-bottom: 1px solid var(--rule);
	}
	.band-last {
		border-bottom: 1px solid var(--rule-strong);
	}

	/* Notable Defects Docket */
	.docket {
		border-top: 1px solid var(--rule-strong);
	}
	.docket-row {
		display: grid;
		grid-template-columns: 190px minmax(0, 1fr);
		gap: 24px;
		padding: 22px 0;
		border-bottom: 1px solid var(--rule);
	}
	.docket-row:last-child {
		border-bottom: none;
	}
	.docket-cit {
		display: inline-flex;
		align-items: center;
		gap: 5px;
		font-size: 14px;
		font-weight: 600;
		margin-bottom: 4px;
	}
	.docket-kind {
		font-size: 12.5px;
		color: var(--ink-faint);
	}
	.docket-body h3 {
		font-family: var(--serif);
		font-size: 20px;
		font-weight: 500;
		margin: 0 0 8px;
		line-height: 1.25;
	}
	.proof-line {
		display: inline-flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 8px;
		font-size: 13px;
		padding: 4px 10px;
		background: var(--bg-subtle);
		border-radius: 3px;
		margin-bottom: 10px;
	}
	.docket-body p {
		margin: 0;
		font-size: 14.5px;
		color: var(--ink-muted);
		max-width: 64ch;
	}

	/* Corpus & Charts */
	.corpus-stack {
		display: flex;
		flex-direction: column;
		gap: 44px;
	}
	.split-ledger {
		display: grid;
		grid-template-columns: 1fr 1.15fr;
		gap: 36px;
		align-items: start;
	}
	.corpus-stack h3,
	.method-grid h3 {
		font-family: var(--serif);
		font-size: 18px;
		font-weight: 500;
		margin: 0 0 14px;
	}
	.bar-list {
		display: flex;
		flex-direction: column;
		gap: 12px;
	}
	.bar-meta {
		display: flex;
		justify-content: space-between;
		gap: 12px;
		font-size: 13.5px;
		margin-bottom: 5px;
	}
	.bar-track {
		height: 6px;
		background: var(--bg-subtle);
		overflow: hidden;
	}
	.bar-fill {
		height: 100%;
		background: var(--accent);
	}

	.ledger-table {
		width: 100%;
		border-collapse: collapse;
		font-size: 13.5px;
	}
	.ledger-table th,
	.ledger-table td {
		padding: 8px 6px;
		border-bottom: 1px solid var(--rule);
		text-align: left;
	}
	.ledger-table th {
		font-size: 12px;
		font-weight: 600;
		color: var(--ink-faint);
		border-bottom: 1px solid var(--rule-strong);
	}
	.ledger-table tr:last-child td {
		border-bottom: none;
	}

	/* Vertical Decade Chart */
	.decade-block {
		padding-top: 32px;
		border-top: 1px solid var(--rule);
	}
	.decade-head {
		display: flex;
		justify-content: space-between;
		align-items: flex-end;
		flex-wrap: wrap;
		gap: 16px;
		margin-bottom: 22px;
	}
	.small-note {
		font-size: 13.5px;
		margin: 0;
		max-width: 62ch;
	}
	.legend {
		display: flex;
		gap: 16px;
		font-size: 12.5px;
		color: var(--ink-muted);
	}
	.legend-item {
		display: inline-flex;
		align-items: center;
		gap: 6px;
	}
	.swatch {
		width: 10px;
		height: 10px;
		display: inline-block;
	}
	.swatch-pre {
		background: var(--accent);
	}
	.swatch-post {
		background: var(--danger);
	}
	.decade-chart {
		display: grid;
		grid-template-columns: repeat(9, minmax(0, 1fr));
		gap: 12px;
		align-items: end;
		height: 185px;
		padding-top: 10px;
		border-bottom: 1px solid var(--rule-strong);
	}
	.col-bar {
		display: flex;
		flex-direction: column;
		align-items: center;
		height: 100%;
	}
	.col-val {
		font-size: 11.5px;
		color: var(--ink-muted);
		margin-bottom: 6px;
	}
	.col-track {
		flex: 1;
		width: 100%;
		display: flex;
		align-items: flex-end;
		justify-content: center;
	}
	.col-fill {
		width: 100%;
		max-width: 44px;
		background: var(--accent);
		transition: opacity 150ms ease-out;
	}
	.col-fill.col-modern {
		background: var(--danger);
	}
	.col-bar:hover .col-fill {
		opacity: 0.82;
	}
	.col-label {
		font-size: 12px;
		color: var(--ink-faint);
		padding: 8px 0 6px;
	}

	/* Explorer */
	.explorer-head {
		margin-bottom: 24px;
	}
	.explorer-head h2 {
		font-family: var(--serif);
		font-size: 28px;
		font-weight: 500;
		margin: 0 0 6px;
		letter-spacing: -0.015em;
	}
	.tabs-bar {
		display: flex;
		flex-wrap: wrap;
		gap: 4px 20px;
		border-bottom: 1px solid var(--rule-strong);
		margin-bottom: 16px;
	}
	.tab {
		appearance: none;
		border: none;
		border-bottom: 2px solid transparent;
		margin-bottom: -1px;
		background: transparent;
		padding: 10px 2px;
		font-size: 14px;
		font-weight: 500;
		color: var(--ink-muted);
		cursor: pointer;
		display: inline-flex;
		align-items: center;
		gap: 7px;
		transition: color 140ms ease-out;
	}
	.tab:hover {
		color: var(--ink);
	}
	.tab.active {
		color: var(--ink);
		border-bottom-color: var(--ink);
	}
	.tab-n {
		font-size: 12px;
		color: var(--ink-faint);
	}
	.tab.active .tab-n {
		color: var(--ink);
	}

	.controls {
		display: flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 12px;
		margin-bottom: 14px;
	}
	.search-wrap {
		position: relative;
		flex: 1;
		min-width: 240px;
	}
	.search-icon {
		position: absolute;
		left: 11px;
		top: 50%;
		transform: translateY(-50%);
		color: var(--ink-faint);
		pointer-events: none;
	}
	.search-input {
		width: 100%;
		padding: 9px 12px 9px 34px;
		border: 1px solid var(--rule-strong);
		border-radius: 4px;
		background: var(--bg);
		color: var(--ink);
		font-family: var(--sans);
		font-size: 14px;
	}
	.search-input::placeholder {
		color: var(--ink-faint);
	}
	.era-group {
		display: inline-flex;
		border: 1px solid var(--rule-strong);
		border-radius: 4px;
		overflow: hidden;
	}
	.era-btn {
		appearance: none;
		border: none;
		background: transparent;
		padding: 8px 12px;
		font-size: 13px;
		color: var(--ink-muted);
		cursor: pointer;
	}
	.era-btn.active {
		background: var(--bg-subtle);
		color: var(--ink);
		font-weight: 600;
	}

	.table-wrap {
		overflow-x: auto;
		border-top: 1px solid var(--rule);
		border-bottom: 1px solid var(--rule-strong);
	}
	.data-table {
		width: 100%;
		border-collapse: collapse;
		font-size: 13.5px;
	}
	.data-table th,
	.data-table td {
		padding: 11px 12px;
		border-bottom: 1px solid var(--rule);
		text-align: left;
		vertical-align: top;
	}
	.data-table th:first-child,
	.data-table td:first-child {
		padding-left: 0;
	}
	.data-table th:last-child,
	.data-table td:last-child {
		padding-right: 0;
	}
	.data-table th {
		font-size: 12px;
		font-weight: 600;
		color: var(--ink-faint);
		border-bottom: 1px solid var(--rule-strong);
	}
	.data-table tbody tr:hover {
		background: var(--bg-subtle);
	}
	.data-table tbody tr:last-child td {
		border-bottom: none;
	}
	.title-cell {
		max-width: 440px;
		color: var(--ink-muted);
	}

	.pager {
		display: flex;
		justify-content: space-between;
		align-items: center;
		flex-wrap: wrap;
		gap: 12px;
		margin-top: 14px;
		font-size: 13px;
	}
	.pager-btns {
		display: flex;
		align-items: center;
		gap: 12px;
	}
	.pager-btns button {
		appearance: none;
		padding: 6px 12px;
		border: 1px solid var(--rule-strong);
		border-radius: 4px;
		background: transparent;
		color: var(--ink);
		cursor: pointer;
		font-size: 13px;
	}
	.pager-btns button:hover:not(:disabled) {
		background: var(--bg-subtle);
	}
	.pager-btns button:disabled {
		opacity: 0.4;
		cursor: not-allowed;
	}

	/* Methodology */
	.method-grid {
		display: grid;
		grid-template-columns: 1fr 1.05fr;
		gap: 40px;
		align-items: start;
	}
	.prose-col p {
		font-size: 14.5px;
		color: var(--ink-muted);
		margin: 0 0 14px;
		max-width: 62ch;
	}
	.mt {
		margin-top: 26px !important;
	}

	/* Utilities */
	.muted {
		color: var(--ink-muted);
	}
	.nowrap {
		white-space: nowrap;
	}
	.small {
		font-size: 12px;
	}
	.right {
		text-align: right !important;
	}
	.bad {
		color: var(--danger);
		font-weight: 500;
	}
	.warn {
		color: var(--warn);
		font-weight: 500;
	}
	.ok {
		color: var(--ok);
		font-weight: 500;
	}
	.empty {
		padding: 40px 16px;
		text-align: center;
		color: var(--ink-muted);
	}

	/* Footer */
	.footer {
		padding: 28px 0 44px;
		font-size: 13px;
		color: var(--ink-muted);
	}
	.footer-inner {
		display: flex;
		justify-content: space-between;
		flex-wrap: wrap;
		gap: 12px;
	}

	/* Responsive */
	@media (max-width: 960px) {
		.editorial-grid,
		.split-ledger,
		.method-grid {
			grid-template-columns: 1fr;
			gap: 24px;
		}
		.ledger-strip {
			grid-template-columns: repeat(2, 1fr);
		}
		.ledger-cell:nth-child(2n) {
			border-right: none;
		}
		.ledger-cell:nth-child(3) {
			padding-left: 0;
			border-top: 1px solid var(--rule);
		}
		.ledger-cell:nth-child(4) {
			border-top: 1px solid var(--rule);
		}
		.nav {
			display: none;
		}
	}
	@media (max-width: 640px) {
		.docket-row {
			grid-template-columns: 1fr;
			gap: 8px;
		}
		.ledger-strip {
			grid-template-columns: 1fr;
		}
		.ledger-cell {
			border-right: none;
			padding-left: 0 !important;
			border-bottom: 1px solid var(--rule);
		}
		.ledger-cell:last-child {
			border-bottom: none;
		}
		.decade-chart {
			gap: 6px;
		}
	}
</style>
