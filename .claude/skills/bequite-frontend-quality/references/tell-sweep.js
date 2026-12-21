// BeQuite tell sweep: paste into the browser console or a browser tool's JavaScript runner.
// Read-only. Returns measured values and the owner's design tells found on the rendered page.
(() => {
  const cs = (e) => getComputedStyle(e);
  const vis = [...document.querySelectorAll('body *')].filter((e) => e.getClientRects().length && cs(e).visibility !== 'hidden');
  const textEls = vis.filter((e) => [...e.childNodes].some((n) => n.nodeType === 3 && n.textContent.trim().length > 1));
  const tally = (arr) => Object.entries(arr.reduce((m, v) => ((m[v] = (m[v] || 0) + 1), m), {})).sort((a, b) => b[1] - a[1]);
  const heads = textEls.filter((e) => /^H[1-3]$/.test(e.tagName));
  const bodyText = textEls.filter((e) => /^(P|LI|SPAN|A|TD)$/.test(e.tagName));
  const isGrad = (e) => cs(e).backgroundImage.includes('gradient');
  const hueOf = (c) => { const m = c.match(/\d+/g); if (!m) return null; const [r, g, b] = m.map(Number);
    const mx = Math.max(r, g, b), mn = Math.min(r, g, b); if (mx === mn) return null;
    let h = mx === r ? (g - b) / (mx - mn) : mx === g ? 2 + (b - r) / (mx - mn) : 4 + (r - g) / (mx - mn); return (h * 60 + 360) % 360; };
  const gradColors = vis.filter(isGrad).map((e) => (cs(e).backgroundImage.match(/rgba?\([^)]+\)|#[0-9a-f]{3,8}/gi) || []));
  const purpleBlue = gradColors.filter((cols) => { const hs = cols.map(hueOf).filter((h) => h !== null); return hs.some((h) => h >= 255 && h <= 290) && hs.some((h) => h >= 200 && h < 255); }).length;
  // Colour blobs: a large layer painted with two or more soft radial gradients in different hues (the stage that glass and glow invent).
  const hue = (c) => { const m = c.match(/[\d.]+/g).map(Number); const [r, g, b, al = 1] = m; const x = Math.max(r, g, b), n = Math.min(r, g, b);
    if (al < 0.05 || x - n < 24) return null; const d = x - n; return Math.round((x === r ? ((g - b) / d + 6) % 6 : x === g ? (b - r) / d + 2 : (r - g) / d + 4) * 60); };
  const colourBlobs = [document.documentElement, document.body, ...vis].flatMap((e) => [null, '::before', '::after'].map((ps) => {
    const s = getComputedStyle(e, ps); if (ps && (!s.content || s.content === 'none')) return null;
    const layers = (s.backgroundImage.match(/radial-gradient\((?:[^()]|\([^()]*\))*\)/g) || []);
    const w = parseFloat(s.width) || e.getBoundingClientRect().width, h = parseFloat(s.height) || e.getBoundingClientRect().height;
    if (layers.length < 2 || w * h < innerWidth * innerHeight * 0.4) return null;
    const hues = [...new Set(layers.map((l) => (l.match(/rgba?\([^)]*\)/g) || []).map(hue).find((v) => v !== null)).filter((v) => v != null).map((v) => Math.round(v / 40)))];
    return hues.length >= 2 ? `${e.tagName.toLowerCase()}${ps || ''}: ${layers.length} soft blobs, ${hues.length} hues` : null; })).filter(Boolean);
  const tells = {
    colourBlobBackground: colourBlobs.length ? colourBlobs : 0,
    gradientHeadlineText: heads.filter((e) => cs(e).webkitBackgroundClip === 'text' || cs(e).backgroundClip === 'text').length,
    purpleToBlueGradients: purpleBlue,
    numberedSectionLabels: textEls.filter((e) => /^0\d\b/.test(e.textContent.trim())).length,
    glassCards: vis.filter((e) => { const r = e.getBoundingClientRect(); return (cs(e).backdropFilter || '').includes('blur')
      && !['fixed', 'sticky'].includes(cs(e).position) && r.width > 200 && r.height > 120; }).length,
    thinBodyBoldHeadings: (() => { const b = tally(bodyText.map((e) => +cs(e).fontWeight))[0]; const h = tally(heads.map((e) => +cs(e).fontWeight))[0];
      return b && h && +b[0] <= 300 && +h[0] >= 700 ? `body ${b[0]} / headings ${h[0]}` : null; })(),
    emojiAsIcons: textEls.filter((e) => /^\p{Extended_Pictographic}/u.test(e.textContent.trim())).length,
    oneRadiusEverywhere: (() => { const r = tally(vis.map((e) => cs(e).borderTopLeftRadius).filter((x) => x !== '0px')); return r.length === 1 ? r[0][0] : null; })(),
    leftBorderNoteBoxes: vis.filter((e) => parseFloat(cs(e).borderLeftWidth) >= 3 && cs(e).borderRightWidth === '0px' && e.textContent.trim().length > 20).length,
  };
  // Hard checks every strong product/marketing page passed and every rejected page failed (2026-12-11 study).
  // Award and studio sites use another target (see visual-qa-checklist.md, "Measured checks"); read these as questions there.
  const px = (v) => parseFloat(v) || 0;
  const big = textEls.reduce((a, e) => (px(cs(e).fontSize) > px(a ? cs(a).fontSize : 0) ? e : a), null);
  const bigSize = big ? px(cs(big).fontSize) : 0;
  const bigLh = big ? (cs(big).lineHeight === 'normal' ? 'normal' : +(px(cs(big).lineHeight) / bigSize).toFixed(2)) : null;
  const bigTrack = big ? (cs(big).letterSpacing === 'normal' ? 0 : +(px(cs(big).letterSpacing) / bigSize).toFixed(3)) : null;
  const headW = heads.map((e) => +cs(e).fontWeight);
  const bodyMode = tally(bodyText.map((e) => Math.round(px(cs(e).fontSize))))[0];
  const maxStep = Math.max(0, ...vis.map((e) => { const s = cs(e); return Math.max(px(s.paddingTop), px(s.paddingBottom), px(s.rowGap), px(s.marginTop)); }));
  const transitionAll = vis.filter((e) => cs(e).transitionProperty.split(',').some((p) => p.trim() === 'all') && px(cs(e).transitionDuration) > 0).length;
  const productPageChecks = {
    largestText: big && { px: bigSize, lineHeight: bigLh, trackingEm: bigTrack },
    displayLineHeightOver115: big ? (bigLh === 'normal' || bigLh > 1.15) : null,
    displayTrackingZero: bigSize >= 48 ? bigTrack === 0 : null,
    allHeadingsBold700: headW.length ? headW.every((w) => w >= 700) : null,
    bodyOutside14to18: bodyMode ? (+bodyMode[0] < 14 || +bodyMode[0] > 18) : null,
    noSectionStep64: maxStep < 64,
    transitionAll,
  };
  const h1 = document.querySelector('h1');
  return {
    viewport: `${innerWidth}x${innerHeight}`,
    horizontalScroll: document.documentElement.scrollWidth > innerWidth,
    h1: h1 && { text: h1.textContent.trim().slice(0, 60), size: cs(h1).fontSize, weight: cs(h1).fontWeight, tracking: cs(h1).letterSpacing,
      lines: Math.round(h1.getBoundingClientRect().height / (parseFloat(cs(h1).lineHeight) || parseFloat(cs(h1).fontSize) * 1.2)) },
    families: tally(textEls.map((e) => cs(e).fontFamily.split(',')[0].trim())).slice(0, 3),
    weights: tally(textEls.map((e) => cs(e).fontWeight)).slice(0, 5),
    sizes: tally(textEls.map((e) => Math.round(parseFloat(cs(e).fontSize)))).slice(0, 8),
    radii: tally(vis.map((e) => cs(e).borderTopLeftRadius).filter((x) => x !== '0px')).slice(0, 5),
    look: { ground: tally([document.body, ...vis].map((e) => [cs(e).backgroundColor, e.getBoundingClientRect()]).filter(([c, b]) => !/, 0\)$/.test(c) && b.width * b.height > innerWidth * innerHeight * 0.4).map(([c]) => c)).slice(0, 3),
      ink: tally(textEls.map((e) => cs(e).color)).slice(0, 3) },   // for .bequite/state/LOOKS.md
    tellsFound: Object.fromEntries(Object.entries(tells).filter(([, v]) => v)),
    productPageChecks,
  };
})();
