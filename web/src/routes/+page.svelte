<script lang="ts">
	import { onMount } from 'svelte';
	import { base } from '$app/paths';
	import summary from '$lib/data/summary.json';

	type TabKey = 'internal' | 'plain_internal' | 'repealed' | 'duplicates' | 'plain_external';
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

	interface FaultsBundle {
		internal_faults: InternalFault[];
		duplicate_sections: DuplicateSection[];
		plain_external_faults: PlainExternalFault[];
		plain_internal_faults: PlainInternalFault[];
		repealed_by_target: RepealedTarget[];
	}

	const c = summary.counts;
	const totalKernelRefs =
		c.tagged_internal_refs +
		c.tagged_footnote_refs +
		c.tagged_external_refs +
		c.tagged_external_footnote_refs +
		c.plain_int_refs;
	const totalTheorems = c.instruments * 5;

	const kindLabels: Record<string, string> = {
		vyhlaska: 'Vyhlášky (Decrees)',
		zakon: 'Zákony (Acts of Parliament)',
		nariadenie: 'Nariadenia vlády (Gov. Regs)',
		opatrenie: 'Opatrenia (Measures)',
		ustavny_zakon: 'Ústavné zákony (Constitutional)'
	};

	const kindRows = Object.entries(c.by_kind)
		.sort((a, b) => b[1] - a[1])
		.map(([k, v]) => ({
			key: k,
			label: kindLabels[k] ?? k,
			count: v,
			pct: Math.round((v / c.instruments) * 1000) / 10
		}));

	const maxDecadeCount = Math.max(...summary.plain_by_decade.map((d) => Number(d[1])), 1);

	let activeTab = $state<TabKey>('internal');
	let eraFilter = $state<EraFilter>('post1993');
	let search = $state('');
	let page = $state(1);
	const pageSize = 25;

	let faults = $state<FaultsBundle | null>(null);
	let loadError = $state<string | null>(null);

	onMount(async () => {
		try {
			const res = await fetch(`${base}/data/faults.json`);
			if (!res.ok) throw new Error(`HTTP ${res.status}`);
			faults = await res.json();
		} catch (e) {
			loadError = e instanceof Error ? e.message : 'Failed to load fault dataset';
		}
	});

	function fmt(n: number): string {
		return n.toLocaleString('en-US');
	}

	function slovlexUrl(iri: string): string {
		const [y, num] = iri.split('/');
		return `https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/${y}/${num}/`;
	}

	function formatAnchor(a: string): string {
		return a
			.replace(/^paragraf-/, '§ ')
			.replace(/\.odsek-/g, ' ods. ')
			.replace(/\.pismeno-/g, ' písm. ')
			.replace(/\.bod-/g, ' bod ')
			.replace(/^ustavnyclanok-/, 'Čl. ')
			.replace(/^poznamky\.poznamka-/, 'Footnote ');
	}

	function setTab(t: TabKey) {
		activeTab = t;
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

<header class="masthead">
	<div class="container masthead-inner">
		<div class="brand">
			<span class="flag" aria-hidden="true">SK</span>
			<div>
				<div class="brand-title">Lean Slovak Law</div>
				<div class="brand-sub">Slovenské právo v Lean 4 · Zbierka zákonov SR</div>
			</div>
		</div>
		<nav class="nav">
			<a href="#notable">Notable Defects</a>
			<a href="#corpus">Corpus</a>
			<a href="#explorer">Fault Explorer</a>
			<a href="#methodology">Verification & Sync</a>
		</nav>
	</div>
</header>

<main class="container">
	<section class="hero">
		<div class="badges">
			<span class="badge badge-ok">Lean 4.23.0 Kernel Verified · 0 sorry</span>
			<span class="badge badge-neutral">Snapshot {summary.snapshot_date}</span>
			<span class="badge badge-neutral">Source: Slov-Lex</span>
		</div>
		<h1>Every active consolidated law of Slovakia, machine-checked by a theorem prover.</h1>
		<p class="lead">
			We formalized <strong>{fmt(c.instruments)}</strong> in-force Slovak acts, decrees, and
			constitutional laws — spanning <strong>{fmt(c.sections)}</strong> sections and
			<strong>{fmt(c.subdivisions)}</strong> subdivisions — into Lean 4 structural data and proved
			<strong>{fmt(totalTheorems)}</strong> kernel-checked cross-reference theorems across
			<strong>{fmt(totalKernelRefs)}</strong> legal citations.
		</p>

		<div class="kpi-grid">
			<div class="kpi-card">
				<div class="kpi-label">Active Instruments</div>
				<div class="kpi-val num">{fmt(c.instruments)}</div>
				<div class="kpi-sub">of {fmt(c.catalog_total_acts)} cataloged (1918–2026)</div>
			</div>
			<div class="kpi-card">
				<div class="kpi-label">Kernel-Checked Refs</div>
				<div class="kpi-val num">{fmt(totalKernelRefs)}</div>
				<div class="kpi-sub">{fmt(c.shards)} shards · {fmt(totalTheorems)} theorems</div>
			</div>
			<div class="kpi-card kpi-danger">
				<div class="kpi-label">Dangling Internal Refs</div>
				<div class="kpi-val num">{fmt(c.tagged_internal_faults + c.plain_int_faults)}</div>
				<div class="kpi-sub">
					{fmt(c.tagged_internal_faults)} tagged · {fmt(summary.post_1993_plain_int_faults)} post-1993 plain-text
				</div>
			</div>
			<div class="kpi-card kpi-warn">
				<div class="kpi-label">Refs to Repealed Laws</div>
				<div class="kpi-val num">{fmt(c.tagged_repealed_external_refs)}</div>
				<div class="kpi-sub">
					pointing to {fmt(summary.unique_repealed_targets_cited)} repealed statutes
				</div>
			</div>
		</div>
	</section>

	<section id="notable" class="section">
		<div class="section-head">
			<h2>Notable Verified Defects</h2>
			<p>
				Concrete legislative errors in active Slovak codes proved by the Lean 4 kernel and verified
				directly against official Slov-Lex HTML.
			</p>
		</div>
		<div class="notable-grid">
			{#each summary.notable_cases as item}
				<article class="notable-card">
					<div class="notable-top">
						<span class="pill">{item.kind}</span>
						<a href={item.url} target="_blank" rel="noreferrer" class="mono ext-link">
							{item.citation} ↗
						</a>
					</div>
					<h3>{item.name}</h3>
					<div class="ref-pair mono">
						<span>{item.site}</span>
						<span class="arrow">→</span>
						<span class="target-bad">{item.target}</span>
					</div>
					<p>{item.explanation}</p>
				</article>
			{/each}
		</div>
	</section>

	<section id="corpus" class="section">
		<div class="section-head">
			<h2>Corpus & Check Summary</h2>
			<p>
				Every check below is generated deterministically from official Slov-Lex HTML. Amending
				articles in mixed omnibus acts ({fmt(c.amending_articles_skipped)} articles) and explicit
				historical-version citations ({fmt(c.historical_int_refs)}) are separated out to avoid false
				positives.
			</p>
		</div>

		<div class="two-col">
			<div class="panel">
				<h3>Formalized Instruments by Kind</h3>
				<div class="bar-list">
					{#each kindRows as row}
						<div class="bar-row">
							<div class="bar-meta">
								<span>{row.label}</span>
								<span class="mono">{fmt(row.count)} ({row.pct}%)</span>
							</div>
							<div class="bar-track">
								<div class="bar-fill" style="width: {Math.max(2, row.pct)}%"></div>
							</div>
						</div>
					{/each}
				</div>

				<h3 class="mt">Kernel Proof Matrix</h3>
				<table class="mini-table">
					<thead>
						<tr>
							<th>Check Class</th>
							<th class="right">Checked</th>
							<th class="right">Findings</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Tagged internal links</td>
							<td class="right mono">{fmt(c.tagged_internal_refs)}</td>
							<td class="right mono bad">{fmt(c.tagged_internal_faults)}</td>
						</tr>
						<tr>
							<td>Tagged footnote links</td>
							<td class="right mono">{fmt(c.tagged_footnote_refs)}</td>
							<td class="right mono ok">{fmt(c.tagged_footnote_faults)}</td>
						</tr>
						<tr>
							<td>Tagged external catalog links</td>
							<td class="right mono">{fmt(c.tagged_external_refs + c.tagged_external_footnote_refs)}</td>
							<td class="right mono ok">{fmt(c.tagged_external_faults)}</td>
						</tr>
						<tr>
							<td>External links → repealed acts</td>
							<td class="right mono">{fmt(c.tagged_external_refs + c.tagged_external_footnote_refs)}</td>
							<td class="right mono warn">{fmt(c.tagged_repealed_external_refs)}</td>
						</tr>
						<tr>
							<td>Plain-text internal citations</td>
							<td class="right mono">{fmt(c.plain_int_refs)}</td>
							<td class="right mono bad">{fmt(c.plain_int_faults)}</td>
						</tr>
						<tr>
							<td>Duplicate section designations</td>
							<td class="right mono">{fmt(c.sections)}</td>
							<td class="right mono warn">{fmt(c.duplicate_sections)}</td>
						</tr>
					</tbody>
				</table>
			</div>

			<div class="panel">
				<h3>Plain-Text Internal Faults by Enactment Decade</h3>
				<p class="panel-note">
					Pre-1993 federal Czechoslovak acts (including Czech National Council laws still marked
					active in Slov-Lex) account for {fmt(c.plain_int_faults - summary.post_1993_plain_int_faults)}
					rows; post-1993 Slovak Republic acts account for
					<strong>{fmt(summary.post_1993_plain_int_faults)}</strong> rows.
				</p>
				<div class="bar-list">
					{#each summary.plain_by_decade as [decade, count]}
						{@const pct = Math.round((Number(count) / maxDecadeCount) * 100)}
						{@const isModern = Number(String(decade).slice(0, 4)) >= 1990}
						<div class="bar-row">
							<div class="bar-meta">
								<span class="mono">{decade}</span>
								<span class="mono">{fmt(Number(count))}</span>
							</div>
							<div class="bar-track">
								<div
									class="bar-fill"
									class:bar-modern={isModern}
									style="width: {Math.max(2, pct)}%"
								></div>
							</div>
						</div>
					{/each}
				</div>
			</div>
		</div>
	</section>

	<section id="explorer" class="section">
		<div class="section-head">
			<h2>Interactive Fault Explorer</h2>
			<p>
				Inspect every kernel-proved defect and repealed-statute citation across all
				{fmt(c.instruments)} active instruments. Click any citation to open the official Slov-Lex
				text.
			</p>
		</div>

		<div class="explorer-bar">
			<div class="tabs" role="tablist">
				<button
					class="tab"
					class:active={activeTab === 'internal'}
					onclick={() => setTab('internal')}
				>
					Tagged Internal <span class="tab-count">{fmt(c.tagged_internal_faults)}</span>
				</button>
				<button
					class="tab"
					class:active={activeTab === 'plain_internal'}
					onclick={() => setTab('plain_internal')}
				>
					Plain-Text Internal <span class="tab-count">{fmt(c.plain_int_faults)}</span>
				</button>
				<button
					class="tab"
					class:active={activeTab === 'repealed'}
					onclick={() => setTab('repealed')}
				>
					Repealed Laws Cited <span class="tab-count">{fmt(summary.unique_repealed_targets_cited)}</span>
				</button>
				<button
					class="tab"
					class:active={activeTab === 'duplicates'}
					onclick={() => setTab('duplicates')}
				>
					Duplicate Sections <span class="tab-count">{fmt(c.duplicate_sections)}</span>
				</button>
				<button
					class="tab"
					class:active={activeTab === 'plain_external'}
					onclick={() => setTab('plain_external')}
				>
					Plain-Text External <span class="tab-count">{fmt(c.plain_ext_faults)}</span>
				</button>
			</div>

			<div class="controls">
				<input
					type="search"
					class="search-input"
					placeholder="Filter by act (e.g. 300/2005), title, or §..."
					bind:value={search}
					oninput={() => (page = 1)}
				/>
				{#if activeTab === 'plain_internal'}
					<div class="era-group">
						<button
							class="era-btn"
							class:active={eraFilter === 'post1993'}
							onclick={() => {
								eraFilter = 'post1993';
								page = 1;
							}}
						>
							Post-1993 SK ({fmt(summary.post_1993_plain_int_faults)})
						</button>
						<button
							class="era-btn"
							class:active={eraFilter === 'all'}
							onclick={() => {
								eraFilter = 'all';
								page = 1;
							}}
						>
							All ({fmt(c.plain_int_faults)})
						</button>
						<button
							class="era-btn"
							class:active={eraFilter === 'pre1993'}
							onclick={() => {
								eraFilter = 'pre1993';
								page = 1;
							}}
						>
							Pre-1993 CS
						</button>
					</div>
				{/if}
			</div>
		</div>

		<div class="table-wrap">
			{#if loadError}
				<div class="empty">Error loading fault dataset: {loadError}</div>
			{:else if !faults}
				<div class="empty">Loading verified fault tables…</div>
			{:else if activeRowCount === 0}
				<div class="empty">No matching entries for "{search}".</div>
			{:else if activeTab === 'internal'}
				<table class="data-table">
					<thead>
						<tr>
							<th>Statute</th>
							<th>Title</th>
							<th>Citing Site</th>
							<th>Missing Target Anchor</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredInternal.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation} ↗</a>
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
							<th>Statute</th>
							<th>Title</th>
							<th>Citing Provision</th>
							<th>Missing Target</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredPlainInternal.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={slovlexUrl(r.iri)} target="_blank" rel="noreferrer">{r.citation} ↗</a>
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
							<th>Repealed Statute</th>
							<th>Title</th>
							<th class="right">Active Refs</th>
							<th class="right">Citing Laws</th>
							<th>Sample Citing Laws</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredRepealed.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation} ↗</a>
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
							<th>Statute</th>
							<th>Title</th>
							<th>Context</th>
							<th>Duplicate Label</th>
							<th>DOM Anchor</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredDuplicates.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation} ↗</a>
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
							<th>Statute</th>
							<th>Title</th>
							<th>Citing Site</th>
							<th>Unresolved Citation</th>
						</tr>
					</thead>
					<tbody>
						{#each filteredPlainExternal.slice(sliceStart, sliceEnd) as r}
							<tr>
								<td class="mono nowrap">
									<a href={r.url} target="_blank" rel="noreferrer">{r.citation} ↗</a>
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
				<span class="pager-info">
					Showing {fmt(sliceStart + 1)}–{fmt(Math.min(sliceEnd, activeRowCount))} of {fmt(activeRowCount)}
				</span>
				<div class="pager-btns">
					<button disabled={safePage <= 1} onclick={() => (page = safePage - 1)}>← Prev</button>
					<span class="mono">Page {safePage} / {totalPages}</span>
					<button disabled={safePage >= totalPages} onclick={() => (page = safePage + 1)}>
						Next →
					</button>
				</div>
			</div>
		{/if}
	</section>

	<section id="methodology" class="section">
		<div class="section-head">
			<h2>Kernel Architecture & Continuous Sync</h2>
			<p>
				Built to stay synchronized with <em>Zbierka zákonov SR</em> automatically as Parliament
				enacts new laws and amendments.
			</p>
		</div>

		<div class="two-col">
			<div class="panel">
				<h3>How Lean 4 Checks 277,602 References</h3>
				<p>
					Linear list scans inside Lean's kernel exhaust memory on 25,922 statutes. Instead, every
					index (<code>allActsTree</code>, <code>repealedActsTree</code>, and per-statute
					<code>anchorTree</code> / <code>footnoteTree</code>) is emitted as a balanced binary tree
					(<code>IdxTree String</code>) split into <code>@[noinline]</code> subtrees. Each reference
					carries its bit-path witness, so <code>by decide</code> verifies every resolution in
					<strong>O(log N) (~15 kernel steps)</strong> with zero <code>sorry</code> and zero
					<code>native_decide</code>.
				</p>
				<h3 class="mt">Keeping Up with Future Laws</h3>
				<p>
					An incremental updater (<code>tools/sync_slovlex.py</code>) refreshes current-year and
					recently amended Slov-Lex entries, detects newly enacted or repealed laws, regenerates the
					Lean 4 shards, verifies all proofs with <code>lake build</code>, appends a longitudinal
					snapshot to <code>results/history.jsonl</code>, and rebuilds this static site via
					scheduled GitHub Actions every week.
				</p>
			</div>

			<div class="panel">
				<h3>Snapshot History</h3>
				<p class="panel-note">
					Every scheduled sync appends a verified snapshot so legislative defects can be tracked
					over time.
				</p>
				<table class="mini-table">
					<thead>
						<tr>
							<th>Date</th>
							<th class="right">Acts</th>
							<th class="right">Sections</th>
							<th class="right">Tagged Faults</th>
							<th class="right">Plain Faults</th>
							<th class="right">Repealed Refs</th>
						</tr>
					</thead>
					<tbody>
						{#each [...summary.history].reverse() as h}
							<tr>
								<td class="mono nowrap">{h.date}</td>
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
	</section>
</main>

<footer class="footer">
	<div class="container footer-inner">
		<div>
			<strong>Lean Slovak Law</strong> · Data from official
			<a href="https://www.slov-lex.sk" target="_blank" rel="noreferrer">Slov-Lex</a>
			(Zbierka zákonov SR) · Verified with Lean 4.23.0
		</div>
		<div class="mono">Snapshot {summary.snapshot_date}</div>
	</div>
</footer>

<style>
	.masthead {
		position: sticky;
		top: 0;
		z-index: 20;
		background: rgba(248, 247, 244, 0.92);
		backdrop-filter: blur(8px);
		border-bottom: 1px solid var(--border);
	}
	.masthead-inner {
		display: flex;
		align-items: center;
		justify-content: space-between;
		gap: 16px;
		padding-top: 14px;
		padding-bottom: 14px;
	}
	.brand {
		display: flex;
		align-items: center;
		gap: 12px;
	}
	.flag {
		display: inline-flex;
		align-items: center;
		justify-content: center;
		width: 36px;
		height: 36px;
		border-radius: 6px;
		background: var(--accent);
		color: #fff;
		font-weight: 700;
		font-size: 13px;
		letter-spacing: 0.06em;
	}
	.brand-title {
		font-family: var(--serif);
		font-size: 18px;
		font-weight: 700;
		line-height: 1.15;
	}
	.brand-sub {
		font-size: 12px;
		color: var(--ink-muted);
	}
	.nav {
		display: flex;
		gap: 20px;
		font-size: 14px;
		font-weight: 500;
	}
	.nav a {
		color: var(--ink-muted);
	}
	.nav a:hover {
		color: var(--ink);
		text-decoration: none;
	}

	.hero {
		padding: 48px 0 32px;
		border-bottom: 1px solid var(--border);
	}
	.badges {
		display: flex;
		flex-wrap: wrap;
		gap: 8px;
		margin-bottom: 16px;
	}
	.badge {
		font-size: 12px;
		font-weight: 600;
		padding: 4px 10px;
		border-radius: 999px;
		border: 1px solid var(--border);
	}
	.badge-ok {
		background: var(--ok-soft);
		color: var(--ok);
		border-color: #bfe4d3;
	}
	.badge-neutral {
		background: var(--surface);
		color: var(--ink-muted);
	}
	h1 {
		font-family: var(--serif);
		font-size: clamp(30px, 4.4vw, 48px);
		line-height: 1.12;
		letter-spacing: -0.02em;
		margin: 0 0 16px;
		max-width: 840px;
	}
	.lead {
		font-size: 17px;
		color: var(--ink-muted);
		max-width: 780px;
		margin: 0 0 32px;
	}

	.kpi-grid {
		display: grid;
		grid-template-columns: repeat(4, 1fr);
		gap: 14px;
	}
	.kpi-card {
		background: var(--surface);
		border: 1px solid var(--border);
		border-radius: 10px;
		padding: 18px 20px;
	}
	.kpi-danger {
		border-top: 3px solid var(--danger);
	}
	.kpi-warn {
		border-top: 3px solid var(--warn);
	}
	.kpi-label {
		font-size: 12px;
		text-transform: uppercase;
		letter-spacing: 0.06em;
		color: var(--ink-muted);
		font-weight: 600;
	}
	.kpi-val {
		font-family: var(--serif);
		font-size: 32px;
		font-weight: 700;
		margin: 6px 0 4px;
		line-height: 1.1;
	}
	.kpi-sub {
		font-size: 12.5px;
		color: var(--ink-faint);
	}

	.section {
		padding: 44px 0;
		border-bottom: 1px solid var(--border);
	}
	.section-head h2 {
		font-family: var(--serif);
		font-size: 26px;
		margin: 0 0 6px;
	}
	.section-head p {
		color: var(--ink-muted);
		margin: 0 0 24px;
		max-width: 760px;
	}

	.notable-grid {
		display: grid;
		grid-template-columns: repeat(2, 1fr);
		gap: 16px;
	}
	.notable-card {
		background: var(--surface);
		border: 1px solid var(--border);
		border-radius: 10px;
		padding: 20px;
	}
	.notable-top {
		display: flex;
		justify-content: space-between;
		align-items: center;
		gap: 8px;
		margin-bottom: 10px;
	}
	.pill {
		font-size: 11px;
		font-weight: 600;
		text-transform: uppercase;
		letter-spacing: 0.05em;
		padding: 3px 8px;
		border-radius: 4px;
		background: var(--danger-soft);
		color: var(--danger);
	}
	.ext-link {
		font-size: 13px;
		font-weight: 600;
	}
	.notable-card h3 {
		font-family: var(--serif);
		font-size: 19px;
		margin: 0 0 10px;
	}
	.ref-pair {
		display: inline-flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 8px;
		font-size: 13px;
		background: var(--surface-alt);
		padding: 6px 10px;
		border-radius: 6px;
		margin-bottom: 10px;
	}
	.arrow {
		color: var(--ink-faint);
	}
	.target-bad {
		color: var(--danger);
		font-weight: 600;
	}
	.notable-card p {
		margin: 0;
		font-size: 14px;
		color: var(--ink-muted);
	}

	.two-col {
		display: grid;
		grid-template-columns: 1fr 1fr;
		gap: 20px;
	}
	.panel {
		background: var(--surface);
		border: 1px solid var(--border);
		border-radius: 10px;
		padding: 22px;
	}
	.panel h3 {
		font-family: var(--serif);
		font-size: 18px;
		margin: 0 0 14px;
	}
	.panel p {
		font-size: 14px;
		color: var(--ink-muted);
		margin: 0 0 14px;
	}
	.panel-note {
		font-size: 13.5px;
		color: var(--ink-muted);
		margin: 0 0 16px;
	}
	.mt {
		margin-top: 24px !important;
	}

	.bar-list {
		display: flex;
		flex-direction: column;
		gap: 10px;
	}
	.bar-meta {
		display: flex;
		justify-content: space-between;
		font-size: 13px;
		margin-bottom: 4px;
	}
	.bar-track {
		height: 8px;
		background: var(--surface-alt);
		border-radius: 4px;
		overflow: hidden;
	}
	.bar-fill {
		height: 100%;
		background: var(--accent);
		border-radius: 4px;
	}
	.bar-modern {
		background: var(--danger);
	}

	.mini-table {
		width: 100%;
		border-collapse: collapse;
		font-size: 13px;
	}
	.mini-table th,
	.mini-table td {
		padding: 7px 6px;
		border-bottom: 1px solid var(--border);
		text-align: left;
	}
	.mini-table th {
		color: var(--ink-muted);
		font-weight: 600;
		font-size: 11.5px;
		text-transform: uppercase;
		letter-spacing: 0.04em;
	}

	.explorer-bar {
		display: flex;
		flex-direction: column;
		gap: 12px;
		margin-bottom: 14px;
	}
	.tabs {
		display: flex;
		flex-wrap: wrap;
		gap: 8px;
	}
	.tab {
		appearance: none;
		background: var(--surface);
		border: 1px solid var(--border);
		border-radius: 8px;
		padding: 8px 13px;
		font-size: 13.5px;
		font-weight: 500;
		color: var(--ink-muted);
		cursor: pointer;
		display: inline-flex;
		align-items: center;
		gap: 8px;
	}
	.tab:hover {
		border-color: var(--border-strong);
		color: var(--ink);
	}
	.tab.active {
		background: var(--ink);
		color: #fff;
		border-color: var(--ink);
	}
	.tab-count {
		font-family: var(--mono);
		font-size: 11.5px;
		padding: 1px 6px;
		border-radius: 999px;
		background: rgba(128, 128, 128, 0.16);
	}
	.tab.active .tab-count {
		background: rgba(255, 255, 255, 0.2);
	}

	.controls {
		display: flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 12px;
	}
	.search-input {
		flex: 1;
		min-width: 240px;
		padding: 9px 12px;
		border: 1px solid var(--border-strong);
		border-radius: 8px;
		background: var(--surface);
		font-size: 14px;
		color: var(--ink);
	}
	.era-group {
		display: inline-flex;
		border: 1px solid var(--border-strong);
		border-radius: 8px;
		overflow: hidden;
		background: var(--surface);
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
		background: var(--accent-soft);
		color: var(--accent);
		font-weight: 600;
	}

	.table-wrap {
		background: var(--surface);
		border: 1px solid var(--border);
		border-radius: 10px;
		overflow-x: auto;
	}
	.data-table {
		width: 100%;
		border-collapse: collapse;
		font-size: 13.5px;
	}
	.data-table th,
	.data-table td {
		padding: 10px 14px;
		border-bottom: 1px solid var(--border);
		text-align: left;
		vertical-align: top;
	}
	.data-table th {
		background: var(--surface-alt);
		font-size: 11.5px;
		text-transform: uppercase;
		letter-spacing: 0.05em;
		color: var(--ink-muted);
		font-weight: 600;
	}
	.data-table tr:last-child td {
		border-bottom: none;
	}
	.title-cell {
		max-width: 420px;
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
		font-weight: 600;
	}
	.warn {
		color: var(--warn);
		font-weight: 600;
	}
	.ok {
		color: var(--ok);
		font-weight: 600;
	}
	.empty {
		padding: 36px;
		text-align: center;
		color: var(--ink-muted);
	}

	.pager {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-top: 12px;
		font-size: 13px;
		color: var(--ink-muted);
	}
	.pager-btns {
		display: flex;
		align-items: center;
		gap: 10px;
	}
	.pager-btns button {
		padding: 6px 12px;
		border: 1px solid var(--border-strong);
		border-radius: 6px;
		background: var(--surface);
		cursor: pointer;
		font-size: 13px;
	}
	.pager-btns button:disabled {
		opacity: 0.45;
		cursor: not-allowed;
	}

	.footer {
		padding: 28px 0 40px;
		font-size: 13px;
		color: var(--ink-muted);
	}
	.footer-inner {
		display: flex;
		justify-content: space-between;
		flex-wrap: wrap;
		gap: 12px;
	}

	@media (max-width: 900px) {
		.kpi-grid {
			grid-template-columns: repeat(2, 1fr);
		}
		.notable-grid,
		.two-col {
			grid-template-columns: 1fr;
		}
		.nav {
			display: none;
		}
	}
	@media (max-width: 520px) {
		.kpi-grid {
			grid-template-columns: 1fr;
		}
	}
</style>
