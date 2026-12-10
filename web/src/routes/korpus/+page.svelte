<script lang="ts">
	import summary from '$lib/data/summary.json';
	import { translations } from '$lib/i18n';
	import { appState } from '$lib/state.svelte';

	const t = $derived(translations[appState.lang]);
	const c = summary.counts;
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
</script>

<svelte:head>
	<title>{t.nav.corpus} — {t.brandTitle}</title>
</svelte:head>

<section class="band">
	<div class="editorial-grid">
		<div class="margin-col">
			<h1>{t.corpus.title}</h1>
			<p class="section-desc">
				{t.corpus.desc(appState.fmt(c.amending_articles_skipped), appState.fmt(c.historical_int_refs))}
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
									<span class="mono muted">{appState.fmt(row.count)} ({row.pct}%)</span>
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
								<td class="right mono">{appState.fmt(c.tagged_internal_refs)}</td>
								<td class="right mono bad">{appState.fmt(c.tagged_internal_faults)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.taggedFn}</td>
								<td class="right mono">{appState.fmt(c.tagged_footnote_refs)}</td>
								<td class="right mono ok">{appState.fmt(c.tagged_footnote_faults)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.taggedExt}</td>
								<td class="right mono">
									{appState.fmt(c.tagged_external_refs + c.tagged_external_footnote_refs)}
								</td>
								<td class="right mono ok">{appState.fmt(c.tagged_external_faults)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.repealedExt}</td>
								<td class="right mono">
									{appState.fmt(c.tagged_external_refs + c.tagged_external_footnote_refs)}
								</td>
								<td class="right mono warn">{appState.fmt(c.tagged_repealed_external_refs)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.plainInt}</td>
								<td class="right mono">{appState.fmt(c.plain_int_refs)}</td>
								<td class="right mono bad">{appState.fmt(c.plain_int_faults)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.crossAnchor}</td>
								<td class="right mono">{appState.fmt(c.cross_anchor_refs)}</td>
								<td class="right mono bad">{appState.fmt(c.cross_anchor_faults)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.plainExt}</td>
								<td class="right mono">{appState.fmt(c.plain_ext_refs)}</td>
								<td class="right mono warn">{appState.fmt(c.plain_ext_faults)}</td>
							</tr>
							<tr>
								<td>{t.corpus.matrixRows.dups}</td>
								<td class="right mono">{appState.fmt(c.sections)}</td>
								<td class="right mono warn">{appState.fmt(c.duplicate_sections)}</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>

			<div class="decade-block">
				<div class="decade-head">
					<div>
						<h3>{t.corpus.decadeTitle}</h3>
						<p class="muted small-note">
							{t.corpus.decadeNote(
								appState.fmt(c.plain_int_faults - summary.post_1993_plain_int_faults),
								appState.fmt(summary.post_1993_plain_int_faults)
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
							<div class="col-val mono">{appState.fmt(Number(count))}</div>
							<div class="col-track">
								<div class="col-fill" class:col-modern={isModern} style="height: {pct}%"></div>
							</div>
							<div class="col-label mono">{decade}</div>
						</div>
					{/each}
				</div>
			</div>

			{#if summary.cross_anchor_faults_by_target?.length}
				<div class="cross-block">
					<h3>{t.corpus.crossTitle}</h3>
					<p class="muted small-note">
						{t.corpus.crossDesc(appState.fmt(c.cross_anchor_faults))}
						{t.kpi.crossSub(appState.fmt(c.cross_anchor_refs), appState.fmt(c.cross_anchor_faults))}.
					</p>
					<table class="ledger-table">
						<thead>
							<tr>
								<th>{t.corpus.crossColTarget}</th>
								<th>{t.explorer.cols.title}</th>
								<th class="right">{t.corpus.crossColFaults}</th>
								<th class="right">{t.corpus.crossColCiting}</th>
							</tr>
						</thead>
						<tbody>
							{#each summary.cross_anchor_faults_by_target.slice(0, 10) as r}
								<tr>
									<td class="mono nowrap">
										<a href={r.url} target="_blank" rel="noreferrer">{r.citation}</a>
									</td>
									<td class="title-cell">{r.title}</td>
									<td class="right mono bad">{appState.fmt(r.fault_count)}</td>
									<td class="right mono">{appState.fmt(r.citing_acts)}</td>
								</tr>
							{/each}
						</tbody>
					</table>
				</div>
			{/if}
		</div>
	</div>
</section>

<style>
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
	h3 {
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
	.decade-block {
		padding-top: 32px;
		border-top: 1px solid var(--rule);
	}
	.cross-block {
		padding-top: 32px;
		border-top: 1px solid var(--rule);
	}
	.cross-block .small-note {
		margin-bottom: 16px;
	}
	.cross-block .title-cell {
		color: var(--ink-muted);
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

	@media (max-width: 960px) {
		.split-ledger {
			grid-template-columns: 1fr;
			gap: 28px;
		}
	}
	@media (max-width: 640px) {
		.decade-chart {
			gap: 6px;
		}
	}
</style>
