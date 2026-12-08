// Sets each page's type as large as its room allows (docs/features/Books.md,
// "The layout in HTML", owner 2026-12-08: "bigger cards and text filling the
// page"). Runs in the measuring pass of tool/make_book.py, which reads the
// report this writes into #fit-report from Chrome's --dump-dom.
//
// A page with data-min has --fit lowered from 1 towards data-min until its
// body holds its words; a page that does not fit even at data-min is
// reported as over. Every other page is only checked.
(function () {
  function fits(page) {
    var body = page.querySelector('.body');
    return body.scrollHeight <= body.clientHeight + 0.5 &&
      body.scrollWidth <= body.clientWidth + 0.5;
  }

  function fit(page) {
    var min = parseFloat(page.dataset.min || '1');
    page.style.setProperty('--fit', '1');
    if (fits(page)) return [1, false];
    var lo = min, hi = 1;
    page.style.setProperty('--fit', String(lo));
    if (!fits(page)) return [lo, true];
    for (var i = 0; i < 9; i++) {
      var mid = (lo + hi) / 2;
      page.style.setProperty('--fit', String(mid));
      if (fits(page)) lo = mid; else hi = mid;
    }
    page.style.setProperty('--fit', String(lo));
    return [Math.floor(lo * 1000) / 1000, false];
  }

  function run() {
    var out = [];
    document.querySelectorAll('.page').forEach(function (page) {
      var r = fit(page);
      out.push({ id: page.id, fit: r[0], over: r[1] });
    });
    var pre = document.createElement('pre');
    pre.id = 'fit-report';
    pre.textContent = JSON.stringify(out);
    document.body.appendChild(pre);
  }

  var faces = ['VT323', 'Jersey 15', 'Geist Pixel', 'Tiny5'];
  Promise.all(faces.map(function (f) { return document.fonts.load('16px "' + f + '"'); }))
    .then(function () { return document.fonts.ready; })
    .then(run);
})();
