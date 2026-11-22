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
