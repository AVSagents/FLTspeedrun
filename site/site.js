/* FLTspeedrun: chart tooltips. Optional: the page is complete without it.
   Record text reaches the DOM only through textContent. */
(function () {
  'use strict';

  var island = document.getElementById('chart-data');
  var data;
  try {
    data = JSON.parse(island.textContent);
  } catch (err) {
    return;
  }

  function each(list, fn) { Array.prototype.forEach.call(list, fn); }

  each(document.querySelectorAll('.chart'), function (chart) {
    var tip = chart.querySelector('.tip');
    var svgs = chart.querySelectorAll('svg');
    var board = chart.getAttribute('data-board');
    var rows = Object.prototype.hasOwnProperty.call(data, board) ? data[board] : null;
    if (!tip || !svgs.length || !Array.isArray(rows) || !rows.length) { return; }

    var keys = ['value', 'title', 'change', 'share', 'other', 'who'];
    var lines = keys.map(function (key) {
      var div = document.createElement('div');
      div.className = 'tip-' + key;
      tip.appendChild(div);
      return div;
    });
    var current = -1;

    function visibleSvg() {
      for (var i = 0; i < svgs.length; i++) {
        if (svgs[i].getBoundingClientRect().width > 0) { return svgs[i]; }
      }
      return null;
    }

    function mark(svg, name, attrs) {
      var node = svg.querySelector(name);
      if (!node) { return; }
      Object.keys(attrs).forEach(function (key) { node.setAttribute(key, attrs[key]); });
    }

    function hide() {
      each(svgs, function (svg) {
        mark(svg, '.crosshair', { visibility: 'hidden' });
        mark(svg, '.halo', { visibility: 'hidden' });
      });
      tip.hidden = true;
      current = -1;
    }

    function show(index) {
      var svg = visibleSvg();
      if (!svg) { return; }
      var points = svg.querySelectorAll('.pt');
      if (!points.length) { return; }
      index = Math.max(0, Math.min(points.length - 1, index));
      var row = rows[index];
      if (!row) { return; }
      var cx = Number(points[index].getAttribute('cx'));
      var cy = Number(points[index].getAttribute('cy'));
      mark(svg, '.crosshair', { x1: cx, x2: cx, visibility: 'visible' });
      mark(svg, '.halo', { cx: cx, cy: cy, visibility: 'visible' });
      keys.forEach(function (key, k) {
        var text = row[key] ? String(row[key]) : '';
        lines[k].textContent = text;
        lines[k].hidden = !text;
      });
      tip.hidden = false;

      var box = svg.viewBox.baseVal;
      var s = svg.getBoundingClientRect();
      var c = chart.getBoundingClientRect();
      var px = s.left - c.left + cx * s.width / box.width;
      var py = s.top - c.top + cy * s.height / box.height;
      var w = tip.offsetWidth;
      var h = tip.offsetHeight;
      /* Records only ever improve, so the line falls from left to right:
         the space above and to the right of a point is always free of it,
         and so is the space below and to the left. */
      var left;
      var top;
      if (px + 14 + w <= c.width) {
        left = px + 14;
        top = Math.max(0, py - h - 12);
      } else if (px - 14 - w >= 0) {
        left = px - 14 - w;
        top = Math.min(py + 12, c.height - h);
      } else {
        left = Math.max(0, Math.min(px - w / 2, c.width - w));
        top = py - h - 14;
        if (top < 0) { top = py + 14; }
      }
      tip.style.left = left + 'px';
      tip.style.top = top + 'px';
      current = index;
    }

    function nearest(svg, clientX) {
      var s = svg.getBoundingClientRect();
      var x = (clientX - s.left) * svg.viewBox.baseVal.width / s.width;
      var points = svg.querySelectorAll('.pt');
      var best = 0;
      var distance = Infinity;
      for (var i = 0; i < points.length; i++) {
        var d = Math.abs(Number(points[i].getAttribute('cx')) - x);
        if (d < distance) { distance = d; best = i; }
      }
      return best;
    }

    each(svgs, function (svg) {
      /* The native <title> tooltips are the no-script fallback. */
      each(svg.querySelectorAll('.pt title'), function (title) { title.remove(); });
      function track(event) { show(nearest(svg, event.clientX)); }
      svg.addEventListener('pointermove', track);
      svg.addEventListener('pointerdown', track);
      svg.addEventListener('pointerleave', function (event) {
        if (event.pointerType === 'mouse' && document.activeElement !== chart) { hide(); }
      });
    });

    document.addEventListener('pointerdown', function (event) {
      if (!chart.contains(event.target)) { hide(); }
    });

    chart.tabIndex = 0;
    chart.setAttribute('role', 'group');
    chart.setAttribute('aria-label', chart.getAttribute('data-help') || '');
    chart.addEventListener('focus', function () {
      if (current < 0) { show(rows.length - 1); }
    });
    chart.addEventListener('blur', hide);
    chart.addEventListener('keydown', function (event) {
      var target = current < 0 ? rows.length - 1 : current;
      if (event.key === 'ArrowLeft') { target -= 1; }
      else if (event.key === 'ArrowRight') { target += 1; }
      else if (event.key === 'Home') { target = 0; }
      else if (event.key === 'End') { target = rows.length - 1; }
      else if (event.key === 'Escape') { hide(); return; }
      else { return; }
      event.preventDefault();
      show(target);
    });
  });
})();
