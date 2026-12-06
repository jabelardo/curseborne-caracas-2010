// The top bar (style.css: it stays at the top while the page scrolls). Its height goes into --top-h, so anchors and
// the place pages' side column stop under it; a ResizeObserver follows it when it wraps or the web font arrives. On
// phones the menu scrolls sideways: the current page's link is brought into view, and the fade at its right edge goes
// once it is scrolled to its end. Loaded right after the bar, before the page's text, so a link to an anchor already
// lands clear of it.
(function () {
  var bar = document.querySelector('.top');
  if (!bar) return;
  var root = document.documentElement;
  function size() { root.style.setProperty('--top-h', bar.offsetHeight + 'px'); }
  size();
  if (window.ResizeObserver) new ResizeObserver(size).observe(bar);
  else window.addEventListener('resize', size);
  var nav = bar.querySelector('nav');
  if (!nav) return;
  var current = nav.querySelector('[aria-current]');
  if (current && nav.scrollWidth > nav.clientWidth) {
    nav.scrollLeft = current.offsetLeft - nav.offsetLeft - (nav.clientWidth - current.offsetWidth) / 2;
  }
  function end() { nav.classList.toggle('at-end', nav.scrollLeft + nav.clientWidth >= nav.scrollWidth - 2); }
  end();
  nav.addEventListener('scroll', end, { passive: true });
  window.addEventListener('resize', end);
})();
