// Lympha — interacciones mínimas
(function () {
  // Entradas suaves al hacer scroll
  var els = document.querySelectorAll('.rv');
  if ('IntersectionObserver' in window && !matchMedia('(prefers-reduced-motion: reduce)').matches) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); }
      });
    }, { rootMargin: '0px 0px -8% 0px' });
    els.forEach(function (el) { io.observe(el); });
  } else {
    els.forEach(function (el) { el.classList.add('in'); });
  }

  // Cerrar menús (<details>) al hacer clic afuera o con Escape
  var menus = document.querySelectorAll('details.dd, details.menu-m');
  document.addEventListener('click', function (ev) {
    menus.forEach(function (d) { if (d.open && !d.contains(ev.target)) d.open = false; });
  });
  document.addEventListener('keydown', function (ev) {
    if (ev.key === 'Escape') menus.forEach(function (d) { if (d.open) { d.open = false; d.querySelector('summary').focus(); } });
  });

  // Analítica: si existe gtag, registrar clics a WhatsApp y teléfono
  document.addEventListener('click', function (ev) {
    var a = ev.target.closest && ev.target.closest('a[href]');
    if (!a || typeof window.gtag !== 'function') return;
    if (a.href.indexOf('wa.me') > -1) { gtag('event', 'click_whatsapp'); gtag('event', 'generate_lead'); }
    else if (a.href.indexOf('tel:') === 0) gtag('event', 'click_phone');
  });
})();

// Menú fijo: sombra y fondo al desplazar
(function () {
  var nav = document.querySelector('.nav');
  if (!nav) return;
  var on = false;
  function check() { var s = window.scrollY > 24; if (s !== on) { on = s; nav.classList.toggle('is-scrolled', s); } }
  window.addEventListener('scroll', check, { passive: true });
  check();
})();

// Aviso de cookies + Google Analytics (solo si la web tiene un ID de medición configurado)
(function () {
  var id = window.LYMPHA_GA, box = document.getElementById('ck');
  if (!id || !box) return;
  var KEY = 'lympha_cookies';
  function get() { try { return localStorage.getItem(KEY); } catch (e) { return null; } }
  function set(v) { try { localStorage.setItem(KEY, v); } catch (e) {} }
  function loadGA() {
    if (window.gtag) return;
    var s = document.createElement('script');
    s.async = true; s.src = 'https://www.googletagmanager.com/gtag/js?id=' + id;
    document.head.appendChild(s);
    window.dataLayer = window.dataLayer || [];
    window.gtag = function () { dataLayer.push(arguments); };
    gtag('js', new Date()); gtag('config', id);
  }
  var v = get();
  if (v === 'si') loadGA(); else if (!v) box.hidden = false;
  box.addEventListener('click', function (ev) {
    var b = ev.target.closest('[data-ck]'); if (!b) return;
    set(b.getAttribute('data-ck')); box.hidden = true;
    if (b.getAttribute('data-ck') === 'si') loadGA();
  });
  document.querySelectorAll('[data-cookies]').forEach(function (b) {
    b.addEventListener('click', function () { box.hidden = false; });
  });
})();
