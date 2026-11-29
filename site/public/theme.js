// The nav's sun/moon toggle: flips data-theme and keeps the choice in localStorage.
(() => {
  const html = document.documentElement, btn = document.querySelector('.lu-theme');
  const dark = () => html.dataset.theme ? html.dataset.theme === 'dark' : matchMedia('(prefers-color-scheme: dark)').matches;
  const label = () => btn.setAttribute('aria-label', dark() ? 'Switch to light theme' : 'Switch to dark theme');
  btn.addEventListener('click', () => {
    const next = dark() ? 'light' : 'dark';
    html.dataset.theme = html.dataset.tone = next;
    try { localStorage.setItem('luther-theme', next); } catch {}
    document.querySelectorAll('meta[name="theme-color"]').forEach(m => m.content = next === 'dark' ? '#0a0a0a' : '#f9f9f9');
    // the hero's ASCII field reads its colours when it mounts: draw it again in the new ones
    const ascii = document.querySelector('.hero__window');
    if (ascii?.__fx) import(new URL('assets/effects/fx.js', document.baseURI).href).then(fx => { fx.unmountAll(ascii.parentElement); fx.mountAll(ascii.parentElement); });
    label();
  });
  label();
})();
