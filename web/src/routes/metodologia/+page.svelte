<script lang="ts">
	import summary from '$lib/data/summary.json';
	import { translations } from '$lib/i18n';
	import { appState } from '$lib/state.svelte';

	const t = $derived(translations[appState.lang]);
	const c = summary.counts;
	const prec = summary.precision_audit;
	const l3 = summary.l3_pilot;
	const l3Tax = summary.l3_tax_pilot;
	const l3Crim = summary.l3_criminal_pilot;
	const build = summary.build_telemetry;

	const totalRefs =
		c.tagged_internal_refs +
		c.tagged_footnote_refs +
		c.tagged_external_refs +
		c.tagged_external_footnote_refs +
		c.plain_int_refs +
		c.plain_ext_refs +
		(c.cross_anchor_refs ?? 0) +
		(c.plain_cross_refs ?? 0);

	function fill(tpl: string): string {
		return tpl
			.replace('{totalRefs}', appState.fmt(totalRefs))
			.replace('{plainCrossRefs}', appState.fmt(c.plain_cross_refs ?? 0))
			.replace('{plainCrossFaults}', appState.fmt(c.plain_cross_faults ?? 0))
			.replace('{plainCrossFaultyActs}', appState.fmt(c.plain_cross_faulty_acts ?? 0))
			.replace('{metaTheorems}', appState.fmt(c.meta_theorems ?? 0))
			.replace('{nonMembershipProofs}', appState.fmt(c.non_membership_proofs ?? 0))
			.replace('{uniqueTargetsCertified}', appState.fmt(c.unique_targets_certified ?? 0));
	}

	function pct(v: number): string {
		const n = (v * 100).toFixed(1);
		return appState.lang === 'sk' ? `${n.replace('.', ',')} %` : `${n}%`;
	}
</script>

<svelte:head>
	<title>{t.nav.methodology} — {t.brandTitle}</title>
</svelte:head>

<section class="band">
	<div class="editorial-grid">
		<div class="margin-col">
			<h1>{t.methodology.title}</h1>
			<p class="section-desc">{t.methodology.desc}</p>
			{#if build}
				<p class="telemetry-note mono">
					{t.methodology.telemetryLine(
						appState.fmt(c.total_modules ?? 0),
						appState.fmt(c.total_theorems ?? 0),
						appState.fmt(Math.round(build.peak_child_rss_mb))
					)}
				</p>
			{/if}
		</div>

		<div class="main-col method-grid">
			<div class="prose-col">
				<h3>{fill(t.methodology.archTitle)}</h3>
				<p>{t.methodology.archBody}</p>
				<h3 class="mt">{t.methodology.plainCrossTitle}</h3>
				<p>{fill(t.methodology.plainCrossBody)}</p>
				<h3 class="mt">{t.methodology.metaTitle}</h3>
				<p>{fill(t.methodology.metaBody)}</p>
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
							<th class="right">{t.methodology.historyCols.cross}</th>
							<th class="right">{t.methodology.historyCols.repealed}</th>
						</tr>
					</thead>
					<tbody>
						{#each [...summary.history].reverse() as h}
							<tr>
								<td class="mono nowrap">{appState.fmtDate(h.date)}</td>
								<td class="right mono">{appState.fmt(h.instruments)}</td>
								<td class="right mono">{appState.fmt(h.sections)}</td>
								<td class="right mono bad">{appState.fmt(h.tagged_internal_faults)}</td>
								<td class="right mono bad">{appState.fmt(h.plain_int_faults)}</td>
								<td class="right mono bad">{appState.fmt(h.cross_anchor_faults ?? 0)}</td>
								<td class="right mono warn">{appState.fmt(h.tagged_repealed_external_refs)}</td>
							</tr>
						{/each}
					</tbody>
				</table>
			</div>
		</div>
	</div>
</section>

{#if prec}
	<section class="band">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.methodology.precisionTitle}</h2>
				<p class="section-desc">{t.methodology.precisionDesc}</p>

				<div class="prec-kpis">
					<div class="prec-kpi">
						<div class="prec-val ok num">
							{pct(prec.parser_precision.weighted_p)}
						</div>
						<div class="prec-label">{t.methodology.precisionKpiParser}</div>
						<div class="prec-sub">
							{t.methodology.precisionKpiParserSub(
								appState.fmt(prec.parser_precision.pooled_unweighted.k),
								appState.fmt(prec.parser_precision.pooled_unweighted.n)
							)}
						</div>
					</div>
					<div class="prec-kpi">
						<div class="prec-val num">
							{pct(prec.substantive_precision.weighted_p)}
						</div>
						<div class="prec-label">{t.methodology.precisionKpiSubst}</div>
						<div class="prec-sub mono">
							{t.methodology.precisionKpiSubstSub(
								pct(prec.substantive_precision.stratified_ci95[0]),
								pct(prec.substantive_precision.stratified_ci95[1])
							)}
						</div>
					</div>
				</div>
			</div>

			<div class="main-col">
				<table class="ledger-table">
					<thead>
						<tr>
							<th>{t.methodology.precisionCols.stratum}</th>
							<th class="right">{t.methodology.precisionCols.pop}</th>
							<th class="right">{t.methodology.precisionCols.sample}</th>
							<th class="right">{t.methodology.precisionCols.parser}</th>
							<th class="right">{t.methodology.precisionCols.substantive}</th>
							<th class="right">{t.methodology.precisionCols.ci}</th>
						</tr>
					</thead>
					<tbody>
						{#each prec.strata as s}
							<tr>
								<td>{t.methodology.precisionStrata[s.code] ?? s.label}</td>
								<td class="right mono">{appState.fmt(s.N)}</td>
								<td class="right mono">{appState.fmt(s.n)}</td>
								<td class="right mono ok">{pct(s.parser_p)}</td>
								<td class="right mono">{pct(s.substantive_p)}</td>
								<td class="right mono muted nowrap">
									{s.is_census
										? '—'
										: `${pct(s.substantive_ci95[0])}–${pct(s.substantive_ci95[1])}`}
								</td>
							</tr>
						{/each}
					</tbody>
				</table>
				<p class="muted small-note mt-sm">{t.methodology.precisionFootnote}</p>
			</div>
		</div>
	</section>
{/if}

{#if l3}
	<section class="band">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.methodology.l3Title}</h2>
				<p class="section-desc">{t.methodology.l3Desc}</p>
				<p class="telemetry-note mono ok">
					{t.methodology.l3Badge(
						appState.fmt(l3.theorems_total),
						appState.fmt(l3.general_theorems),
						appState.fmt(l3.boundary_theorems)
					)}
				</p>
				<a href={l3.url} target="_blank" rel="noreferrer" class="ext-link mono">
					{t.methodology.l3OpenSlovlex} ↗
				</a>
			</div>

			<div class="main-col l3-list">
				{#each t.methodology.l3Items as item}
					<article class="l3-row">
						<div class="l3-ref mono">{item.ref}</div>
						<div class="l3-body">
							<h3>{item.title}</h3>
							<p>{item.body}</p>
						</div>
					</article>
				{/each}
			</div>
		</div>
	</section>
{/if}

{#if l3Tax}
	<section class="band">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.methodology.l3TaxTitle}</h2>
				<p class="section-desc">{t.methodology.l3TaxDesc}</p>
				<p class="telemetry-note mono ok">
					{t.methodology.l3Badge(
						appState.fmt(l3Tax.theorems_total),
						appState.fmt(l3Tax.general_theorems),
						appState.fmt(l3Tax.boundary_theorems)
					)}
				</p>
				<a href={l3Tax.url} target="_blank" rel="noreferrer" class="ext-link mono">
					{t.methodology.l3TaxOpenSlovlex} ↗
				</a>
			</div>

			<div class="main-col l3-list">
				{#each t.methodology.l3TaxItems as item}
					<article class="l3-row">
						<div class="l3-ref mono">{item.ref}</div>
						<div class="l3-body">
							<h3>{item.title}</h3>
							<p>{item.body}</p>
						</div>
					</article>
				{/each}
			</div>
		</div>
	</section>
{/if}

{#if l3Crim}
	<section class="band">
		<div class="editorial-grid">
			<div class="margin-col">
				<h2>{t.methodology.l3CrimTitle}</h2>
				<p class="section-desc">{t.methodology.l3CrimDesc}</p>
				<p class="telemetry-note mono ok">
					{t.methodology.l3Badge(
						appState.fmt(l3Crim.theorems_total),
						appState.fmt(l3Crim.general_theorems),
						appState.fmt(l3Crim.boundary_theorems)
					)}
				</p>
				<a href={l3Crim.url} target="_blank" rel="noreferrer" class="ext-link mono">
					{t.methodology.l3CrimOpenSlovlex} ↗
				</a>
			</div>

			<div class="main-col l3-list">
				{#each t.methodology.l3CrimItems as item}
					<article class="l3-row">
						<div class="l3-ref mono">{item.ref}</div>
						<div class="l3-body">
							<h3>{item.title}</h3>
							<p>{item.body}</p>
						</div>
					</article>
				{/each}
			</div>
		</div>
	</section>
{/if}

<style>
	.method-grid {
		display: grid;
		grid-template-columns: 1fr 1.05fr;
		gap: 40px;
		align-items: start;
	}
	h3 {
		font-family: var(--serif);
		font-size: 18px;
		font-weight: 500;
		margin: 0 0 12px;
	}
	.prose-col p {
		font-size: 14.5px;
		color: var(--ink-muted);
		margin: 0 0 14px;
		max-width: 62ch;
	}
	.small-note {
		font-size: 13.5px;
		margin: 0 0 14px;
	}
	.telemetry-note {
		font-size: 12px;
		color: var(--ink-faint);
		margin: 14px 0 10px;
	}
	.ext-link {
		display: inline-block;
		font-size: 12.5px;
		margin-top: 4px;
	}
	.mt {
		margin-top: 28px !important;
	}
	.mt-sm {
		margin-top: 14px;
	}

	.prec-kpis {
		display: flex;
		flex-direction: column;
		gap: 16px;
		margin-top: 20px;
		padding-top: 16px;
		border-top: 1px solid var(--rule);
	}
	.prec-val {
		font-family: var(--serif);
		font-size: 28px;
		font-weight: 500;
		line-height: 1.1;
		margin-bottom: 3px;
	}
	.prec-label {
		font-size: 13px;
		font-weight: 600;
		color: var(--ink);
	}
	.prec-sub {
		font-size: 12px;
		color: var(--ink-faint);
		margin-top: 2px;
	}

	.l3-list {
		border-top: 1px solid var(--rule-strong);
	}
	.l3-row {
		display: grid;
		grid-template-columns: 150px minmax(0, 1fr);
		gap: 24px;
		padding: 18px 0;
		border-bottom: 1px solid var(--rule);
	}
	.l3-row:last-child {
		border-bottom: none;
	}
	.l3-ref {
		font-size: 13px;
		font-weight: 600;
		color: var(--ink);
		padding-top: 2px;
	}
	.l3-body h3 {
		font-size: 17px;
		margin: 0 0 6px;
	}
	.l3-body p {
		font-size: 14.5px;
		color: var(--ink-muted);
		margin: 0;
		max-width: 64ch;
	}

	@media (max-width: 960px) {
		.method-grid {
			grid-template-columns: 1fr;
			gap: 28px;
		}
	}
	@media (max-width: 640px) {
		.l3-row {
			grid-template-columns: 1fr;
			gap: 6px;
		}
	}
</style>
