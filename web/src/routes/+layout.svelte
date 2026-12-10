<script lang="ts">
	import { onMount } from 'svelte';
	import { base } from '$app/paths';
	import { page } from '$app/state';
	import '../app.css';
	import summary from '$lib/data/summary.json';
	import { translations } from '$lib/i18n';
	import { appState } from '$lib/state.svelte';

	let { children } = $props();
	const t = $derived(translations[appState.lang]);

	onMount(() => {
		appState.init();
	});

	function isActive(route: string): boolean {
		const path = page.url.pathname.replace(/\/$/, '') || '/';
		const target = `${base}${route}`.replace(/\/$/, '') || '/';
		return path === target;
	}
</script>

<div class="shell">
	<header class="masthead">
		<div class="container masthead-inner">
			<a href="{base}/" class="brand">
				<span class="seal" aria-hidden="true">§</span>
				<span class="brand-text">
					<span class="brand-title">{t.brandTitle}</span>
					<span class="brand-sub">{t.brandSub}</span>
				</span>
			</a>

			<nav class="nav" aria-label="Main">
				<a href="{base}/" class:active={isActive('/')} aria-current={isActive('/') ? 'page' : undefined}>
					{t.nav.overview}
				</a>
				<a
					href="{base}/korpus"
					class:active={isActive('/korpus')}
					aria-current={isActive('/korpus') ? 'page' : undefined}
				>
					{t.nav.corpus}
				</a>
				<a
					href="{base}/register"
					class:active={isActive('/register')}
					aria-current={isActive('/register') ? 'page' : undefined}
				>
					{t.nav.explorer}
				</a>
				<a
					href="{base}/metodologia"
					class:active={isActive('/metodologia')}
					aria-current={isActive('/metodologia') ? 'page' : undefined}
				>
					{t.nav.methodology}
				</a>
			</nav>

			<div class="header-controls">
				<div class="lang-switch" role="group" aria-label="Language">
					<button
						type="button"
						class:active={appState.lang === 'sk'}
						onclick={() => appState.setLang('sk')}
						aria-pressed={appState.lang === 'sk'}
					>
						SK
					</button>
					<button
						type="button"
						class:active={appState.lang === 'en'}
						onclick={() => appState.setLang('en')}
						aria-pressed={appState.lang === 'en'}
					>
						EN
					</button>
				</div>

				<button
					type="button"
					class="theme-btn"
					onclick={() => appState.toggleTheme()}
					aria-label={appState.theme === 'light' ? t.themeToDark : t.themeToLight}
					title={appState.theme === 'light' ? t.themeToDark : t.themeToLight}
				>
					{#if appState.theme === 'light'}
						<svg
							width="16"
							height="16"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="1.75"
							stroke-linecap="round"
							stroke-linejoin="round"
							aria-hidden="true"
						>
							<path d="M21 12.79A9 9 0 1 1 11.21 3a7 7 0 0 0 9.79 9.79z" />
						</svg>
					{:else}
						<svg
							width="16"
							height="16"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="1.75"
							stroke-linecap="round"
							stroke-linejoin="round"
							aria-hidden="true"
						>
							<circle cx="12" cy="12" r="4" />
							<path
								d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41"
							/>
						</svg>
					{/if}
				</button>
			</div>
		</div>

		<!-- Mobile route strip -->
		<nav class="mobile-nav container" aria-label="Mobile navigation">
			<a href="{base}/" class:active={isActive('/')}>{t.nav.overview}</a>
			<a href="{base}/korpus" class:active={isActive('/korpus')}>{t.nav.corpus}</a>
			<a href="{base}/register" class:active={isActive('/register')}>{t.nav.explorer}</a>
			<a href="{base}/metodologia" class:active={isActive('/metodologia')}>{t.nav.methodology}</a>
		</nav>
	</header>

	<main class="container page-main">
		{@render children()}
	</main>

	<footer class="footer">
		<div class="container footer-inner">
			<div>
				<strong>{t.footer.project}</strong> · {t.footer.source}
				<a href="https://www.slov-lex.sk" target="_blank" rel="noreferrer">Slov-Lex</a>
				· {t.footer.verified}
			</div>
			<div class="mono muted">{t.footer.snapshot} {appState.fmtDate(summary.snapshot_date)}</div>
		</div>
	</footer>
</div>

<style>
	.shell {
		min-height: 100vh;
		display: flex;
		flex-direction: column;
	}
	.page-main {
		flex: 1;
		width: 100%;
	}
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
		gap: 24px;
		font-size: 14px;
	}
	.nav a {
		color: var(--ink-muted);
		padding: 4px 0;
		border-bottom: 2px solid transparent;
		transition:
			color 140ms ease-out,
			border-color 140ms ease-out;
	}
	.nav a:hover {
		color: var(--ink);
		text-decoration: none;
	}
	.nav a.active {
		color: var(--ink);
		font-weight: 500;
		border-bottom-color: var(--ink);
	}
	.mobile-nav {
		display: none;
		gap: 16px;
		padding-top: 8px;
		padding-bottom: 10px;
		border-top: 1px solid var(--rule);
		font-size: 13px;
		overflow-x: auto;
	}
	.mobile-nav a {
		color: var(--ink-muted);
		white-space: nowrap;
	}
	.mobile-nav a.active {
		color: var(--ink);
		font-weight: 600;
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
	.footer {
		padding: 28px 0 44px;
		border-top: 1px solid var(--rule-strong);
		font-size: 13px;
		color: var(--ink-muted);
	}
	.footer-inner {
		display: flex;
		justify-content: space-between;
		flex-wrap: wrap;
		gap: 12px;
	}
	.muted {
		color: var(--ink-muted);
	}

	@media (max-width: 900px) {
		.nav {
			display: none;
		}
		.mobile-nav {
			display: flex;
		}
	}
</style>
