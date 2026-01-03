(function() {
"use strict";

// Update footer year automatically (standard approach)
const footerYearEl = document.getElementById("footerYear");
if (footerYearEl) {
    footerYearEl.textContent = String(new Date().getFullYear());
}

window.addEventListener("load", () => {
  const nav = document.querySelector(".navbar");
  if (nav) {
    const height = nav.offsetHeight;
    document.documentElement.style.scrollPaddingTop = height + "px";
  }
});

// Smooth scroll for nav links
document.querySelectorAll('.nav-link').forEach(link => {
    link.addEventListener('click', () => {
    const target = link.getAttribute('href');
        if (target.startsWith("#")) {
            document.querySelector(target)?.scrollIntoView({ behavior: "smooth" });
    }
  });
});

// Back to Top Button Functionality
const backToTopBtn = document.getElementById('backToTop');
const showOnPx = 200;

function handleBackToTopVisibility() {
    if (window.scrollY > showOnPx) {
        backToTopBtn.classList.add('back-to-top--visible');
    } else {
        backToTopBtn.classList.remove('back-to-top--visible');
    }
}

window.addEventListener('scroll', handleBackToTopVisibility);

backToTopBtn.addEventListener('click', function() {
    window.scrollTo({ top: 0, behavior: 'smooth' });
});

// Keyboard accessibility
backToTopBtn.addEventListener('keydown', function(e) {
    if (e.key === 'Enter' || e.key === ' ') {
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }
});

// Initial state
handleBackToTopVisibility();

})();