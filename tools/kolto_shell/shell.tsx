// Entry for the Kolto Labs navbar, settings dialog and music as a standalone
// bundle. It renders the real Nav, PrefsProvider and PolicyDialogs from
// kolto-labs/site; only react-router is swapped (router-shim.tsx).
import { createRoot } from 'react-dom/client';
import './styles/global.css';
import './styles/chrome.css';
import './styles/policy.css';
import { PrefsProvider } from './lib/prefs';
import { Nav } from './components/Nav';
import { PolicyDialogs } from './components/Policies';
import { bootEngine } from './engine';
import { notifyRoute } from './engine/host';

export interface ShellOptions {
  /** Sound for visitors who haven't chosen yet. The kolto-labs.org default is "on". */
  defaultSound?: 'on' | 'off';
}

const SOUND_KEY = 'kolto:sound';

function seedDefaultSound(want: 'on' | 'off') {
  try {
    const cookie = document.cookie.split(';').some((p) => p.trim().startsWith('kolto_sound='));
    if (!cookie && localStorage.getItem(SOUND_KEY) === null) localStorage.setItem(SOUND_KEY, want);
  } catch {
    /* storage blocked: the shell falls back to its own default */
  }
}

function mount(el: HTMLElement, opts: ShellOptions = {}) {
  if (opts.defaultSound) seedDefaultSound(opts.defaultSound);
  // The explorer is a Projects-style page for the adaptive score.
  bootEngine(() => 'Projects');
  createRoot(el).render(
    <PrefsProvider>
      <Nav />
      <PolicyDialogs />
      <div className="crt-overlay" aria-hidden="true" />
    </PrefsProvider>,
  );
}

/** Tell the score the visitor moved somewhere new (a script opened, a jump). */
function navigated() {
  try {
    notifyRoute('Projects', false);
  } catch {
    /* engine not started yet: nothing to nudge */
  }
}

(window as unknown as { KoltoShell: unknown }).KoltoShell = { mount, navigated };
