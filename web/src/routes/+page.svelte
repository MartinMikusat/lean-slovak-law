<script lang="ts">
	import { base } from '$app/paths';
	import summary from '$lib/data/summary.json';
	import { translations } from '$lib/i18n';
	import { appState } from '$lib/state.svelte';

	const t = $derived(translations[appState.lang]);
	const c = summary.counts;
	const totalKernelRefs =
		c.tagged_internal_refs +
		c.tagged_footnote_refs +
		c.tagged_external_refs +
		c.tagged_external_footnote_refs +
		c.plain_int_refs +
		c.cross_anchor_refs +
		c.plain_ext_refs +
		c.plain_cross_refs;
	const totalTheorems = c.total_theorems;
	const totalInternalFaults = c.tagged_internal_faults + c.plain_int_faults;
	const totalBrokenRefs = totalInternalFaults + c.cross_anchor_faults + c.plain_cross_faults;
</script>

<svelte:head>
	<title>{t.pageTitle}</title>
</svelte:head>

<section class="hero">
	<div class="editorial-grid">
		<aside class="margin-col hero-meta">
			<div class="meta-item">
				<span class="meta-dot" aria-hidden="true"></span>
				<span class="mono">{t.hero.metaVerified}</span>
			</div>
			<div class="meta-line">
				{t.hero.metaSnapshot} <span class="mono">{appState.fmtDate(summary.snapshot_date)}</span>
			</div>
			<div class="meta-line">{t.hero.metaSource}</div>
		</aside>

		<div class="main-col">
			<h1>{t.hero.title}</h1>
			<p class="lead">
				{t.hero.leadPre}<strong>{appState.fmt(c.instruments)}</strong>{t.hero.leadInstruments}{t.hero
					.leadMid}<strong>{appState.fmt(c.sections)}</strong>{t.hero.leadSections}<strong
					>{appState.fmt(c.subdivisions)}</strong
				>{t.hero.leadSubs}<strong>{appState.fmt(totalTheorems)}</strong>{t.hero.leadTheorems}<strong
					>{appState.fmt(totalKernelRefs)}</strong
				>{t.hero.leadRefs}
			</p>
		</div>
	</div>

	<div class="ledger-strip">
		<a href="{base}/korpus" class="ledger-cell">
			<div class="ledger-val num">{appState.fmt(c.instruments)}</div>
			<div class="ledger-label">{t.kpi.instruments}</div>
			<div class="ledger-sub">{t.kpi.instrumentsSub(appState.fmt(c.catalog_total_acts))}</div>
		</a>
		<a href="{base}/metodologia" class="ledger-cell">
			<div class="ledger-val num">{appState.fmt(totalKernelRefs)}</div>
			<div class="ledger-label">{t.kpi.refs}</div>
			<div class="ledger-sub">
				{t.kpi.refsSub(appState.fmt(c.total_modules ?? c.shards + c.cross_shards + 12), appState.fmt(totalTheorems))}
			</div>
		</a>
		<a href="{base}/register" class="ledger-cell">
			<div class="ledger-val num bad">{appState.fmt(totalBrokenRefs)}</div>
			<div class="ledger-label">{t.kpi.dangling}</div>
			<div class="ledger-sub">
				{t.kpi.danglingSub(
					appState.fmt(c.tagged_internal_faults),
					appState.fmt(c.cross_anchor_faults),
					appState.fmt(c.plain_cross_faults),
					appState.fmt(summary.post_1993_plain_int_faults)
				)}
			</div>
		</a>
		<a href="{base}/register" class="ledger-cell">
			<div class="ledger-val num warn">{appState.fmt(c.tagged_repealed_external_refs)}</div>
			<div class="ledger-label">{t.kpi.repealed}</div>
			<div class="ledger-sub">
				{t.kpi.repealedSub(appState.fmt(summary.unique_repealed_targets_cited))}
			</div>
		</a>
	</div>
</section>

<section class="band">
	<div class="editorial-grid">
		<div class="margin-col">
			<h2>{t.notable.title}</h2>
			<p class="section-desc">{t.notable.desc}</p>
			<p class="sample-note mono">
				{t.notableSubtitleCount(appState.fmt(totalInternalFaults))}
			</p>
			<p class="sample-note mono">
				<a href="{base}/register/?tab=plainCross"
					>{t.plainCrossEntry(
						appState.fmt(c.plain_cross_faults),
						appState.fmt(c.plain_cross_refs),
						appState.fmt(c.plain_cross_faulty_acts)
					)}</a
				>
			</p>
			<p class="sample-note mono">
				{t.proofNote(appState.fmt(c.meta_theorems), appState.fmt(c.non_membership_proofs))}
			</p>
			<a href="{base}/register" class="cta-link">
				{t.openFullRegister(appState.fmt(totalBrokenRefs + c.tagged_repealed_external_refs))}
				<svg
					width="14"
					height="14"
					viewBox="0 0 24 24"
					fill="none"
					stroke="currentColor"
					stroke-width="1.75"
					stroke-linecap="round"
					stroke-linejoin="round"
					aria-hidden="true"
				>
					<path d="M5 12h14M13 6l6 6-6 6" />
				</svg>
			</a>
		</div>

		<div class="main-col docket">
			{#each t.notable.cases as item}
				<article class="docket-row">
					<div class="docket-left">
						<a href={item.url} target="_blank" rel="noreferrer" class="docket-cit mono">
							{item.citation}
							<svg
								width="12"
								height="12"
								viewBox="0 0 24 24"
								fill="none"
								stroke="currentColor"
								stroke-width="1.75"
								stroke-linecap="round"
								stroke-linejoin="round"
								aria-hidden="true"
							>
								<path d="M7 17L17 7M7 7h10v10" />
							</svg>
						</a>
						<div class="docket-kind">{item.kind}</div>
					</div>
					<div class="docket-body">
						<h3>{item.name}</h3>
						<div class="proof-line mono">
							<span>{item.site}</span>
							<svg
								width="14"
								height="14"
								viewBox="0 0 24 24"
								fill="none"
								stroke="currentColor"
								stroke-width="1.5"
								stroke-linecap="round"
								stroke-linejoin="round"
								aria-hidden="true"
							>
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

<style>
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

	.ledger-strip {
		display: grid;
		grid-template-columns: repeat(4, 1fr);
		border-top: 1px solid var(--rule);
	}
	.ledger-cell {
		display: block;
		color: inherit;
		text-decoration: none;
		padding: 22px 20px 26px 0;
		border-right: 1px solid var(--rule);
		transition: background-color 140ms ease-out;
	}
	.ledger-cell:hover {
		text-decoration: none;
		background: var(--bg-subtle);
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

	.sample-note {
		font-size: 12px;
		color: var(--ink-faint);
		margin: 14px 0 12px;
	}
	.cta-link {
		display: inline-flex;
		align-items: center;
		gap: 6px;
		font-size: 13.5px;
		font-weight: 500;
	}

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

	@media (max-width: 960px) {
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
	}
</style>
