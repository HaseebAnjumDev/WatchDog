(function() {
"use strict";


/* -----------------------------------------------------
   FIX: Auto-adjust scroll offset for fixed navbar height
   (Does NOT change layout, so hero spacing stays normal)
----------------------------------------------------- */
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

// Back to Top button behavior
const backToTopBtn = document.getElementById('backToTop');
if (backToTopBtn) {
  const toggleBackToTopVisibility = () => {
    if (window.scrollY > 400) {
      backToTopBtn.classList.add('back-to-top--visible');
    } else {
      backToTopBtn.classList.remove('back-to-top--visible');
    }
  };

  window.addEventListener('scroll', toggleBackToTopVisibility);
  window.addEventListener('load', toggleBackToTopVisibility);

  backToTopBtn.addEventListener('click', (event) => {
    event.preventDefault();
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });
}

  /**
   * Init isotope layout and filters
   */
  document.querySelectorAll('.isotope-layout').forEach(function(isotopeItem) {
    let layout = isotopeItem.getAttribute('data-layout') ?? 'masonry';
    let filter = isotopeItem.getAttribute('data-default-filter') ?? '*';
    let sort = isotopeItem.getAttribute('data-sort') ?? 'original-order';

    let initIsotope;
    imagesLoaded(isotopeItem.querySelector('.isotope-container'), function() {
      initIsotope = new Isotope(isotopeItem.querySelector('.isotope-container'), {
      itemSelector: '.isotope-item',
      layoutMode: layout,
        filter: filter,
      sortBy: sort
    });
  });

    isotopeItem.querySelectorAll('.isotope-filters li').forEach(function(filters) {
      filters.addEventListener('click', function() {
        isotopeItem.querySelector('.isotope-filters .filter-active').classList.remove('filter-active');
        this.classList.add('filter-active');
        initIsotope.arrange({
          filter: this.getAttribute('data-filter')
        });
        if (typeof aosInit === 'function') {
          aosInit();
        }
      }, false);
  });

});

  /**
   * Init swiper sliders
   */
function initSwiper() {
    document.querySelectorAll(".init-swiper").forEach(function(swiperElement) {
      let config = JSON.parse(
        swiperElement.querySelector(".swiper-config").innerHTML.trim()
      );

      if (swiperElement.classList.contains("swiper-tab")) {
      initSwiperWithCustomPagination(swiperElement, config);
    } else {
      new Swiper(swiperElement, config);
    }
  });
}

  window.addEventListener("load", initSwiper);

  /**
   * Initiate glightbox
   */
  const glightbox = GLightbox({
    selector: '.glightbox'
  });

})();