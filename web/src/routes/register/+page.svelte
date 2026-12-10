<script lang="ts">
	import { onMount } from 'svelte';
	import { base } from '$app/paths';
	import summary from '$lib/data/summary.json';
	import { translations } from '$lib/i18n';
	import { appState, slovlexUrl } from '$lib/state.svelte';

	type TabKey =
		| 'cross_anchor'
		| 'plainCross'
		| 'plain_internal'
		| 'internal'
		| 'repealed'
		| 'duplicates'
		| 'plain_external';
	type EraFilter = 'post1993' | 'all' | 'pre1993';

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

	interface PlainCrossFault {
	iri: string;
	year: number;
	citation: string;
	title: string;
	kind: string;
	site: string;
	targetIri: string;
	targetCitation: string;
	targetTitle: string;
	targetAnchor: string;
	url: string;
	targetUrl: string;
}

interface CrossAnchorFault {
		iri: string;
		year: number;
		citation: string;
		title: string;
		site: string;
		target_iri: string;
		target_citation: string;
		target_title: string;
		target_anchor: string;
		url: string;
		target_url: string;
	}

	interface FaultsBundle {
		internal_faults: InternalFault[];
		duplicate_sections: DuplicateSection[];
		plain_external_faults: PlainExternalFault[];
		plain_internal_faults: PlainInternalFault[];
		cross_anchor_faults: CrossAnchorFault[];
		plainCrossFaults: PlainCrossFault[];
		repealed_by_target: RepealedTarget[];
	}

	const t = $derived(translations[appState.lang]);
	const c = summary.counts;

	let activeTab = $state<TabKey>('cross_anchor');
	let eraFilter = $state<EraFilter>('post1993');
	let search = $state('');
	let pageNum = $state(1);
	const pageSize = 25;

	let faults = $state<FaultsBundle | null>(null);
	let loadError = $state<string | null>(null);

	onMount(async () => {
		const tabParam = new URLSearchParams(window.location.search).get('tab');
		const tabAliases: Record<string, TabKey> = {
			cross: 'cross_anchor',
			cross_anchor: 'cross_anchor',
			internal: 'internal',
			plain_internal: 'plain_internal',
			plainCross: 'plainCross',
			plain_cross: 'plainCross',
			repealed: 'repealed',
			duplicates: 'duplicates',
			plain_external: 'plain_external'
		};
		const initialTab = tabParam ? tabAliases[tabParam] : undefined;
		if (initialTab) activeTab = initialTab;
		try {
			const res = await fetch(`${base}/data/faults.json`);
			if (!res.ok) throw new Error(`HTTP ${res.status}`);
			faults = await res.json();
		} catch (e) {
			loadError = e instanceof Error ? e.message : 'Failed to load fault dataset';
		}
	});

	function setTab(tab: TabKey) {
		activeTab = tab;
		pageNum = 1;
		window.history.replaceState({}, '', `${window.location.pathname}?tab=${tab}`);
	}

	function formatAnchor(anchor: string): string {
		return appState.formatAnchor(anchor.replace(/(\.text|\.oznacenie)+$/, ''));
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

	const crossPost1993Count = $derived.by(() => {
		if (!faults) return 0;
		return (faults.cross_anchor_faults ?? []).filter((r) => r.year >= 1993).length;
	});

	const filteredCrossAnchor = $derived.by(() => {
		if (!faults) return [];
		const rows = faults.cross_anchor_faults ?? [];
		return rows.filter((r) => {
			if (eraFilter === 'post1993' && r.year < 1993) return false;
			if (eraFilter === 'pre1993' && r.year >= 1993) return false;
			if (!q) return true;
			return (
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q) ||
				r.target_iri.includes(q) ||
				r.target_citation.toLowerCase().includes(q) ||
				r.target_title.toLowerCase().includes(q) ||
				r.site.toLowerCase().includes(q) ||
				r.target_anchor.toLowerCase().includes(q)
			);
		});
	});

	const plainCrossPost1993Count = $derived.by(() => {
		if (!faults) return 0;
		return (faults.plainCrossFaults ?? []).filter((r) => r.year >= 1993).length;
	});

	const filteredPlainCross = $derived.by(() => {
		if (!faults) return [];
		const rows = faults.plainCrossFaults ?? [];
		return rows.filter((r) => {
			if (eraFilter === 'post1993' && r.year < 1993) return false;
			if (eraFilter === 'pre1993' && r.year >= 1993) return false;
			if (!q) return true;
			return (
				r.iri.includes(q) ||
				r.citation.toLowerCase().includes(q) ||
				r.title.toLowerCase().includes(q) ||
				r.targetIri.includes(q) ||
				r.targetCitation.toLowerCase().includes(q) ||
				r.targetTitle.toLowerCase().includes(q) ||
				r.site.toLowerCase().includes(q) ||
				r.targetAnchor.toLowerCase().includes(q)
			);
		});
	});

	const activeRowCount = $derived.by(() => {
		if (activeTab === 'cross_anchor') return filteredCrossAnchor.length;
		if (activeTab === 'plainCross') return filteredPlainCross.length;
		if (activeTab === 'internal') return filteredInternal.length;
		if (activeTab === 'plain_internal') return filteredPlainInternal.length;
		if (activeTab === 'repealed') return filteredRepealed.length;
		if (activeTab === 'duplicates') return filteredDuplicates.length;
		return filteredPlainExternal.length;
	});

	const totalPages = $derived(Math.max(1, Math.ceil(activeRowCount / pageSize)));
	const safePage = $derived(Math.min(pageNum, totalPages));
	const sliceStart = $derived((safePage - 1) * pageSize);
	const sliceEnd = $derived(sliceStart + pageSize);
</script>

<svelte:head>
	<title>{t.nav.explorer} — {t.brandTitle}</title>
</svelte:head>

<section class="band">
	<div class="explorer-head">
		<h1>{t.explorer.title}</h1>
		<p class="section-desc">{t.explorer.desc(appState.fmt(c.instruments))}</p>
	</div>

	<div class="tabs-bar" role="tablist">
		<button
			type="button"
			role="tab"
			aria-selected={activeTab === 'cross_anchor'}
			class="tab"
			class:active={activeTab === 'cross_anchor'}
			onclick={() => setTab('cross_anchor')}
		>
			{t.explorer.tabs.cross_anchor}
			<span class="tab-n mono">{appState.fmt(c.cross_anchor_faults)}</span>
		</button>
		<button
			type="button"
			role="tab"
			aria-selected={activeTab === 'plainCross'}
			class="tab"
			class:active={activeTab === 'plainCross'}
			onclick={() => setTab('plainCross')}
		>
			{t.explorer.tabs.plainCross}
			<span class="tab-n mono">{appState.fmt(c.plain_cross_faults)}</span>
		</button>
		<button
			type="button"
			role="tab"
			aria-selected={activeTab === 'plain_internal'}
			class="tab"
			class:active={activeTab === 'plain_internal'}
			onclick={() => setTab('plain_internal')}
		>
			{t.explorer.tabs.plain_internal} <span class="tab-n mono">{appState.fmt(c.plain_int_faults)}</span>
		</button>
		<button
			type="button"
			role="tab"
			aria-selected={activeTab === 'internal'}
			class="tab"
			class:active={activeTab === 'internal'}
			onclick={() => setTab('internal')}
		>
			{t.explorer.tabs.internal}
			<span class="tab-n mono">{appState.fmt(c.tagged_internal_faults)}</span>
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
			<span class="tab-n mono">{appState.fmt(summary.unique_repealed_targets_cited)}</span>
		</button>
		<button
			type="button"
			role="tab"
			aria-selected={activeTab === 'duplicates'}
			class="tab"
			class:active={activeTab === 'duplicates'}
			onclick={() => setTab('duplicates')}
		>
			{t.explorer.tabs.duplicates}
			<span class="tab-n mono">{appState.fmt(c.duplicate_sections)}</span>
		</button>
		<button
			type="button"
			role="tab"
			aria-selected={activeTab === 'plain_external'}
			class="tab"
			class:active={activeTab === 'plain_external'}
			onclick={() => setTab('plain_external')}
		>
			{t.explorer.tabs.plain_external}
			<span class="tab-n mono">{appState.fmt(c.plain_ext_faults)}</span>
		</button>
	</div>

	<div class="controls">
		<div class="search-wrap">
			<svg
				class="search-icon"
				width="15"
				height="15"
				viewBox="0 0 24 24"
				fill="none"
				stroke="currentColor"
				stroke-width="1.75"
				stroke-linecap="round"
				stroke-linejoin="round"
				aria-hidden="true"
			>
				<circle cx="11" cy="11" r="7" />
				<path d="M21 21l-4.35-4.35" />
			</svg>
			<input
				type="search"
				class="search-input"
				placeholder={t.explorer.searchPlaceholder}
				bind:value={search}
				oninput={() => (pageNum = 1)}
			/>
		</div>

		{#if activeTab === 'plain_internal' || activeTab === 'cross_anchor' || activeTab === 'plainCross'}
			{@const postCount =
				activeTab === 'cross_anchor'
					? crossPost1993Count
					: activeTab === 'plainCross'
						? plainCrossPost1993Count
						: summary.post_1993_plain_int_faults}
			{@const allCount =
				activeTab === 'cross_anchor'
					? c.cross_anchor_faults
					: activeTab === 'plainCross'
						? c.plain_cross_faults
						: c.plain_int_faults}
			<div class="era-group" role="group">
				<button
					type="button"
					class="era-btn"
					class:active={eraFilter === 'post1993'}
					onclick={() => {
						eraFilter = 'post1993';
						pageNum = 1;
					}}
				>
					{t.explorer.era.post1993(appState.fmt(postCount))}
				</button>
				<button
					type="button"
					class="era-btn"
					class:active={eraFilter === 'all'}
					onclick={() => {
						eraFilter = 'all';
						pageNum = 1;
					}}
				>
					{t.explorer.era.all(appState.fmt(allCount))}
				</button>
				<button
					type="button"
					class="era-btn"
					class:active={eraFilter === 'pre1993'}
					onclick={() => {
						eraFilter = 'pre1993';
						pageNum = 1;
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
		{:else if activeTab === 'cross_anchor'}
			<table class="data-table">
				<thead>
					<tr>
						<th>{t.explorer.cols.citingStatute}</th>
						<th>{t.explorer.cols.title}</th>
						<th>{t.explorer.cols.site}</th>
						<th>{t.explorer.cols.targetStatute}</th>
						<th>{t.explorer.cols.missingAnchor}</th>
					</tr>
				</thead>
				<tbody>
					{#each filteredCrossAnchor.slice(sliceStart, sliceEnd) as r}
						<tr>
							<td class="mono nowrap">
								<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
							</td>
							<td class="title-cell">{r.title}</td>
							<td class="mono">{formatAnchor(r.site)}</td>
							<td class="mono nowrap">
								<a href={r.target_url} target="_blank" rel="noreferrer">{r.target_citation}</a>
							</td>
							<td class="mono bad">{formatAnchor(r.target_anchor)}</td>
						</tr>
					{/each}
				</tbody>
			</table>
		{:else if activeTab === 'plainCross'}
			<table class="data-table">
				<thead>
					<tr>
						<th>{t.explorer.cols.citingStatute}</th>
						<th>{t.explorer.cols.title}</th>
						<th>{t.explorer.cols.site}</th>
						<th>{t.explorer.cols.targetStatute}</th>
						<th>{t.explorer.cols.missingAnchor}</th>
					</tr>
				</thead>
				<tbody>
					{#each filteredPlainCross.slice(sliceStart, sliceEnd) as r}
						<tr>
							<td class="mono nowrap">
								<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
							</td>
							<td class="title-cell">{r.title}</td>
							<td class="mono">{formatAnchor(r.site)}</td>
							<td class="mono nowrap">
								<a href={r.targetUrl} target="_blank" rel="noreferrer">{r.targetCitation}</a>
							</td>
							<td class="mono bad">{formatAnchor(r.targetAnchor)}</td>
						</tr>
					{/each}
				</tbody>
			</table>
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
							<td class="right mono warn">{appState.fmt(r.ref_count)}</td>
							<td class="right mono">{appState.fmt(r.citing_acts)}</td>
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
					appState.fmt(sliceStart + 1),
					appState.fmt(Math.min(sliceEnd, activeRowCount)),
					appState.fmt(activeRowCount)
				)}
			</span>
			<div class="pager-btns">
				<button type="button" disabled={safePage <= 1} onclick={() => (pageNum = safePage - 1)}>
					{t.explorer.prev}
				</button>
				<span class="mono muted">{t.explorer.pageOf(safePage, totalPages)}</span>
				<button
					type="button"
					disabled={safePage >= totalPages}
					onclick={() => (pageNum = safePage + 1)}
				>
					{t.explorer.next}
				</button>
			</div>
		</div>
	{/if}
</section>

<style>
	.explorer-head {
		margin-bottom: 24px;
	}
	h1 {
		font-family: var(--serif);
		font-size: 32px;
		font-weight: 500;
		margin: 0 0 8px;
		letter-spacing: -0.02em;
	}
	.tabs-bar {
		display: flex;
		flex-wrap: wrap;
		gap: 4px 1.15rem;
		white-space: nowrap;
		border-bottom: 1px solid var(--rule-strong);
		margin-bottom: 16px;
	}
	.tab {
		appearance: none;
		border: none;
		border-bottom: 2px solid transparent;
		margin-bottom: -1px;
		background: transparent;
		padding: 10px 1px;
		font-size: 0.875rem;
		white-space: nowrap;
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
	.empty {
		padding: 40px 16px;
		text-align: center;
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
</style>
