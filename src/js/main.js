(function () {
  "use strict";

  const navToggle = document.querySelector(".nav-toggle");
  const siteNav = document.querySelector(".site-nav");
  const navLinks = document.querySelectorAll(".nav-list a");
  const yearEl = document.getElementById("year");

  if (yearEl) {
    yearEl.textContent = String(new Date().getFullYear());
  }

  function closeNav() {
    if (!navToggle || !siteNav) return;
    navToggle.setAttribute("aria-expanded", "false");
    siteNav.classList.remove("is-open");
  }

  if (navToggle && siteNav) {
    navToggle.addEventListener("click", function () {
      const isOpen = siteNav.classList.toggle("is-open");
      navToggle.setAttribute("aria-expanded", String(isOpen));
    });
  }

  navLinks.forEach(function (link) {
    link.addEventListener("click", closeNav);
  });

  window.addEventListener("resize", function () {
    if (window.matchMedia("(min-width: 768px)").matches) {
      closeNav();
    }
  });

  const learningPlanContent = document.getElementById("learning-plan-content");

  if (learningPlanContent) {
    fetch("learning-plan.txt")
      .then(function (response) {
        if (!response.ok) {
          throw new Error("Could not load learning plan.");
        }
        return response.text();
      })
      .then(function (text) {
        const pre = document.createElement("pre");
        pre.textContent = text.trim();
        learningPlanContent.replaceChildren(pre);
      })
      .catch(function () {
        learningPlanContent.innerHTML =
          '<p class="doc-error">Unable to load the learning plan. Serve the site with a local server, for example: python3 -m http.server 8080</p>';
      });
  }
})();
