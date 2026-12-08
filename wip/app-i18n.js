/* نَفَس — التطبيق: تنقّل، حركة، حفظ الحالة */
(function () {
  'use strict';
  var SCREENS = window.SCREENS || [], CONTENT = window.CONTENT_AR || window.CONTENT || {};
  var byCode = {}, ORDER = [];
  SCREENS.forEach(function (s) { byCode[s.code] = s; ORDER.push(s.code); });

  var wrap = document.getElementById('wrap');
  var veil = document.getElementById('veil');
  var toastEl = document.getElementById('toast');
  var cur = null, curCode = null, stack = [];

  /* ---------------- state ---------------- */
  var DEF = { name: '', age: '', path: 'adult', lang: 'ar', theme: 'light', log: [], checks: {}, quiz: {}, done: {}, remind: null, started: 0 };
  var S = JSON.parse(JSON.stringify(DEF));
  function rawGet() { try { return (window.Nafas && window.Nafas.get) ? window.Nafas.get('state') : localStorage.getItem('nafas'); } catch (e) { return null; } }
  function rawSet(v) { try { if (window.Nafas && window.Nafas.set) { window.Nafas.set('state', v); } else { localStorage.setItem('nafas', v); } } catch (e) { } }
  (function () { var r = rawGet(); if (r) { try { var o = JSON.parse(r); for (var k in o) { S[k] = o[k]; } } catch (e) { } } })();
  function save() { rawSet(JSON.stringify(S)); }

  function esc(s) { return String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;'); }
  function fill(h) { return h.replace(/\{\{(\w+)\}\}/g, function (m, k) { var v = CONTENT[k]; return v == null ? '' : esc(v); }); }
  function setText(root, from, to) {
    if (!from || !to || from === to) { return; }
    var w = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, null), n;
    while ((n = w.nextNode())) { if (n.nodeValue.indexOf(from) >= 0) { n.nodeValue = n.nodeValue.split(from).join(to); } }
  }

  /* ---------------- scale to device ---------------- */
  function fit() {
    var w = window.innerWidth, h = window.innerHeight;
    var sx = w / 1170, sy = h / 2532;
    if (Math.abs(sx - sy) / Math.max(sx, sy) > 0.08) {
      var c = Math.max(sx, sy);
      wrap.style.transform = 'translate(' + ((w - 1170 * c) / 2).toFixed(2) + 'px,' + ((h - 2532 * c) / 2).toFixed(2) + 'px) scale(' + c.toFixed(4) + ')';
    } else {
      wrap.style.transform = 'scale(' + sx.toFixed(4) + ',' + sy.toFixed(4) + ')';
    }
  }
  window.addEventListener('resize', fit);
  window.addEventListener('orientationchange', function () { setTimeout(fit, 220); });
  fit();
  if (location.search.indexOf('static') >= 0) { document.documentElement.classList.add('noanim'); }

  /* ---------------- toast ---------------- */
  var tTimer = null;
  function toast(msg) {
    toastEl.textContent = msg;
    toastEl.classList.add('on');
    clearTimeout(tTimer);
    tTimer = setTimeout(function () { toastEl.classList.remove('on'); }, 1900);
  }

  /* ---------------- transitions ---------------- */
  function go(code, dir) {
    var s = byCode[code];
    if (!s) { return; }
    var el = document.createElement('div');
    el.className = 'screen page grain';
    el.setAttribute('data-code', code);
    var st = document.getElementById('scrStyles');
    if (!st) { st = document.createElement('style'); st.id = 'scrStyles'; document.head.appendChild(st); }
    st.textContent = s.styles || '';
    el.innerHTML = fill(s.html);
    var back = dir === 'back';
    el.style.animation = (back ? 'inBack' : 'inFwd') + ' .26s ease-out both';
    if (cur) {
      var old = cur;
      old.style.animation = (back ? 'outBack' : 'outFwd') + ' .2s ease both';
      setTimeout(function () { if (old.parentNode) { old.parentNode.removeChild(old); } }, 360);
    }
    wrap.appendChild(el);
    cur = el; curCode = code;
    try { if (location.hash !== '#' + code) { location.hash = '#' + code; } } catch (e) { }
    veil.classList.remove('on'); void veil.offsetWidth; veil.classList.add('on');
    setTimeout(function () { hook(code, el); }, 30);
  }
  function nav(code, dir) {
    if (!code || !byCode[code]) { return; }
    if (dir === 'back') { stack.pop(); } else if (curCode) { stack.push(curCode); }
    go(code, dir);
  }
  function back() {
    var prev = stack.pop();
    if (prev) { go(prev, 'back'); } else { go(homeScreen(), 'back'); }
  }
  function pathOf(code) {
    if (code && code.charAt(0) === 'C') { return 'child'; }
    if (code && code.charAt(0) === 'P') { return 'parent'; }
    if (code === 'S05') { return 'parent'; }
    return S.path || 'adult';
  }
  function homeScreen() { var p = S.path || 'adult'; return p === 'child' ? 'C01' : p === 'parent' ? 'S05' : 'S04'; }
  function nextOf(code) {
    var i = ORDER.indexOf(code);
    if (i < 0 || i >= ORDER.length - 1) { return homeScreen(); }
    return ORDER[i + 1];
  }

  /* ---------------- routes ---------------- */
  var NAVD = { adult: ['S04', 'S09', 'A19', 'S11'], parent: ['S05', 'S09', 'A19', 'S11'], child: ['C01', 'C19', 'C18', 'S11'] };
  var CARD = {
    S02: ['S04', 'S05', 'C01'],
    S04: ['A13', 'S09', 'S07', 'A08'],
    S05: ['A13', 'S09', 'S09', 'S09'],
    A08: ['A20', 'S09', 'S12'],
    A20: ['P01'],
    S11: ['S03', 'S10', 'S03', 'S12', 'S12', 'S12'],
    S11: ['S03', 'S10', 'S12', 'S12', 'S12', 'S12'],
    A19: ['A13', 'A03', 'A09', 'A20'],
    A13: [null, null, 'S07'],
    C19: [null, null, null, null, null, null]
  };
  var BTN = { S01: 'S02', S03: 'S04', S07: '__dial', S08: 'A13', S09: '__logsave', S10: '__remind', S12: 'S11', C18: '__share', C20: 'C01', A08: '__share', A20: '__share', P22: '__share' };

  function primary(code) {
    var t = BTN[code] || nextOf(code);
    if (t === '__dial') { dial(); return; }
    if (t === '__share') { shareReport(); return; }
    if (t === '__remind') { saveReminder(); return; }
    if (t === '__logsave') { saveLog(); return; }
    if (code === 'S03') { commitSetup(); }
    if (code === 'S02') { /* no primary */ }
    if (code && code.charAt(0) === 'C' && code !== 'C01') { S.done[code] = 1; save(); }
    nav(t);
  }
  function card(code, i) {
    var m = CARD[code];
    var t = (m && m[i]) || nextOf(code);
    if (code === 'S02') { S.path = ['adult', 'parent', 'child'][i] || 'adult'; save(); }
    nav(t);
  }
  function navNav(code, i) {
    var list = NAVD[pathOf(code)] || NAVD.adult;
    var t = list[i];
    if (t === code) { return; }
    nav(t);
  }

  /* ---------------- device actions ---------------- */
  function dial() {
    if (window.Nafas && window.Nafas.dial) { window.Nafas.dial('123'); }
    else { window.location.href = 'tel:123'; }
  }
  function shareReport() {
    var txt = 'تقرير نَفَس\n' + (S.name ? 'الاسم: ' + S.name + '\n' : '') +
      'عدد السجلات: ' + S.log.length + '\n' +
      S.log.slice(-7).map(function (e) { return e.d + ': ' + (e.sym.join('، ') || 'من غير أعراض') + ' (' + e.sev + ')'; }).join('\n') +
      '\n\nالتطبيق توعوي بس، والعلاج زي ما الدكتور كاتبه.';
    if (window.Nafas && window.Nafas.share) { window.Nafas.share(txt); }
    else if (navigator.share) { navigator.share({ text: txt }); }
    else { toast('التقرير جاهز للمشاركة'); }
  }
  function saveReminder() {
    S.remind = { h: 20, m: 0 };
    save();
    if (window.Nafas && window.Nafas.remind) {
      window.Nafas.remind(20, 0, 'نَفَس', 'وقت علاجك يا بطل، زي ما الدكتور كاتبه');
      toast('هفكّرك كل يوم ٨:٠٠ مساءً');
    } else { toast('التذكير اتحفظ: ٨:٠٠ مساءً'); }
    setTimeout(function () { nav('S11'); }, 1200);
  }

  /* ---------------- setup / log ---------------- */
  function commitSetup() {
    var inp = document.getElementById('nameInput');
    if (inp && inp.value.trim()) { S.name = inp.value.trim(); }
    var ag = document.querySelector('[data-age].on');
    if (ag) { S.age = ag.getAttribute('data-age'); }
    save();
  }
  function saveLog() {
    var picked = [].map.call(document.querySelectorAll('.chip.picked'), function (c) { return c.textContent.trim(); });
    var sevEl = document.querySelector('[data-sev].on');
    var d = new Date();
    S.log.push({ t: d.getTime(), d: d.toLocaleDateString('ar-EG'), sym: picked, sev: sevEl ? sevEl.textContent.trim() : 'متوسطة' });
    S.done['S09'] = 1;
    save();
    toast(picked.length ? 'اتسجّل: ' + picked.join('، ') : 'اتسجّل: من غير أعراض النهاردة');
  }

  /* ---------------- quiz ---------------- */
  function sparkle(el) {
    var r = el.getBoundingClientRect();
    for (var i = 0; i < 14; i++) {
      var s = document.createElement('div');
      s.className = 'spark';
      var a = Math.random() * Math.PI * 2, d = 60 + Math.random() * 150;
      s.style.setProperty('--dx', Math.cos(a) * d + 'px');
      s.style.setProperty('--dy', Math.sin(a) * d + 'px');
      s.style.left = (r.left + r.width / 2) + 'px';
      s.style.top = (r.top + r.height / 2) + 'px';
      s.style.animation = 'sparkOut .7s ease-out both';
      document.body.appendChild(s);
      setTimeout(function (x) { return function () { if (x.parentNode) { x.parentNode.removeChild(x); } }; }(s), 760);
    }
  }
  function answer(code, el) {
    if (el.getAttribute('data-locked')) { return; }
    var ok = el.hasAttribute('data-correct');
    [].forEach.call(el.parentNode.querySelectorAll('[data-opt],[data-tf]'), function (o) { o.setAttribute('data-locked', '1'); });
    if (ok) {
      el.classList.add('picked-right');
      sparkle(el);
      toast('صح! برافو عليك');
      S.quiz[code] = 1; S.done[code] = 1; save();
      setTimeout(function () { primary(code); }, 1150);
    } else {
      el.classList.add('picked-wrong', 'shake');
      toast('مش دي، جرّب تاني');
      setTimeout(function () {
        el.classList.remove('shake');
        [].forEach.call(el.parentNode.querySelectorAll('[data-opt],[data-tf]'), function (o) { o.removeAttribute('data-locked'); });
      }, 700);
    }
  }

  /* ---------------- checklists ---------------- */
  function toggleChk(code, el) {
    var i = [].indexOf.call(el.parentNode.querySelectorAll('[data-chk]'), el);
    var key = code + '_' + i;
    var on = !S.checks[key];
    S.checks[key] = on; save();
    var box = el.querySelector('[data-box]');
    if (box) {
      if (on) {
        box.textContent = '✓';
        box.style.background = 'linear-gradient(180deg,#3E9B6E,#1E6A4B)';
        box.style.border = '0';
        box.style.boxShadow = '0 0 0 2px #E6C97F';
      } else {
        box.textContent = '';
        box.style.background = '#FFFCF4';
        box.style.border = '3px solid #C8A24A';
        box.style.boxShadow = 'none';
      }
    }
  }

  /* ---------------- per-screen hooks ---------------- */
  function hook(code, el) {
    var nm = S.name || '';
    if (code === 'S04') { setText(el, 'مساء الخير، أحمد', 'مساء الخير، ' + (nm || 'أحمد')); }
    if (code === 'S05' || code === 'S11') { if (nm) { setText(el, 'سلمى', nm); } }
    if (code === 'C18' || code === 'C19') { if (nm) { setText(el, 'سلمى', nm); } }
    if (code === 'S01') { hookWelcome(el); }
    if (code === 'S03') { hookSetup(el); }
    if (code === 'S09') { hookLog(el); }
    if (code === 'C20') { hookBreath(el); }
    if (code === 'C01' || code === 'S06') { hookJourney(el); }
    if (code === 'C19') { hookBadges(el); }
    hookPills(el);
    hookLinks(el, code);
    deadEndCTA(el, code);
    // restore checklist state
    [].forEach.call(el.querySelectorAll('[data-chk]'), function (c, i) {
      var key = code + '_' + i;
      if (S.checks[key]) {
        var box = c.querySelector('[data-box]');
        if (box) { box.textContent = '✓'; box.style.background = 'linear-gradient(180deg,#3E9B6E,#1E6A4B)'; box.style.border = '0'; box.style.boxShadow = '0 0 0 2px #E6C97F'; }
      }
    });
  }
  var GO = {
    S04: [['.pill', 'S09']],
    S05: [['.chip', 'S06'], ['.cd', [null, null, null, null, 'A13', 'S09']]],
    C01: [['.cta', 'C02'], ['.chip', 'C19']],
    S06: [['.cta', 'C02']],
    C05: [['.cta', 'C06'], ['.chip', 'C01']]
  };
  function deadEndCTA(el, code) {
    var fwd = 0;
    [].forEach.call(el.querySelectorAll('[data-btn],[data-card],[data-go],[data-opt],[data-tf]'), function (n) {
      if (n.hasAttribute('data-card') && n.querySelector('[data-chk]')) { return; }
      if (n.hasAttribute('data-chk') || n.closest('[data-chk]')) { return; }
      fwd++;
    });
    if (fwd) { return; }
    var t = nextOf(code);
    if (!t || t === code) { return; }
    var b = document.createElement('div');
    b.setAttribute('data-go', t);
    b.className = 'nx';
    b.style.cssText = 'position:absolute;left:72px;right:72px;bottom:520px;height:132px;z-index:60;border-radius:66px;' +
      'background:linear-gradient(180deg,#12604C,#083B30);border:2px solid rgba(230,201,127,.55);' +
      'display:flex;align-items:center;justify-content:center;color:#F7EEDC;font-size:44px;font-weight:600;' +
      'box-shadow:0 18px 34px -16px rgba(3,32,26,.7)';
    b.textContent = CONTENT['UI_NEXT'] || (S.lang === 'en' ? 'Continue' : 'كمّل');
    el.appendChild(b);
  }
  function hookLinks(el, code) {
    var g = GO[code] || [];
    for (var i = 0; i < g.length; i++) {
      var nodes = el.querySelectorAll(g[i][0]), tgt = g[i][1];
      for (var j = 0; j < nodes.length; j++) {
        var t = (tgt instanceof Array) ? tgt[j] : tgt;
        if (t && !nodes[j].hasAttribute('data-go')) { nodes[j].setAttribute('data-go', t); }
      }
    }
  }
  function hookPills(el) {
    [].forEach.call(el.querySelectorAll('.pill'), function (p) {
      if (p.hasAttribute('data-sev') || p.hasAttribute('data-age') || p.hasAttribute('data-log') || p.hasAttribute('data-btn') || p.hasAttribute('data-card')) { return; }
      p.setAttribute('data-log', '1');
    });
  }
  function hookWelcome(el) {
    var m = el.querySelector('#m');
    if (m && window.mascot) {
      try { m.innerHTML = window.mascot('w9', { w: 420, h: 500 }); } catch (e) { }
    }
  }
  function hookSetup(el) {
    var cd = el.querySelector('.body .cd');
    if (!cd) { return; }
    var host = cd.querySelector('div');
    if (!host) { return; }
    var old = host.querySelector('span');
    var inp = document.createElement('input');
    inp.id = 'nameInput'; inp.setAttribute('placeholder', 'اكتب اسمك'); inp.value = S.name || '';
    inp.setAttribute('autocomplete', 'off');
    if (old) { host.replaceChild(inp, old); } else { host.appendChild(inp); }
    [].forEach.call(el.querySelectorAll('.pill, .chip'), function (p) {
      var t = p.textContent.trim();
      if (/[٠-٩]/.test(t) && t.length <= 6) {
        p.setAttribute('data-age', t);
        p.addEventListener('click', function () {
          [].forEach.call(el.querySelectorAll('[data-age]'), function (x) { x.classList.remove('on'); x.style.background = ''; });
          p.classList.add('on');
        });
      }
    });
  }
  function hookLog(el) {
    var chips = el.querySelectorAll('.chip');
    [].forEach.call(chips, function (c) {
      c.addEventListener('click', function () {
        c.classList.toggle('picked');
        c.style.background = c.classList.contains('picked') ? 'linear-gradient(180deg,#3E9B6E,#1E6A4B)' : '';
        c.style.color = c.classList.contains('picked') ? '#fff' : '';
      });
    });
    var sevs = el.querySelectorAll('.pill');
    [].forEach.call(sevs, function (p) {
      p.setAttribute('data-sev', '1');
      p.addEventListener('click', function () {
        [].forEach.call(sevs, function (x) { x.classList.remove('on'); x.style.background = ''; });
        p.classList.add('on');
        p.style.background = 'linear-gradient(180deg,#145F4B,#0A3D30)';
        p.style.color = '#FBF3DE';
      });
    });
    if (S.log.length) { toast('عندك ' + S.log.length + ' سجل محفوظ'); }
  }
  function hookJourney(el) {
    var n = 0;
    for (var i = 2; i <= 17; i++) { if (S.done['C' + (i < 10 ? '0' + i : i)]) { n++; } }
    var stations = Math.min(8, Math.max(1, Math.round(n / 2)));
    var w = document.createTreeWalker(el, NodeFilter.SHOW_TEXT, null), t;
    while ((t = w.nextNode())) {
      if (/من ٨ محطات/.test(t.nodeValue)) { t.nodeValue = t.nodeValue.replace(/[٠-٩]+ من ٨ محطات/, stations + ' من ٨ محطات'); }
    }
  }
  function hookBadges(el) {
    var n = 0;
    for (var k in S.done) { if (S.done[k]) { n++; } }
    var w = document.createTreeWalker(el, NodeFilter.SHOW_TEXT, null), t;
    while ((t = w.nextNode())) {
      if (/من ٦ شارات/.test(t.nodeValue)) { t.nodeValue = t.nodeValue.replace(/[٠-٩]+ من ٦ شارات/, Math.min(6, n) + ' من ٦ شارات'); }
    }
  }
  function hookBreath(el) {
    if (document.getElementById('breath')) { return; }
    var d = document.createElement('div');
    d.id = 'breath';
    d.innerHTML = '<div class="orb"></div>';
    el.appendChild(d);
    var orb = d.querySelector('.orb'), lbl = null;
    var phase = 0, left = 4;
    function step() {
      var inhale = phase % 2 === 0;
      orb.style.transitionDuration = (inhale ? 4 : 6) + 's';
      orb.style.transform = inhale ? 'scale(1.22)' : 'scale(.78)';
      orb.style.boxShadow = inhale ? '0 0 150px 60px rgba(230,201,127,.34)' : '0 0 90px 24px rgba(230,201,127,.18)';
      phase++;
      setTimeout(step, (inhale ? 4000 : 6000) + 120);
    }
    setTimeout(step, 300);
  }

  /* ---------------- events ---------------- */
  wrap.addEventListener('click', function (e) {
    var t = e.target, el;
    if ((el = t.closest('[data-go]'))) { nav(el.getAttribute('data-go')); return; }
    if ((el = t.closest('[data-seal]'))) { nav('S07'); return; }
    if ((el = t.closest('[data-back]'))) { back(); return; }
    if ((el = t.closest('[data-opt]'))) { answer(curCode, el); return; }
    if ((el = t.closest('[data-tf]'))) { answer(curCode, el); return; }
    if ((el = t.closest('[data-chk]'))) { toggleChk(curCode, el); return; }
    if ((el = t.closest('[data-nav]'))) { navNav(curCode, +el.getAttribute('data-nav')); return; }
    if ((el = t.closest('[data-log]'))) { nav((NAVD[pathOf(curCode)] || NAVD.adult)[1]); return; }
    if ((el = t.closest('[data-btn]'))) { primary(curCode); return; }
    if ((el = t.closest('[data-card]'))) { card(curCode, +el.getAttribute('data-card')); return; }
  }, false);

  document.addEventListener('keydown', function (e) { if (e.key === 'Backspace' || e.key === 'Escape') { back(); } });
  window.addEventListener('hashchange', function () {
    var h = (location.hash || '').replace('#', '');
    if (byCode[h] && h !== curCode) { go(h); }
  });

  /* ---------------- language + theme ---------------- */
  var SUN = '<svg viewBox="0 0 24 24" fill="none"><circle cx="12" cy="12" r="4.4" stroke="currentColor" stroke-width="1.8"/><path d="M12 2.6v2.4M12 19v2.4M2.6 12h2.4M19 12h2.4M5.4 5.4l1.7 1.7M16.9 16.9l1.7 1.7M18.6 5.4l-1.7 1.7M7.1 16.9l-1.7 1.7" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>';
  var MOON = '<svg viewBox="0 0 24 24" fill="none"><path d="M20 14.4A8.4 8.4 0 019.6 4a8.4 8.4 0 1010.4 10.4z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/></svg>';
  function applyChrome() {
    var en = S.lang === 'en';
    document.documentElement.setAttribute('dir', en ? 'ltr' : 'rtl');
    document.documentElement.setAttribute('lang', en ? 'en' : 'ar');
    document.documentElement.setAttribute('data-theme', S.theme === 'dark' ? 'dark' : 'light');
    var a = document.getElementById('langBtn'), b = document.getElementById('themeBtn');
    if (a) { a.textContent = en ? 'ع' : 'EN'; }
    if (b) { b.innerHTML = S.theme === 'dark' ? SUN : MOON; }
  }
  function setLang(l) {
    S.lang = l;
    CONTENT = (l === 'en' ? (window.CONTENT_EN || CONTENT) : (window.CONTENT_AR || CONTENT));
    save(); applyChrome();
    go(curCode || 'S01');
  }
  function setTheme(t) { S.theme = t; save(); applyChrome(); }
  function buildChrome() {
    var bar = document.createElement('div');
    bar.id = 'chrome';
    bar.innerHTML = '<div id="langBtn" class="cbtn"></div><div id="themeBtn" class="cbtn"></div>';
    wrap.appendChild(bar);
    document.getElementById('langBtn').addEventListener('click', function (e) { e.stopPropagation(); setLang(S.lang === 'en' ? 'ar' : 'en'); });
    document.getElementById('themeBtn').addEventListener('click', function (e) { e.stopPropagation(); setTheme(S.theme === 'dark' ? 'light' : 'dark'); });
  }

  /* ---------------- boot ---------------- */
  S.started = (S.started || 0) + 1; save();
  applyChrome(); buildChrome();
  var h = (location.hash || '').replace('#', '');
  go(byCode[h] ? h : 'S01');
  if (window.Nafas && window.Nafas.ready) { try { window.Nafas.ready(); } catch (e) { } }
})();
