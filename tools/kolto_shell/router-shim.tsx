// Stands in for `react-router` when the Kolto Labs navbar runs outside the
// Kolto Labs site. Menu links go to kolto-labs.org; the only in-page
// "navigation" is the hash that opens a dialog.
import { useMemo, useSyncExternalStore, type AnchorHTMLAttributes, type ReactNode } from 'react';

const ORIGIN = 'https://kolto-labs.org/site';
const absolute = (to: string) => (/^https?:/.test(to) ? to : ORIGIN + (to.startsWith('/') ? to : `/${to}`));

const listeners = new Set<() => void>();
let navKey = 0;
const emit = () => listeners.forEach((fn) => fn());
if (typeof window !== 'undefined') {
  window.addEventListener('hashchange', emit);
  window.addEventListener('popstate', emit);
}
const subscribe = (fn: () => void) => {
  listeners.add(fn);
  return () => {
    listeners.delete(fn);
  };
};
const snapshot = () => `${location.hash}|${navKey}`;

export function useLocation() {
  const snap = useSyncExternalStore(subscribe, snapshot, () => '|0');
  return useMemo(() => {
    const [hash, key] = snap.split('|');
    return { pathname: location.pathname, search: location.search, hash, key };
  }, [snap]);
}

type To = string | { pathname?: string; search?: string; hash?: string };

export function useNavigate() {
  return (to: To) => {
    if (typeof to === 'string') {
      // Only the menu-letter hotkeys (A, P, R...) take this path, and they would
      // throw someone out of a script they're reading. Clicking a menu link
      // still goes to kolto-labs.org; the other hotkeys (M, C, S, T, ?) work.
      return;
    }
    const url = (to.pathname ?? location.pathname) + (to.search ?? location.search) + (to.hash ?? '');
    history.replaceState(history.state, '', url);
    navKey++;
    emit();
  };
}

type LinkProps = Omit<AnchorHTMLAttributes<HTMLAnchorElement>, 'href' | 'className'> & {
  to: string;
  className?: string | ((s: { isActive: boolean }) => string | undefined);
  children?: ReactNode;
};

export function Link({ to, className, children, ...rest }: LinkProps) {
  const cls = typeof className === 'function' ? className({ isActive: false }) : className;
  return (
    <a href={absolute(to)} className={cls} {...rest}>
      {children}
    </a>
  );
}

export const NavLink = Link;
