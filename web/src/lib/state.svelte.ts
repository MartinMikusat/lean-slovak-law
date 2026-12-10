import type { Lang } from './i18n';

export type Theme = 'light' | 'dark';

class AppState {
	lang = $state<Lang>('sk');
	theme = $state<Theme>('light');
	initialized = false;

	init() {
		if (this.initialized || typeof window === 'undefined') return;
		this.initialized = true;
		try {
			const savedLang = localStorage.getItem('sklaw-lang');
			if (savedLang === 'en' || savedLang === 'sk') {
				this.lang = savedLang;
			}
			const curTheme = document.documentElement.getAttribute('data-theme');
			if (curTheme === 'dark' || curTheme === 'light') {
				this.theme = curTheme;
			} else if (window.matchMedia('(prefers-color-scheme: dark)').matches) {
				this.theme = 'dark';
			}
		} catch {
			// ignore storage errors
		}
	}

	setLang(next: Lang) {
		this.lang = next;
		if (typeof document !== 'undefined') {
			document.documentElement.setAttribute('lang', next);
		}
		try {
			localStorage.setItem('sklaw-lang', next);
		} catch {
			// ignore
		}
	}

	toggleTheme() {
		const next: Theme = this.theme === 'light' ? 'dark' : 'light';
		this.theme = next;
		if (typeof document !== 'undefined') {
			document.documentElement.setAttribute('data-theme', next);
		}
		try {
			localStorage.setItem('sklaw-theme', next);
		} catch {
			// ignore
		}
	}

	fmt(n: number): string {
		return n.toLocaleString(this.lang === 'sk' ? 'sk-SK' : 'en-US');
	}

	fmtDate(iso: string): string {
		const [y, m, d] = iso.split('-');
		if (this.lang === 'sk' && y && m && d) return `${Number(d)}. ${Number(m)}. ${y}`;
		return iso;
	}

	formatAnchor(a: string): string {
		const fnLabel = this.lang === 'sk' ? 'Poznámka ' : 'Footnote ';
		return a
			.replace(/^paragraf-/, '§ ')
			.replace(/\.odsek-/g, ' ods. ')
			.replace(/\.pismeno-/g, ' písm. ')
			.replace(/\.bod-/g, ' bod ')
			.replace(/^ustavnyclanok-/, 'Čl. ')
			.replace(/^poznamky\.poznamka-/, fnLabel);
	}
}

export const appState = new AppState();

export function slovlexUrl(iri: string): string {
	const [y, num] = iri.split('/');
	return `https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/${y}/${num}/`;
}
