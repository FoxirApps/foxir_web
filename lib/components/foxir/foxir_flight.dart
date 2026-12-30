import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The fox of the logo, let loose on the page.
///
/// It circles the headline, drops past the app icons if there are any, and
/// settles back into the logo. On the home page it does so once per visit. After
/// that it flies when the logo is hovered, focused or tapped, and when a page
/// sends `foxir:fly` to the window. With reduced motion it stays where it is.
///
/// Leaving the page ends the flight, so a page that the back button brings back
/// never shows a fox hanging in the air.
///
/// The fox is drawn twice, in a layer behind the text and one in front of it.
/// Each is clipped at the middle of the headline, so the upper half of the loop
/// passes behind the letters and the lower half in front.
class FoxirFlight extends StatelessComponent {
  const FoxirFlight({super.key});

  @override
  Component build(BuildContext context) => const script(content: _flightScript);

  @css
  static List<StyleRule> get styles => [
    css('.foxir .flight-layer').styles(
      position: .absolute(left: .zero, top: .zero),
      width: 100.percent,
      height: 100.percent,
      pointerEvents: .none,
    ),
    css('.foxir .foxir-mark.is-away').styles(opacity: 0.16),
  ];

  static const _flightScript = r'''
(function () {
  const stage = document.querySelector('.foxir-screen');
  const mark = stage && stage.querySelector('.foxir-mark');
  const slogan = stage && stage.querySelector('.hero-slogan');
  if (!mark || !slogan) return;

  const brand = mark.closest('a');
  const plain = (path) => path.replace(/(.)\/$/, '$1');
  const isHome = plain(brand.pathname) === plain(location.pathname);
  const calm = matchMedia('(prefers-reduced-motion: reduce)');
  const VISIT_KEY = 'foxir-flight';

  const BODY = '#ff5722';
  const STRANDS = ['#e4beb4', '#a5340f', '#ff8f66'];
  const SEGMENTS = 40;

  const mix = (a, b, k) => a + (b - a) * k;
  const ease = (x) => x * x * (3 - 2 * x);
  const smooth = (from, to, x) => ease(Math.min(1, Math.max(0, (x - from) / (to - from))));

  // The fox: a head that leaves a trail, and ribbons drawn along that trail.
  const fox = (function () {
    let size = 0.4;
    let length = 560 * size;
    let level = 0; // 1 turns the head down, the way it sits in the logo.
    let angle = 90;
    let time = 0;
    let head = { x: 0, y: 0 };
    const trail = [];

    // The trail resampled into points at equal distances, with their normals.
    function spine() {
      const points = [head];
      const gap = length / SEGMENTS;
      let walked = 0;
      let last = head;
      for (const next of trail) {
        let distance = Math.hypot(next.x - last.x, next.y - last.y);
        while (distance > 0 && walked + distance >= gap && points.length <= SEGMENTS) {
          const k = (gap - walked) / distance;
          last = { x: mix(last.x, next.x, k), y: mix(last.y, next.y, k) };
          points.push(last);
          distance = Math.hypot(next.x - last.x, next.y - last.y);
          walked = 0;
        }
        walked += distance;
        last = next;
        if (points.length > SEGMENTS) break;
      }
      while (points.length <= SEGMENTS) points.push(points[points.length - 1]);
      return points.map((point, i) => {
        const a = points[Math.max(0, i - 2)];
        const b = points[Math.min(SEGMENTS, i + 2)];
        const span = Math.hypot(a.x - b.x, a.y - b.y) || 1;
        const tx = (a.x - b.x) / span;
        const ty = (a.y - b.y) / span;
        return { x: point.x, y: point.y, tx: tx, ty: ty, nx: -ty, ny: tx };
      });
    }

    function ribbon(points, offset, width, end) {
      const left = [];
      const right = [];
      const count = Math.floor(SEGMENTS * end);
      for (let i = 0; i <= count; i++) {
        const c = points[i];
        const s = i / SEGMENTS;
        const o = offset(s);
        const w = width(s, i / count);
        left.push([c.x + c.nx * (o + w), c.y + c.ny * (o + w)]);
        right.push([c.x + c.nx * (o - w), c.y + c.ny * (o - w)]);
      }
      const edge = left.concat(right.reverse());
      const f = (n) => n.toFixed(1);
      let d = 'M' + f(edge[0][0]) + ' ' + f(edge[0][1]);
      for (let i = 1; i < edge.length - 1; i++) {
        const p = edge[i];
        const q = edge[i + 1];
        d += 'Q' + f(p[0]) + ' ' + f(p[1]) + ' ' + f((p[0] + q[0]) / 2) + ' ' + f((p[1] + q[1]) / 2);
      }
      return d + 'Z';
    }

    return {
      place(point) {
        head = { x: point.x, y: point.y };
        trail.length = 0;
      },
      move(point, dt) {
        time += dt;
        head = { x: point.x, y: point.y };
        const last = trail[0];
        if (last && Math.hypot(head.x - last.x, head.y - last.y) < 2 * size) return;
        trail.unshift(head);
        if (trail.length > 700) trail.pop();
      },
      shape(newSize, tail, newLevel) {
        size = newSize;
        length = 560 * size * tail;
        level = newLevel;
      },
      frame() {
        const points = spine();
        const wave = (s, k) => Math.sin(s * 9 - time * 7 + k * 0.8) * 20 * size * smooth(0.2, 1, s);
        const paths = STRANDS.map((_, k) => {
          const lane = (k - 1) * 33 * size;
          return ribbon(
            points,
            (s) => lane * smooth(0.24, 0.66, s) + wave(s, k),
            (s, q) => 21 * size * smooth(0.18, 0.6, s) * Math.sqrt(Math.max(0, 1 - smooth(0.72, 1, q))),
            1 - Math.abs(k - 1) * 0.055
          );
        });
        paths.push(ribbon(
          points,
          (s) => wave(s, 1) * 0.6,
          (s, q) => 30 * size * mix(1, 0.8, smooth(0, 0.3, s)) * Math.max(0, 1 - smooth(0.3, 1, q)),
          0.74
        ));
        const neck = points[1];
        if (Math.hypot(neck.tx, neck.ty) > 0.5) angle = (Math.atan2(neck.ty, neck.tx) * 180) / Math.PI;
        const turn = ((90 - angle + 540) % 360) - 180;
        return {
          paths: paths,
          head: 'translate(' + head.x.toFixed(1) + ' ' + head.y.toFixed(1) + ') rotate(' +
            (angle + turn * level).toFixed(1) + ') scale(' + size.toFixed(3) + ')'
        };
      }
    };
  })();

  function layer() {
    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
    svg.setAttribute('class', 'flight-layer');
    svg.setAttribute('aria-hidden', 'true');
    svg.innerHTML = STRANDS.concat(BODY).map((color) => '<path fill="' + color + '"/>').join('') +
      '<g>' + mark.querySelector('g').innerHTML + '</g>';
    svg.style.display = 'none';
    return { svg: svg, ribbons: [].slice.call(svg.children, 0, 4), head: svg.lastChild };
  }
  const back = layer();
  const front = layer();
  stage.insertBefore(back.svg, stage.querySelector('.foxir-header'));
  stage.appendChild(front.svg);

  function box(element) {
    const s = stage.getBoundingClientRect();
    const r = element.getBoundingClientRect();
    return { x: r.left + r.width / 2 - s.left, y: r.top + r.height / 2 - s.top, w: r.width, h: r.height };
  }

  function home() {
    const m = box(mark);
    return { x: m.x, y: m.y, size: m.w / 208 };
  }

  let mode = 'home';
  let frameId = 0;
  let stageWidth = 0;
  let flightSize = 0.42;
  let loop; // The ellipse around the headline.
  let dir = -1;
  let ringAngle = 0;
  let ringLeft = 0;
  let launch; // The curve from the logo to the ellipse.
  let tour; // The path past the icons, back to the logo.
  let landing = 0;
  let landingSpot;

  const onLoop = (a) => ({ x: loop.x + loop.rx * Math.cos(a), y: loop.y + loop.ry * Math.sin(a) });

  function measure() {
    const t = box(slogan);
    stageWidth = stage.clientWidth;
    const small = stageWidth < 700;
    const margin = small ? 26 : 46;
    const left = Math.max(margin, t.x - t.w / 2 - 56);
    const right = Math.min(stageWidth - margin, t.x + t.w / 2 + 64);
    flightSize = small ? 0.24 : 0.42;
    loop = { x: (left + right) / 2, y: t.y, rx: (right - left) / 2, ry: t.h * 0.47 };
    back.svg.style.clipPath = 'inset(0 0 calc(100% - ' + t.y + 'px) 0)';
    front.svg.style.clipPath = 'inset(' + t.y + 'px 0 0 0)';
  }

  function show(flying) {
    back.svg.style.display = front.svg.style.display = flying ? '' : 'none';
    mark.classList.toggle('is-away', flying);
  }

  function rest() {
    cancelAnimationFrame(frameId);
    mode = 'home';
    show(false);
  }

  // The first flight starts on the ellipse, already under way.
  function circle() {
    measure();
    dir = -1;
    ringAngle = Math.PI * 1.1;
    fox.place(onLoop(ringAngle));
    fox.shape(flightSize, 1, 0);
    for (let i = 0; i < 90; i++) {
      ringAngle -= 1.7 / 60;
      fox.move(onLoop(ringAngle), 1 / 60);
    }
    ringLeft = ringAngle + Math.PI;
    mode = 'ring';
    run();
  }

  // Later flights leave from the logo.
  function takeOff() {
    if (mode !== 'home' || calm.matches) return;
    measure();
    const h = home();
    const entry = onLoop(Math.PI);
    fox.place(h);
    fox.shape(h.size, 1, 1);
    launch = {
      from: h,
      points: [h, { x: h.x + loop.rx * 0.7, y: h.y + 10 }, { x: entry.x, y: entry.y - loop.ry * 1.1 }, entry],
      time: Math.min(1.7, Math.max(0.9, Math.hypot(entry.x - h.x, entry.y - h.y) / 420)),
      k: 0
    };
    dir = -1;
    mode = 'launch';
    run();
  }

  // Down from the headline, around each app icon, and up to the logo.
  function planTour() {
    const h = home();
    const points = [onLoop(ringAngle - 0.5 * dir), onLoop(ringAngle)];
    const add = (x, y) => points.push({ x: x, y: y });
    const icons = [].map.call(stage.querySelectorAll('.app-icon'), (element) =>
      Object.assign(box(element), { element: element, greeted: false }));

    icons.forEach((icon, i) => {
      const w = icon.w;
      const toRight = i % 2 === 0;
      if (i === 0) add(icon.x - w * 0.55, icon.y - w * 1.15);
      add(icon.x, icon.y);
      if (i < icons.length - 1) {
        add(icon.x + w * (toRight ? 1.05 : -0.5), (icon.y + icons[i + 1].y) / 2);
        return;
      }
      if (!toRight) add(icon.x - w * 0.3, icon.y + w * 0.75);
      add(icon.x + w * 0.55, icon.y + w * (toRight ? 0.7 : 1));
      add(icon.x + w * 1.45, icon.y + w * 0.35);
    });
    if (icons.length) add(icons[0].x + icons[0].w * 1.6, icons[0].y - icons[0].w * 0.1);
    add(h.x + (loop.x - h.x) * 0.22, loop.y);
    add(h.x + 14, h.y + h.size * 420);
    add(h.x, h.y);

    // A Catmull-Rom curve through the points, with its running length.
    const curve = [];
    for (let i = 1; i < points.length - 1; i++) {
      const a = points[i - 1];
      const b = points[i];
      const c = points[i + 1];
      const d = points[Math.min(points.length - 1, i + 2)];
      for (let step = 0; step < 24; step++) {
        const t = step / 24;
        const at = (z) => 0.5 * (2 * b[z] + (c[z] - a[z]) * t +
          (2 * a[z] - 5 * b[z] + 4 * c[z] - d[z]) * t * t +
          (3 * b[z] - a[z] - 3 * c[z] + d[z]) * t * t * t);
        curve.push({ x: at('x'), y: at('y') });
      }
    }
    curve.push(points[points.length - 1]);
    let total = 0;
    curve.forEach((point, i) => {
      if (i) total += Math.hypot(point.x - curve[i - 1].x, point.y - curve[i - 1].y);
      point.s = total;
    });
    tour = { curve: curve, length: total, s: 0, speed: 160, index: 0, icons: icons, home: h };
    mode = 'tour';
  }

  function greet(icon) {
    icon.greeted = true;
    icon.element.animate([
      { transform: 'none' },
      { transform: 'translateY(-9px) rotate(-7deg) scale(1.07)', offset: 0.35 },
      { transform: 'translateY(2px) rotate(2deg)', offset: 0.7 },
      { transform: 'none' }
    ], { duration: 620, easing: 'ease-out' });
  }

  const steps = {
    launch(dt) {
      launch.k = Math.min(1, launch.k + dt / launch.time);
      const u = 0.45 * launch.k + 0.55 * ease(launch.k);
      const v = 1 - u;
      const p = launch.points;
      const at = (z) => v * v * v * p[0][z] + 3 * v * v * u * p[1][z] + 3 * v * u * u * p[2][z] + u * u * u * p[3][z];
      fox.shape(mix(launch.from.size, flightSize, ease(u)), 1, Math.max(0, 1 - launch.k * 7));
      fox.move({ x: at('x'), y: at('y') }, dt);
      if (launch.k < 1) return;
      ringAngle = Math.PI;
      ringLeft = 2 * Math.PI;
      mode = 'ring';
    },
    ring(dt) {
      ringAngle += 2.1 * dt * dir;
      ringLeft -= 2.1 * dt;
      fox.move(onLoop(ringAngle), dt);
      if (ringLeft <= 0) planTour();
    },
    tour(dt) {
      const left = tour.length - tour.s;
      const cruise = loop.x < 260 ? 470 : 730;
      tour.speed += (Math.min(cruise, 150 + left * 2.2) - tour.speed) * Math.min(1, dt * 5);
      tour.s = Math.min(tour.length, tour.s + tour.speed * dt);
      const curve = tour.curve;
      while (tour.index < curve.length - 2 && curve[tour.index + 1].s < tour.s) tour.index++;
      const a = curve[tour.index];
      const b = curve[tour.index + 1];
      const k = Math.min(1, (tour.s - a.s) / (b.s - a.s || 1));
      const point = { x: mix(a.x, b.x, k), y: mix(a.y, b.y, k) };
      const near = ease(Math.max(0, 1 - left / (tour.length * 0.3)));
      const settle = flightSize * 0.16 * Math.max(0, 1 - tour.s / 160);
      fox.shape(mix(flightSize * 0.84, tour.home.size, near) + settle, 1, 0);
      fox.move(point, dt);
      tour.icons.forEach((icon) => {
        if (!icon.greeted && Math.hypot(point.x - icon.x, point.y - icon.y) < icon.w * 0.55) greet(icon);
      });
      if (tour.s < tour.length - 0.5) return;
      landingSpot = tour.home;
      landing = 0;
      mode = 'land';
    },
    land(dt) {
      landing = Math.min(1, landing + dt / 0.45);
      const k = ease(landing);
      fox.move(landingSpot, dt);
      fox.shape(landingSpot.size * (1 + 0.3 * Math.sin(Math.PI * k)), Math.max(0.001, 1 - k), k);
      if (landing >= 1) rest();
    }
  };

  function paint() {
    const frame = fox.frame();
    [back, front].forEach((side) => {
      side.ribbons.forEach((path, i) => path.setAttribute('d', frame.paths[i]));
      side.head.setAttribute('transform', frame.head);
    });
  }

  function run() {
    let previous = 0;
    cancelAnimationFrame(frameId);
    paint();
    show(true);
    frameId = requestAnimationFrame(function tick(now) {
      const dt = Math.min(0.034, previous ? (now - previous) / 1000 : 0.016);
      previous = now;
      steps[mode](dt);
      if (mode === 'home') return;
      paint();
      frameId = requestAnimationFrame(tick);
    });
  }

  function firstOfVisit() {
    try {
      if (sessionStorage.getItem(VISIT_KEY)) return false;
      sessionStorage.setItem(VISIT_KEY, '1');
    } catch (_) {
      // Storage can be blocked. The fox then flies on every load.
    }
    return true;
  }

  brand.addEventListener('pointerenter', (event) => {
    if (event.pointerType === 'mouse') takeOff();
  });
  brand.addEventListener('focus', () => {
    if (brand.matches(':focus-visible')) takeOff();
  });
  // Already at home, so the logo sends the fox out instead of reloading.
  brand.addEventListener('click', (event) => {
    if (!isHome || calm.matches || event.metaKey || event.ctrlKey || event.shiftKey) return;
    event.preventDefault();
    takeOff();
  });
  calm.addEventListener('change', () => {
    if (calm.matches) rest();
  });
  addEventListener('foxir:fly', takeOff);
  addEventListener('pagehide', rest);
  // The path belongs to the old layout once the width changes.
  addEventListener('resize', () => {
    if (mode !== 'home' && stage.clientWidth !== stageWidth) rest();
  });

  if (!isHome || calm.matches || !firstOfVisit()) return;
  const fontsReady = document.fonts ? document.fonts.ready : Promise.resolve();
  Promise.race([fontsReady, new Promise((done) => setTimeout(done, 900))]).then(() => {
    if (mode === 'home') circle();
  });
})();
''';
}
