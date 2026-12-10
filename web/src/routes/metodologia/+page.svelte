<script lang="ts">
	import summary from '$lib/data/summary.json';
	import { translations } from '$lib/i18n';
	import { appState } from '$lib/state.svelte';

	const t = $derived(translations[appState.lang]);
	const c = summary.counts;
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
			.replace('{nonMembershipProofs}', appState.fmt(c.non_membership_proofs ?? 0));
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
	.mt {
		margin-top: 28px !important;
	}

	@media (max-width: 960px) {
		.method-grid {
			grid-template-columns: 1fr;
			gap: 28px;
		}
	}
</style>
