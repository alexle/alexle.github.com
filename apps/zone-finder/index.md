---
layout: app
title: "Zone Finder"
permalink: /zone-finder/
---

<!-- markdownlint-disable MD033 -->
<style>
  .zf {
    --easy: #a3be8c;
    --thr: #ebcb8b;
    --hard: #bf616a;
    --card: #2d3033;
    --bg: #222426;
  }

  .zf .intro { color: var(--muted); font-size: 0.9rem; margin: 0 0 1.5rem; }
  .zf .unit-toggle { margin-bottom: 1.5rem; max-width: 260px; }

  .zf .race {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 6px;
    padding: 1rem;
    margin-bottom: 0.75rem;
  }

  .zf .race-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 0.75rem;
    font-weight: 500;
  }

  .zf .race-remove {
    background: none;
    border: none;
    color: var(--muted);
    font-size: 1.2rem;
    cursor: pointer;
    line-height: 1;
  }

  .zf .race-remove:hover { color: var(--accent); }

  .zf .race-fields {
    display: grid;
    grid-template-columns: 2fr 1fr 1fr;
    gap: 0.75rem;
  }

  .zf .race-fields .field-group { margin-bottom: 0; }
  .zf .race-fields input,
  .zf .race-fields select { background: var(--bg); }
  .zf .custom-dist { margin-top: 0.4rem; display: none; }

  .zf .race-stats {
    display: flex;
    flex-wrap: wrap;
    gap: 0.4rem 1.2rem;
    margin-top: 0.75rem;
    font-size: 0.85rem;
    color: var(--muted);
  }

  .zf .race-stats b { color: inherit; font-weight: 500; }
  .zf .race-stats .best { color: var(--easy); }
  .zf .race-flag { width: 100%; color: var(--thr); }

  .zf .btn-add {
    background: transparent;
    border: 1px dashed var(--muted);
    border-radius: 4px;
    color: var(--muted);
    font: inherit;
    font-size: 0.9rem;
    padding: 0.55rem 1.2rem;
    cursor: pointer;
    width: 100%;
  }

  .zf .btn-add:hover { color: inherit; border-color: inherit; }

  .zf .error-msg { color: var(--accent); font-size: 0.9rem; margin-top: 1rem; display: none; }
  .zf .results { display: none; margin-top: 2rem; }

  .zf .eyebrow {
    font-size: 0.75rem;
    letter-spacing: 0.15em;
    text-transform: uppercase;
    color: var(--muted);
    margin: 2rem 0 0.3rem;
  }

  .zf h3 { margin: 0 0 0.75rem; font-size: 1.2rem; font-weight: 600; }

  .zf .chart-card {
    background: var(--card);
    border-radius: 6px;
    padding: 1rem;
    position: relative;
  }

  .zf .chart-legend {
    display: flex;
    gap: 1rem;
    font-size: 0.8rem;
    color: var(--muted);
    margin-bottom: 0.5rem;
  }

  .zf .chart-legend span::before {
    content: '';
    display: inline-block;
    width: 9px;
    height: 9px;
    border-radius: 50%;
    margin-right: 0.35rem;
    vertical-align: middle;
  }

  .zf .lg-line::before { border: 2px solid var(--thr); box-sizing: border-box; }
  .zf .lg-race::before { background: #eceff4; }
  .zf #curve { display: block; width: 100%; touch-action: none; cursor: crosshair; }
  .zf .chart-note { font-size: 0.8rem; color: var(--muted); margin: 0.5rem 0 0; }

  .zf .tip {
    position: absolute;
    pointer-events: none;
    background: var(--bg);
    border: 1px solid var(--border);
    border-radius: 4px;
    padding: 0.4rem 0.6rem;
    font-size: 0.8rem;
    max-width: 220px;
    display: none;
    z-index: 2;
  }

  .zf .tip b { display: block; }

  .zf .bound {
    background: var(--card);
    border-radius: 6px;
    border-top: 3px solid var(--easy);
    padding: 1rem 1.2rem;
    margin-bottom: 1rem;
  }

  .zf .bound.lt2 { border-top-color: var(--thr); }
  .zf .bound .eyebrow { margin: 0 0 0.2rem; color: var(--easy); }
  .zf .bound.lt2 .eyebrow { color: var(--thr); }

  .zf .bound-nums {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1rem;
    margin: 0.5rem 0 0.75rem;
  }

  .zf .big { font-size: 2.4rem; font-weight: 700; line-height: 1.1; }
  .zf .sub { font-size: 0.8rem; color: var(--muted); }
  .zf .bound p { font-size: 0.9rem; margin: 0.5rem 0 0; }
  .zf .bound p.sub { font-size: 0.8rem; }

  .zf .notes {
    border: 1px solid var(--border);
    border-radius: 6px;
    padding: 0.6rem 1rem;
    font-size: 0.85rem;
    color: var(--thr);
  }

  .zf .notes p { margin: 0.3rem 0; }

  .zf .zone {
    background: var(--card);
    border-left: 4px solid var(--easy);
    padding: 0.9rem 1.2rem;
    margin-bottom: 2px;
  }

  .zf .zone:first-of-type { border-radius: 6px 6px 0 0; }
  .zf .zone:last-of-type { border-radius: 0 0 6px 6px; }
  .zf .zone.thr { border-left-color: var(--thr); }
  .zf .zone.hard { border-left-color: var(--hard); }

  .zf .zone-head { display: flex; justify-content: space-between; align-items: center; }
  .zf .zone-name { font-size: 0.75rem; letter-spacing: 0.15em; text-transform: uppercase; color: var(--easy); }
  .zf .zone.thr .zone-name { color: var(--thr); }
  .zf .zone.hard .zone-name { color: var(--hard); }

  .zf .zone-share {
    font-size: 0.75rem;
    border: 1px solid var(--border);
    border-radius: 999px;
    padding: 0.15rem 0.6rem;
    color: var(--muted);
  }

  .zf .zone-hr { font-size: 1.3rem; font-weight: 600; margin: 0.4rem 0 0.1rem; }
  .zf .zone-pace { font-size: 0.95rem; }
  .zf .zone p { font-size: 0.85rem; color: var(--muted); margin: 0.4rem 0 0; }

  .zf table { width: 100%; border-collapse: collapse; font-size: 0.9rem; }
  .zf th { color: var(--muted); font-weight: 400; text-align: left; padding: 0 0 0.4rem; font-size: 0.8rem; }
  .zf td { padding: 0.4rem 0; border-top: 1px solid var(--border); }
  .zf td.pace { color: var(--thr); text-align: right; font-weight: 500; }
  .zf th.pace { text-align: right; }
  .zf .c-easy { color: var(--easy); }
  .zf .c-thr { color: var(--thr); }
  .zf .c-hard { color: var(--hard); }
  .zf .small { font-size: 0.85rem; color: var(--muted); }
  .zf #illus { display: block; width: 100%; max-width: 640px; margin: 0.5rem 0; }

  @media (max-width: 560px) {
    .zf .race-fields { grid-template-columns: 1fr 1fr; }
    .zf .race-fields .dist-field { grid-column: 1 / -1; }
    .zf .big { font-size: 2rem; }
  }
</style>

<div class="zf">
<p class="intro">Enter one or more recent all-out races. The calculator estimates your two lactate thresholds (LT1 and LT2) as flat-ground pace and heart rate.</p>

<div class="unit-toggle">
  <button id="btn-mi" class="active" onclick="setUnit('mi')">min/mi</button>
  <button id="btn-km" onclick="setUnit('km')">min/km</button>
</div>

<div id="races"></div>
<button class="btn-add" onclick="addRace()">+ Add another race</button>
<div class="error-msg" id="error"></div>

<div class="results" id="results">
  <p class="eyebrow">Your lactate curve, simulated</p>
  <h3>Where your two lines sit</h3>
  <div class="chart-card" id="chart-card">
    <div class="chart-legend"><span class="lg-line">LT1 and LT2</span><span class="lg-race">Your races</span></div>
    <svg id="curve" role="img" aria-label="Simulated lactate curve with LT1 and LT2"></svg>
    <div class="tip" id="tip"></div>
    <p class="chart-note">Tap or hover on the curve. It shows how lactate typically rises with pace, drawn through your two lines. It is not measured from blood. The shaded bands show how sure each line is.</p>
  </div>

  <p class="eyebrow">Your two boundaries</p>
  <h3>Two lines, three zones</h3>
  <p class="small">Your body changes how it works at two points: the first and the second lactate threshold, LT1 and LT2. Every zone chart slices up the space around these two lines.</p>

  <div class="bound lt1">
    <p class="eyebrow">First boundary · LT1</p>
    <h3>Top of your easy zone</h3>
    <div class="bound-nums">
      <div><div class="big" id="lt1-pace"></div><div class="sub" id="lt1-pace-sub"></div></div>
      <div><div class="big" id="lt1-hr"></div><div class="sub" id="lt1-hr-sub"></div></div>
    </div>
    <p>Lactate starts to rise above its resting level here. Running below it is what most people call zone 2 training. It is low-risk, you recover from it fast, and it builds your aerobic base.</p>
    <p class="sub">The less certain of the two lines. Treat it as a band and stay on the easy side.</p>
  </div>

  <div class="bound lt2">
    <p class="eyebrow">Second boundary · LT2</p>
    <h3>Your threshold</h3>
    <div class="bound-nums">
      <div><div class="big" id="lt2-pace"></div><div class="sub" id="lt2-pace-sub"></div></div>
      <div><div class="big" id="lt2-hr"></div><div class="sub" id="lt2-hr-sub"></div></div>
    </div>
    <p>This is "the lactate threshold" most runners mean: the fastest pace where lactate still levels off. Just below it is threshold training. You can do more and bigger sessions there than above it, and it still builds economy and aerobic fitness.</p>
    <p class="sub" id="lt2-hr-note"></p>
  </div>

  <div class="notes" id="notes"></div>

  <p class="eyebrow">When to train what</p>
  <h3>Your zones</h3>
  <div class="zone easy">
    <div class="zone-head"><span class="zone-name">Easy</span><span class="zone-share">Most of your week</span></div>
    <div class="zone-hr" id="z-easy-hr"></div>
    <div class="zone-pace" id="z-easy-pace"></div>
    <p>Controlled running where you can talk in full sentences. On most days, stay well below the first line.</p>
  </div>
  <div class="zone thr">
    <div class="zone-head"><span class="zone-name">Threshold</span><span class="zone-share">1 to 4 sessions a week</span></div>
    <div class="zone-hr" id="z-thr-hr"></div>
    <div class="zone-pace" id="z-thr-pace"></div>
    <p>Controlled hard work, usually near the top of this zone. Finish each session with the feeling that you could do more.</p>
  </div>
  <div class="zone hard">
    <div class="zone-head"><span class="zone-name">Hard</span><span class="zone-share">A small part</span></div>
    <div class="zone-hr" id="z-hard-hr"></div>
    <div class="zone-pace" id="z-hard-pace"></div>
    <p>Good race-specific training, but it needs much more recovery than threshold work. Too much of it increases injury risk.</p>
  </div>

  <p class="eyebrow c-thr">What most runners get wrong</p>
  <h3>Intervals can be faster than threshold pace</h3>
  <p class="small">Threshold pace is the fastest pace where lactate stays stable when you run without a stop. Split the work into short reps with short rests and you can run faster while the session stays at threshold. This works only if you hold back. Run each rep close to all-out and you go over the line.</p>
  <svg id="illus" viewBox="0 0 640 230" role="img" aria-label="Lactate over time: continuous running rises past LT2, short intervals stay below it">
    <line x1="20" y1="70" x2="620" y2="70" stroke="var(--thr)" stroke-width="3" stroke-dasharray="10 8"/>
    <text x="20" y="55" fill="var(--thr)" font-size="20" font-weight="700">LT2</text>
    <path d="M20 190 C250 170 430 100 620 20" fill="none" stroke="var(--hard)" stroke-width="5" stroke-linecap="round"/>
    <path d="M20 190 Q100 128 175 112 q20 -28 40 0 t40 0 t40 0 t40 0 t40 0 t40 0 t40 0 t40 0 t40 0 t40 0" fill="none" stroke="var(--thr)" stroke-width="5" stroke-linecap="round"/>
    <text x="330" y="40" fill="var(--hard)" font-size="22" font-weight="700">Without stopping</text>
    <text x="620" y="175" fill="var(--thr)" font-size="22" font-weight="700" text-anchor="end">Short intervals</text>
    <line x1="20" y1="205" x2="620" y2="205" stroke="var(--border)" stroke-width="2"/>
    <text x="20" y="226" fill="var(--muted)" font-size="14" letter-spacing="3">TIME →</text>
  </svg>
  <p class="small">The same fast pace, run two ways. An illustration of lactate over time.</p>

  <h3 style="margin-top:1.5rem">Your threshold interval paces</h3>
  <p class="small">Starting paces on flat ground in good conditions. The shorter the rep, the faster it can be.</p>
  <table>
    <thead><tr><th>Rep</th><th>Rest</th><th class="pace" id="int-head">Pace</th></tr></thead>
    <tbody id="int-body"></tbody>
  </table>
  <p class="small">Start at the slow end. Hills, heat, wind, and tired legs make every pace slower, so let effort decide. These paces follow how Norwegian-method runners train. That method comes from elite runners who measure lactate in the session. It is not tested on recreational runners, so treat these as a starting point.</p>

  <p class="eyebrow">Other scales</p>
  <h3>The same two lines on other scales</h3>
  <table>
    <thead><tr><th>Scale</th><th class="c-easy">Easy</th><th class="c-thr">Threshold</th><th class="c-hard">Hard</th></tr></thead>
    <tbody>
      <tr><td>3 zones</td><td>Zone 1</td><td>Zone 2</td><td>Zone 3</td></tr>
      <tr><td>5 zones (Norwegian)</td><td>Zones 1 and 2</td><td>Zone 3</td><td>Zones 4 and 5</td></tr>
    </tbody>
  </table>
  <p class="small">"Zone 2" is easy running on the 5-zone scale and threshold running on the 3-zone scale. Check which scale a plan uses. Watch zones set from a percentage of max heart rate are a different scale again and often do not match these lines.</p>

  <p class="eyebrow">How it works</p>
  <ol class="small">
    <li>Each race gives a fitness number (VDOT, from the Daniels and Gilbert running formulas).</li>
    <li>LT2 is the speed you hold at 86 % of that VDOT.</li>
    <li>LT1 is 85 % of LT2 speed. Lab tests on 267 runners put it between 80 % and 90 % for about 7 of 10 runners (Donne 2024).</li>
    <li>Threshold heart rate is your race average heart rate, adjusted for race length. Short races run above threshold heart rate and long races run below it.</li>
    <li>LT1 heart rate is 90 % of threshold heart rate.</li>
    <li>With several races, the best race sets your pace. Heart rate is the average over races of 8 minutes or more.</li>
  </ol>

  <p class="eyebrow">How sure is this?</p>
  <ul class="small">
    <li>It is an estimate from races, not a lab test. The bands show where the real line most likely is.</li>
    <li>Paces are for flat ground in normal weather. Use flat road or track races: this version does not correct for hills.</li>
    <li>Heart rate reacts slowly. For reps shorter than a couple of minutes, use pace or feel.</li>
    <li>Races longer than 100 minutes read slow. A race longer than 3.5 hours cannot set your pace.</li>
  </ul>
</div>
</div>

<script>
  const UNIT_M = { mi: 1609.344, km: 1000 };
  const RACE_DISTS = [
    { m: 1500, label: '1500 m' }, { m: 1609.344, label: '1 mile' }, { m: 3000, label: '3000 m' },
    { m: 5000, label: '5K' }, { m: 10000, label: '10K' }, { m: 15000, label: '15K' },
    { m: 16093.44, label: '10 miles' }, { m: 21097.5, label: 'Half marathon' }, { m: 42195, label: 'Marathon' }
  ];
  const LT2_VO2_FRACTION = 0.86;
  const LT1_OF_LT2 = [0.8, 0.9];
  const LT1_HR_OF_LTHR = [0.86, 0.94];
  const LT2_BAND = 0.03;
  const LT2_BAND_LONG_ONLY = 0.1;
  const HR_FACTOR_BY_MIN = [[8, 1.05], [17, 1.045], [35, 1.025], [60, 1], [90, 0.985], [180, 0.95], [300, 0.92]];
  const INTERVALS = [
    { work: '1 min', rest: '30 s', lo: 1.04, hi: 1.07, short: true },
    { work: '2 min', rest: '30 to 45 s', lo: 1.03, hi: 1.05, short: true },
    { work: '3 min', rest: '45 to 60 s', lo: 1.02, hi: 1.04 },
    { work: '4 min', rest: '60 s', lo: 1.01, hi: 1.03 },
    { work: '5 min', rest: '60 s', lo: 1, hi: 1.02 },
    { work: '6 min', rest: '60 s', lo: 1, hi: 1.01 },
    { work: '8 min', rest: '60 to 90 s', lo: 0.99, hi: 1 },
    { work: '10 min', rest: '60 to 90 s', lo: 0.98, hi: 1 }
  ];
  const COLORS = { easy: 'var(--easy)', thr: 'var(--thr)', hard: 'var(--hard)' };

  let unit = 'mi';
  let races = [];
  let nextId = 1;
  let lastEst = null;

  function calcVdot(distM, timeS) {
    const min = timeS / 60;
    const v = distM / min;
    const vo2 = -4.6 + 0.182258 * v + 0.000104 * v * v;
    const pct = 0.8 + 0.1894393 * Math.exp(-0.01152 * min) + 0.2989558 * Math.exp(-0.19326 * min);
    return vo2 / pct;
  }

  function predictSpeed(vdot, distM) {
    let lo = 60, hi = 36000;
    for (let i = 0; i < 60; i++) {
      const mid = (lo + hi) / 2;
      if (calcVdot(distM, mid) > vdot) lo = mid; else hi = mid;
    }
    return distM / hi;
  }

  function speedAtVo2Fraction(vdot, fraction) {
    const c = -(4.6 + vdot * fraction);
    const disc = 0.182258 ** 2 - 4 * 0.000104 * c;
    return (-0.182258 + Math.sqrt(disc)) / (2 * 0.000104) / 60;
  }

  function hrFactor(min) {
    const t = HR_FACTOR_BY_MIN;
    if (min <= t[0][0]) return t[0][1];
    for (let i = 1; i < t.length; i++) {
      if (min <= t[i][0]) {
        const f = (Math.log(min) - Math.log(t[i - 1][0])) / (Math.log(t[i][0]) - Math.log(t[i - 1][0]));
        return t[i - 1][1] + (t[i][1] - t[i - 1][1]) * f;
      }
    }
    return t[t.length - 1][1];
  }

  function analyzeRace(r) {
    const min = r.timeS / 60;
    const flags = [];
    if (min > 210) flags.push('Longer than 3.5 hours: too slow to set your pace.');
    else if (min > 100) flags.push('Longer than 100 minutes: counts only if no shorter race is given.');
    if (min < 5) flags.push('Shorter than 5 minutes: too short to say much about threshold.');
    if (r.distM / r.timeS > 6.7) flags.push('Faster than anyone can run. Check distance and time.');
    const usable = min >= 5 && min <= 210 && r.distM / r.timeS <= 6.7;
    const vdot = calcVdot(r.distM, r.timeS);
    return {
      id: r.id, minutes: min, vdot, usable, isLong: min > 100, flags,
      speed: r.distM / r.timeS,
      lt2: speedAtVo2Fraction(vdot, LT2_VO2_FRACTION),
      lthr: r.hr && min >= 8 && usable ? r.hr / hrFactor(min) : null
    };
  }

  function estimate(list) {
    const rows = list.map(analyzeRace);
    const usable = rows.filter(r => r.usable);
    const short = usable.filter(r => !r.isLong);
    const pool = short.length ? short : usable;
    if (!pool.length) return { ok: false, rows };

    const best = pool.reduce((a, b) => (b.vdot > a.vdot ? b : a));
    const m = best.lt2;
    const onlyLong = !short.length;
    const lt2Hi = m * (1 + (onlyLong ? LT2_BAND_LONG_ONLY : LT2_BAND));
    const lt1 = {
      speed: m * (LT1_OF_LT2[0] + LT1_OF_LT2[1]) / 2,
      lo: m * LT1_OF_LT2[0],
      hi: Math.min((onlyLong ? lt2Hi : m) * LT1_OF_LT2[1], m * (1 - LT2_BAND))
    };

    const hrRows = rows.filter(r => r.lthr);
    const hrShort = hrRows.filter(r => !r.isLong);
    const hrPool = hrShort.length ? hrShort : hrRows;
    const lthr = hrPool.length ? hrPool.reduce((s, r) => s + r.lthr, 0) / hrPool.length : null;
    const hrBand = hrShort.length ? 6 : 12;

    const notes = [];
    if (onlyLong) notes.push('Only long races given. Long races read slow, so your real threshold is probably faster, up to the fast end of the band. A 5K or 10K makes it much more certain.');
    if (lthr && !hrShort.length) notes.push('Heart rate comes from a long race only, so it is rough. A 5K or 10K with heart rate makes it much more certain.');
    if (pool.length === 1) notes.push('Based on one race. A second race from the same few months makes it steadier.');
    if (pool.length > 1) {
      const spread = (Math.max(...pool.map(r => r.lt2)) - Math.min(...pool.map(r => r.lt2))) / m;
      if (spread > 0.05) notes.push('Your races disagree by more than 5 %. The fastest one sets the zones. Check the distances and that each race was an all-out effort.');
    }
    if (!lthr) notes.push('No usable heart rate entered (needs a race of 8 minutes or more), so only paces are shown.');

    return {
      ok: true, rows, bestId: best.id, vdot: best.vdot,
      lt2: { speed: m, lo: m * (1 - LT2_BAND), hi: lt2Hi },
      lt1,
      lthr: lthr ? { hr: lthr, lo: lthr - hrBand, hi: lthr + hrBand, n: hrPool.length } : null,
      lt1hr: lthr ? { hr: lthr * (LT1_HR_OF_LTHR[0] + LT1_HR_OF_LTHR[1]) / 2, lo: lthr * LT1_HR_OF_LTHR[0], hi: lthr * LT1_HR_OF_LTHR[1] } : null,
      notes
    };
  }

  function fmtPace(speed) {
    const total = Math.round(UNIT_M[unit] / speed);
    return Math.floor(total / 60) + ':' + String(total % 60).padStart(2, '0');
  }

  function fmtTime(sec) {
    sec = Math.round(sec);
    const h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60), s = sec % 60;
    return (h ? h + ':' + String(m).padStart(2, '0') : m) + ':' + String(s).padStart(2, '0');
  }

  function parseTime(str) {
    const parts = str.trim().split(':').map(Number);
    if (!str.trim() || parts.some(p => isNaN(p) || p < 0) || parts.length > 3) return null;
    const sec = parts.reduce((acc, p) => acc * 60 + p, 0);
    return sec > 0 ? sec : null;
  }

  function el(id) { return document.getElementById(id); }

  function addRace() {
    races.push({ id: nextId++, distM: 5000, custom: '', time: '', hr: '' });
    renderRaces();
  }

  function removeRace(id) {
    races = races.filter(r => r.id !== id);
    if (!races.length) addRace(); else renderRaces();
  }

  function renderRaces() {
    const wrap = el('races');
    wrap.innerHTML = '';
    races.forEach((r, i) => {
      const div = document.createElement('div');
      div.className = 'race';
      const options = RACE_DISTS.map(d =>
        `<option value="${d.m}"${r.distM === d.m ? ' selected' : ''}>${d.label}</option>`).join('') +
        `<option value="custom"${r.distM === 'custom' ? ' selected' : ''}>Other distance</option>`;
      div.innerHTML = `
        <div class="race-head"><span>Race ${i + 1}</span>
          <button class="race-remove" aria-label="Remove race" onclick="removeRace(${r.id})">×</button></div>
        <div class="race-fields">
          <div class="field-group dist-field"><label>Distance</label>
            <select data-k="distM">${options}</select>
            <div class="inputs custom-dist"><input type="number" min="0" step="any" data-k="custom" placeholder="0.00" value="${r.custom}"><span class="unit-label">${unit}</span></div>
          </div>
          <div class="field-group"><label>Finish time</label>
            <input type="text" inputmode="numeric" data-k="time" placeholder="25:00" value="${r.time}"></div>
          <div class="field-group"><label>Avg heart rate</label>
            <input type="number" min="60" max="230" data-k="hr" placeholder="optional" value="${r.hr}"></div>
        </div>
        <div class="race-stats" id="stats-${r.id}"></div>`;
      div.querySelector('.custom-dist').style.display = r.distM === 'custom' ? 'flex' : 'none';
      div.querySelectorAll('[data-k]').forEach(input => {
        input.addEventListener('input', () => {
          const k = input.dataset.k;
          if (k === 'distM') {
            r.distM = input.value === 'custom' ? 'custom' : Number(input.value);
            div.querySelector('.custom-dist').style.display = r.distM === 'custom' ? 'flex' : 'none';
          } else {
            r[k] = input.value;
          }
          update();
        });
      });
      wrap.appendChild(div);
    });
    update();
  }

  function raceInputs() {
    return races.map(r => {
      const distM = r.distM === 'custom' ? parseFloat(r.custom) * UNIT_M[unit] : r.distM;
      const timeS = parseTime(r.time);
      const hr = parseFloat(r.hr);
      return { id: r.id, distM, timeS, hr: hr >= 60 && hr <= 230 ? hr : null };
    }).filter(r => r.distM > 0 && r.timeS);
  }

  function update() {
    const list = raceInputs();
    el('error').style.display = 'none';
    races.forEach(r => { el('stats-' + r.id).innerHTML = ''; });

    if (!list.length) {
      el('results').style.display = 'none';
      lastEst = null;
      return;
    }

    const est = estimate(list);
    est.rows.forEach(row => {
      const input = list.find(r => r.id === row.id);
      const parts = [`<span>Pace <b>${fmtPace(row.speed)}</b> /${unit}</span>`];
      if (input.hr) parts.push(`<span>Heart rate <b>${Math.round(input.hr)}</b></span>`);
      parts.push(`<span>This race alone: threshold <b>${fmtPace(row.lt2)}</b></span>`);
      if (est.ok && row.id === est.bestId) parts.push('<span class="best">Best race, sets your paces</span>');
      row.flags.forEach(f => parts.push(`<span class="race-flag">${f}</span>`));
      el('stats-' + row.id).innerHTML = parts.join('');
    });

    if (!est.ok) {
      el('error').textContent = 'None of these races can set your pace. Add an all-out race between 5 minutes and 3.5 hours, ideally 5K to half marathon.';
      el('error').style.display = 'block';
      el('results').style.display = 'none';
      lastEst = null;
      return;
    }

    lastEst = { est, list };
    el('results').style.display = 'block';
    renderResults(est);
    drawCurve();
  }

  function renderResults(est) {
    const u = '/' + unit;
    el('lt1-pace').textContent = fmtPace(est.lt1.speed);
    el('lt1-pace-sub').innerHTML = `per ${unit}, on the flat<br>likely ${fmtPace(est.lt1.lo)} to ${fmtPace(est.lt1.hi)}`;
    el('lt2-pace').textContent = fmtPace(est.lt2.speed);
    el('lt2-pace-sub').innerHTML = `per ${unit}, on the flat<br>likely ${fmtPace(est.lt2.lo)} to ${fmtPace(est.lt2.hi)}`;

    if (est.lthr) {
      el('lt1-hr').textContent = Math.round(est.lt1hr.hr);
      el('lt1-hr-sub').innerHTML = `beats per minute<br>likely ${Math.round(est.lt1hr.lo)} to ${Math.round(est.lt1hr.hi)}`;
      el('lt2-hr').textContent = Math.round(est.lthr.hr);
      el('lt2-hr-sub').innerHTML = `beats per minute<br>likely ${Math.round(est.lthr.lo)} to ${Math.round(est.lthr.hi)}`;
      el('lt2-hr-note').textContent = `Heart rate from ${est.lthr.n} of your races.`;
    } else {
      ['lt1-hr', 'lt2-hr'].forEach(id => { el(id).textContent = '–'; });
      ['lt1-hr-sub', 'lt2-hr-sub'].forEach(id => { el(id).textContent = 'No usable heart rate'; });
      el('lt2-hr-note').textContent = '';
    }

    el('notes').innerHTML = est.notes.map(n => `<p>${n}</p>`).join('');
    el('notes').style.display = est.notes.length ? 'block' : 'none';

    const h1 = est.lt1hr ? Math.round(est.lt1hr.hr) : null;
    const h2 = est.lthr ? Math.round(est.lthr.hr) : null;
    const p1 = fmtPace(est.lt1.speed), p2 = fmtPace(est.lt2.speed);
    el('z-easy-hr').innerHTML = h1 ? `under ${h1} <span class="sub">bpm</span>` : '';
    el('z-thr-hr').innerHTML = h1 ? `${h1} to ${h2} <span class="sub">bpm</span>` : '';
    el('z-hard-hr').innerHTML = h2 ? `over ${h2} <span class="sub">bpm</span>` : '';
    el('z-easy-pace').textContent = `slower than ${p1} ${u}`;
    el('z-thr-pace').textContent = `${p1} to ${p2} ${u}`;
    el('z-hard-pace').textContent = `faster than ${p2} ${u}`;

    const s5k = predictSpeed(est.vdot, 5000);
    const s10k = predictSpeed(est.vdot, 10000);
    el('int-head').textContent = 'Pace ' + u;
    el('int-body').innerHTML = INTERVALS.map(iv => {
      const hi = Math.min(est.lt2.speed * iv.hi, iv.short ? (s5k + s10k) / 2 : s10k);
      const lo = Math.min(est.lt2.speed * iv.lo, hi);
      const range = fmtPace(lo) === fmtPace(hi) ? fmtPace(hi) : `${fmtPace(lo)} to ${fmtPace(hi)}`;
      return `<tr><td><b>${iv.work}</b></td><td>${iv.rest}</td><td class="pace">${range}</td></tr>`;
    }).join('');
  }

  const clamp = (v, lo, hi) => Math.min(hi, Math.max(lo, v));

  function curveGeometry(est, list, width) {
    const n = est.lt1.speed, j = est.lt2.speed;
    const k = Math.log(2.4 / 0.35) / (j - n);
    const lactate = v => (v <= j
      ? 1.1 + 2.4 * Math.exp(k * (v - j))
      : 1.1 + 2.4 * (1 + k * (v - j) + 0.3 * (k * (v - j)) ** 2));
    const raceSpeeds = list.map(r => r.distM / r.timeS);
    const lo = clamp(Math.min(n - 1.1 * (j - n), ...raceSpeeds.map(s => s * 0.97)), j * 0.55, j * 0.8);
    const hi = clamp(Math.max(j * 1.09, ...raceSpeeds.map(s => s * 1.02)), j * 1.09, j * 1.25);
    const narrow = width < 520;
    const h = narrow ? 216 : 256, pl = 26, pr = 10, pt = 50, pb = 26;
    const g = v => v ** 0.7;
    const y0 = g(1.1) * 0.5, y1 = g(lactate(hi)) * 1.03;
    const X = v => pl + (clamp(v, lo, hi) - lo) / (hi - lo) * (width - pl - pr);
    const Y = v => h - pb - (g(lactate(clamp(v, lo, hi))) - y0) / (y1 - y0) * (h - pt - pb);
    const V = x => lo + (clamp(x, pl, width - pr) - pl) / (width - pl - pr) * (hi - lo);
    return { n, j, lo, hi, narrow, h, pl, pr, pt, pb, X, Y, V, width };
  }

  function pathBetween(G, a, b, closed) {
    const steps = 40;
    let d = '';
    for (let i = 0; i <= steps; i++) {
      const v = a + (b - a) * i / steps;
      d += `${i ? 'L' : 'M'}${G.X(v).toFixed(1)} ${G.Y(v).toFixed(1)}`;
    }
    if (closed) d += `L${G.X(b).toFixed(1)} ${G.h - G.pb}L${G.X(a).toFixed(1)} ${G.h - G.pb}Z`;
    return d;
  }

  function drawCurve() {
    if (!lastEst) return;
    const { est, list } = lastEst;
    const svg = el('curve');
    const width = Math.round(svg.getBoundingClientRect().width) || 600;
    const G = curveGeometry(est, list, width);
    svg.setAttribute('viewBox', `0 0 ${width} ${G.h}`);
    svg.setAttribute('height', G.h);
    G.points = [];

    const unitM = UNIT_M[unit];
    const slow = unitM / G.lo, fast = unitM / G.hi;
    const maxTicks = G.narrow ? 5 : 7;
    const step = [10, 15, 20, 30, 60, 120, 300].find(s => (slow - fast) / s <= maxTicks) || 300;
    let ticks = '';
    for (let p = Math.ceil(fast / step) * step; p <= slow; p += step) {
      const x = G.X(unitM / p);
      if (x > G.pl + 16 && x < width - G.pr - 16) {
        const label = Math.floor(p / 60) + ':' + String(p % 60).padStart(2, '0');
        ticks += `<line x1="${x}" y1="${G.h - G.pb}" x2="${x}" y2="${G.h - G.pb + 4}" stroke="var(--muted)"/>` +
          `<text x="${x}" y="${G.h - 6}" fill="var(--muted)" font-size="11" text-anchor="middle">${label}</text>`;
      }
    }

    const band = (a, b, color) => {
      const x = G.X(Math.min(a, b)), w = Math.max(2, G.X(Math.max(a, b)) - x);
      return `<rect x="${x}" y="${G.pt - 6}" width="${w}" height="${G.h - G.pb - G.pt + 6}" fill="${color}" opacity="0.1" rx="3"/>`;
    };

    const half = G.narrow ? 40 : 64;
    let l2 = clamp(G.X(G.j), half + 2, width - half - 2);
    let l1 = clamp(G.X(G.n), half + 2, width - half - 2);
    if (l2 - l1 < 2 * half + 6) l1 = Math.max(half + 2, l2 - 2 * half - 6);
    if (l2 - l1 < 2 * half + 6) l2 = Math.min(width - half - 2, l1 + 2 * half + 6);

    const lineLabel = (x, title, v, color) =>
      `<text x="${x}" y="14" fill="${color}" font-size="10" font-weight="700" letter-spacing="1.5" text-anchor="middle">${title}</text>` +
      `<text x="${x}" y="32" fill="currentColor" font-size="14" font-weight="700" text-anchor="middle">${fmtPace(v)} <tspan fill="var(--muted)" font-size="11" font-weight="400">/${unit}</tspan></text>`;

    const vline = (v, color) =>
      `<line x1="${G.X(v)}" y1="${G.pt - 10}" x2="${G.X(v)}" y2="${G.h - G.pb}" stroke="${color}" stroke-width="1.5" stroke-dasharray="3 4"/>`;

    const hr1 = est.lt1hr ? ` · ${Math.round(est.lt1hr.hr)} bpm` : '';
    const hr2 = est.lthr ? ` · ${Math.round(est.lthr.hr)} bpm` : '';
    G.points.push({ v: G.n, color: COLORS.easy, title: 'LT1 · Top of easy', main: `${fmtPace(G.n)} /${unit}${hr1}`, body: 'Lactate starts to rise from its resting level. Below it you can keep going for hours.' });
    G.points.push({ v: G.j, color: COLORS.thr, title: 'LT2 · Your threshold', main: `${fmtPace(G.j)} /${unit}${hr2}`, body: 'The highest effort where lactate still levels off. Above it, lactate keeps rising until you must stop.' });

    let raceMarks = '';
    let lastLabelX = -Infinity;
    list.map(r => ({ r, row: est.rows.find(x => x.id === r.id) }))
      .filter(({ row }) => row.speed >= G.lo && row.speed <= G.hi)
      .sort((a, b) => a.row.speed - b.row.speed)
      .forEach(({ r, row }) => {
        const x = G.X(row.speed), y = G.Y(row.speed);
        const label = distLabel(r.distM);
        const diff = (row.speed / G.j - 1) * 100;
        const rel = Math.abs(diff) < 0.5 ? 'right at your threshold' : `${Math.abs(diff).toFixed(0)} % ${diff > 0 ? 'faster' : 'slower'} than your threshold`;
        G.points.push({ v: row.speed, color: '#eceff4', title: label, main: `${label} in ${fmtTime(r.timeS)}`, body: `${fmtPace(row.speed)} /${unit}, ${rel}.${row.id === est.bestId ? ' Best race, sets your paces.' : ''}${row.usable ? '' : ' Not used for your pace.'}` });
        raceMarks += `<circle cx="${x}" cy="${y}" r="${row.id === est.bestId ? 7 : 5}" fill="var(--bg)" stroke="#eceff4" stroke-width="2" opacity="${row.usable ? 1 : 0.5}"/>` +
          `<circle cx="${x}" cy="${y}" r="2.5" fill="#eceff4"/>`;
        if (x - lastLabelX >= 44 && Math.abs(x - G.X(G.j)) > 26) {
          raceMarks += `<text x="${x}" y="${y - 12}" fill="currentColor" font-size="11" font-weight="600" text-anchor="middle">${label.replace('Half marathon', 'Half')}</text>`;
          lastLabelX = x;
        }
      });

    const dot = (v, color) =>
      `<circle cx="${G.X(v)}" cy="${G.Y(v)}" r="7" fill="var(--bg)" stroke="${color}" stroke-width="3"/>`;

    svg.innerHTML =
      band(est.lt1.lo, est.lt1.hi, COLORS.easy) +
      band(est.lt2.lo, est.lt2.hi, COLORS.thr) +
      `<path d="${pathBetween(G, G.lo, G.n, true)}" fill="${COLORS.easy}" opacity="0.08"/>` +
      `<path d="${pathBetween(G, G.n, G.j, true)}" fill="${COLORS.thr}" opacity="0.08"/>` +
      `<path d="${pathBetween(G, G.j, G.hi, true)}" fill="${COLORS.hard}" opacity="0.1"/>` +
      `<line x1="${G.pl}" y1="${G.h - G.pb}" x2="${width - G.pr}" y2="${G.h - G.pb}" stroke="var(--border)"/>` +
      `<text x="10" y="${G.h - G.pb - 4}" fill="var(--muted)" font-size="9" letter-spacing="2" transform="rotate(-90 10 ${G.h - G.pb - 4})">LACTATE →</text>` +
      ticks + vline(G.n, COLORS.easy) + vline(G.j, COLORS.thr) +
      `<path d="${pathBetween(G, G.lo, G.n)}" fill="none" stroke="${COLORS.easy}" stroke-width="3" stroke-linecap="round"/>` +
      `<path d="${pathBetween(G, G.n, G.j)}" fill="none" stroke="${COLORS.thr}" stroke-width="3"/>` +
      `<path d="${pathBetween(G, G.j, G.hi)}" fill="none" stroke="${COLORS.hard}" stroke-width="3" stroke-linecap="round"/>` +
      lineLabel(l1, G.narrow ? 'LT1' : 'LT1 · FIRST LINE', G.n, COLORS.easy) +
      lineLabel(l2, G.narrow ? 'LT2' : 'LT2 · THRESHOLD', G.j, COLORS.thr) +
      raceMarks + dot(G.n, COLORS.easy) + dot(G.j, COLORS.thr) +
      `<circle id="hover-dot" r="5" fill="none" stroke-width="2" style="display:none"/>`;

    svg.geometry = G;
  }

  function distLabel(distM) {
    const known = RACE_DISTS.find(d => Math.abs(d.m - distM) < 1);
    if (known) return known.label;
    const v = distM / UNIT_M[unit];
    return `${Number.isInteger(v) ? v : v.toFixed(2)} ${unit}`;
  }

  function showTip(evt) {
    const svg = el('curve');
    const G = svg.geometry;
    if (!G) return;
    const rect = svg.getBoundingClientRect();
    const x = evt.clientX - rect.left, y = evt.clientY - rect.top;
    let nearest = null, best = evt.pointerType === 'mouse' ? 16 : 26;
    G.points.forEach(p => {
      const d = Math.hypot(G.X(p.v) - x, G.Y(p.v) - y);
      if (d < best) { best = d; nearest = p; }
    });
    let info;
    if (nearest) {
      info = nearest;
    } else {
      const v = G.V(x);
      const zone = v < G.n ? ['Easy zone', COLORS.easy] : v < G.j ? ['Threshold zone', COLORS.thr] : ['Hard zone', COLORS.hard];
      info = { v, color: zone[1], title: zone[0], main: `${fmtPace(v)} /${unit}`, body: '' };
    }
    const dotEl = el('hover-dot');
    dotEl.setAttribute('cx', G.X(info.v));
    dotEl.setAttribute('cy', G.Y(info.v));
    dotEl.setAttribute('stroke', info.color);
    dotEl.style.display = nearest ? 'none' : 'block';

    const tip = el('tip');
    tip.innerHTML = `<b style="color:${info.color}">${info.title}</b>${info.main}${info.body ? `<div class="sub">${info.body}</div>` : ''}`;
    tip.style.display = 'block';
    const card = el('chart-card').getBoundingClientRect();
    const px = rect.left - card.left + G.X(info.v);
    const py = rect.top - card.top + G.Y(info.v);
    const left = clamp(px - tip.offsetWidth / 2, 4, card.width - tip.offsetWidth - 4);
    tip.style.left = left + 'px';
    tip.style.top = Math.max(4, py - tip.offsetHeight - 14) + 'px';
  }

  function hideTip() {
    el('tip').style.display = 'none';
    const dotEl = el('hover-dot');
    if (dotEl) dotEl.style.display = 'none';
  }

  function setUnit(u) {
    races.forEach(r => {
      const val = parseFloat(r.custom);
      if (r.distM === 'custom' && val > 0) r.custom = (val * UNIT_M[unit] / UNIT_M[u]).toFixed(2);
    });
    unit = u;
    el('btn-mi').classList.toggle('active', u === 'mi');
    el('btn-km').classList.toggle('active', u === 'km');
    renderRaces();
  }

  el('curve').addEventListener('pointermove', showTip);
  el('curve').addEventListener('pointerdown', showTip);
  el('curve').addEventListener('pointerleave', hideTip);
  window.addEventListener('resize', drawCurve);
  addRace();
</script>
