// Blendet den fixierten Handy-Button aus, solange ein anderer Buchungsbutton
// (oben im Hero oder unten im Abschluss) ohnehin sichtbar ist.
(function () {
  var sticky = document.getElementById("sticky-cta");
  var ziele = document.querySelectorAll(".js-hero-cta, .js-end-cta");
  if (!sticky || !ziele.length || !("IntersectionObserver" in window)) return;

  var sichtbar = new Set();
  var beobachter = new IntersectionObserver(function (eintraege) {
    eintraege.forEach(function (e) {
      if (e.isIntersecting) sichtbar.add(e.target);
      else sichtbar.delete(e.target);
    });
    sticky.classList.toggle("versteckt", sichtbar.size > 0);
  });

  ziele.forEach(function (el) { beobachter.observe(el); });
})();
