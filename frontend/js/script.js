'use strict';

/* ---------- Catalog data ---------- */
const CATALOG = {
  turbines: {
    bg: 'turbo', prefix: 'turbo', next: ['rims', 'icon-rim'],
    items: [
      'G-XRace GXR55-88 0.25″ Map Groove', 'G-Series II G25-585 48mm Turbocharge',
      'G-Series II G25-700 54mm', 'G-Series II G30-825 58mm', 'G-Series II G35-990 62mm',
      'G-Series II G40-1000 62mm', 'G-Series II G42-1325C Compact 71mm',
      'G-Series II G42-1325C Compact 73mm', 'G-Series II G42-1585 79mm', 'G-XRace GXR42-72 72.9mm'
    ]
  },
  rims: {
    bg: 'rims', prefix: 'rims', next: ['exhaust', 'icon-exhaust'],
    items: [
      'Vossen LC3-02 Forged', '827M Alloy Wheels In Gold/Bronze', '829M Alloy Wheels In Matt Black',
      'Titan 7 T-S5 Forged 5 Spoke Alloy', 'Titan 7 T-Series Forged Alloy',
      'Vossen S21-02 Alloy Wheels', 'Genuine 826M Alloy Wheels', 'Genuine BMW M Performance',
      'Genuine 829M Alloy Wheels', 'Genuine M Performance 825M'
    ]
  },
  exhaust: {
    bg: 'exh', prefix: 'exh', next: ['coilovers', 'icon-coilover'],
    items: [
      'Scorpion Non-Resonated 3″ Cat Back', 'Scorpion Resonated 3″ GPF Back',
      'Milltek Non-Resonated 2.75″ Cat', 'Milltek Non-Resonated 2.5″ Cat', 'Scorpion 3″ Cat Back-Valved',
      'Scorpion 2.75″ Cat Back-Valved', 'Scorpion 3.5″ Cat Back-Valved', 'Milltek Resonated 3″ Cat-Valved',
      'Milltek Resonated 3″ Cat EC-Approved', 'Scorpion Resonated 3″ GPF WithBox'
    ]
  },
  coilovers: {
    bg: 'coil', prefix: 'coil', next: ['turbines', 'icon-turbine'],
    items: [
      'MeisterR ZetaCRD Coilovers Mazda Mx-5', 'MeisterR ZetaCRD Coilovers Mazda Mx-5',
      'MeisterR ClubRace Coilovers Honda Civic', 'MeisterR ZetaCRD Coilovers Toyota',
      'BC Racing BR-Series Coilovers Volkswagen', 'BC Racing BR-Series Coilovers Honda S2k',
      'BC Racing BR-Series Coilovers Porsche', 'BC Racing BR-Series Coilovers Mercedes b.',
      'Dynamic Pro Sport Coilovers Honda Civic EP3 Type R', 'Dynamic Pro Sport Coilovers Suzuki Swift'
    ]
  }
};

const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];

/* ---------- Render catalog pages ---------- */
function renderCatalogs() {
  for (const [key, c] of Object.entries(CATALOG)) {
    const page = $('#page-' + key);
    page.style.backgroundImage = `url('img/bg/${c.bg}.jpg')`;
    const cards = c.items.map((name, i) => {
      const n = String(i + 1).padStart(2, '0');
      return `<button class="card" data-name="${name}" type="button">
        <img src="img/products/${c.prefix}-${n}.png" alt="${name}" loading="lazy">
        <span>${name}</span></button>`;
    }).join('');
    page.innerHTML = `
      <a class="back" href="#home">← Back to Home</a>
      <div class="frame"><div class="grid">${cards}</div></div>
      <h2>Decide &amp; Order</h2>
      <div class="nextwrap">
        <a class="next" href="#${c.next[0]}">Next Page» <img src="img/products/${c.next[1]}.png" alt=""></a>
      </div>`;
  }
}

/* ---------- Simple hash router ---------- */
const PAGES = ['home', 'turbines', 'rims', 'exhaust', 'coilovers'];
const HOME_ANCHORS = ['catalog', 'signature', 'contact', 'engineering', 'location', 'brands', 'book', 'instagram', 'fame'];

function route() {
  const id = location.hash.replace('#', '') || 'home';
  let page = 'home', anchor = null;
  if (PAGES.includes(id)) page = id;
  else if (HOME_ANCHORS.includes(id)) anchor = id;

  $$('.page').forEach(p => p.classList.toggle('is-active', p.dataset.page === page));
  if (anchor) {
    const el = document.getElementById(anchor);
    requestAnimationFrame(() => el && el.scrollIntoView({ behavior: 'smooth', block: 'start' }));
  } else {
    window.scrollTo(0, 0);
  }
  document.title = (page === 'home' ? 'Our Garage — Performance Tuning'
    : page[0].toUpperCase() + page.slice(1) + ' — Our Garage');
}

/* ---------- Menu ---------- */
const menu = $('#menu');
function toggleMenu(open) {
  menu.classList.toggle('is-open', open);
  menu.setAttribute('aria-hidden', String(!open));
  document.body.style.overflow = open ? 'hidden' : '';
}
$('#burger').addEventListener('click', () => toggleMenu(true));
$('#menuClose').addEventListener('click', () => toggleMenu(false));
$$('[data-close]').forEach(a => a.addEventListener('click', () => toggleMenu(false)));
document.addEventListener('keydown', e => { if (e.key === 'Escape') toggleMenu(false); });

/* ---------- Order dialog ---------- */
const dlg = $('#orderDialog'), form = $('#orderForm'), done = $('#orderDone');
function openOrder(name) {
  $('#orderItem').textContent = name;
  form.hidden = false; done.hidden = true; form.reset();
  dlg.showModal();
}
document.addEventListener('click', e => {
  const card = e.target.closest('.card');
  if (card) return openOrder(card.dataset.name);
  const btn = e.target.closest('[data-order]');
  if (btn) openOrder(btn.dataset.order);
});
form.addEventListener('submit', e => {
  const submitter = e.submitter;
  if (submitter && submitter.value === 'cancel') return;      // close button
  e.preventDefault();
  // Demo only: no backend. Connect to your own endpoint here (fetch / email service).
  const data = Object.fromEntries(new FormData(form));
  data.item = $('#orderItem').textContent;
  console.log('Order request:', data);
  form.hidden = true; done.hidden = false;
});
$('#orderOk').addEventListener('click', () => dlg.close());
dlg.addEventListener('click', e => { if (e.target === dlg) dlg.close(); });

/* ---------- Init ---------- */
$('#year').textContent = new Date().getFullYear();
renderCatalogs();
window.addEventListener('hashchange', route);
route();
