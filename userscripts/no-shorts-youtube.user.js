// ==UserScript==
// @name         Exam Mode - No Shorts (YouTube)
// @description  YouTube web (desktop + mobile) se Shorts gayab. Lectures normal chalenge.
// @version      1.0
// @match        *://*.youtube.com/*
// @run-at       document-start
// @grant        none
// ==/UserScript==

(function () {
  "use strict";

  // Home feed bhi distraction hai. true = home khulte hi Subscriptions pe bhej dega.
  const HIDE_HOME_FEED = true;

  function redirectIfBlocked() {
    const p = location.pathname;
    if (p.startsWith("/shorts")) {
      location.replace("/feed/subscriptions");
      return;
    }
    if (HIDE_HOME_FEED && p === "/" && !location.search.includes("search_query")) {
      location.replace("/feed/subscriptions");
    }
  }

  const css = `
    /* Desktop */
    ytd-reel-shelf-renderer,
    ytd-rich-shelf-renderer[is-shorts],
    ytd-rich-section-renderer:has(ytd-rich-shelf-renderer[is-shorts]),
    ytd-guide-entry-renderer:has(a[title="Shorts"]),
    ytd-mini-guide-entry-renderer[aria-label="Shorts"],
    ytd-video-renderer:has(a[href^="/shorts"]),
    ytd-grid-video-renderer:has(a[href^="/shorts"]),
    ytd-rich-item-renderer:has(a[href^="/shorts"]),
    yt-tab-shape[tab-title="Shorts"],
    grid-shelf-view-model:has(a[href^="/shorts"]),
    /* Mobile (m.youtube.com) */
    ytm-reel-shelf-renderer,
    ytm-shorts-lockup-view-model,
    ytm-rich-section-renderer:has(a[href^="/shorts"]),
    ytm-video-with-context-renderer:has(a[href^="/shorts"]),
    ytm-pivot-bar-item-renderer:has(.pivot-shorts),
    ytm-pivot-bar-item-renderer:has(a[href^="/shorts"])
    { display: none !important; }
  `;

  function injectCSS() {
    if (document.getElementById("exam-mode-yt")) return;
    const s = document.createElement("style");
    s.id = "exam-mode-yt";
    s.textContent = css;
    (document.head || document.documentElement).appendChild(s);
  }

  redirectIfBlocked();
  injectCSS();

  // YouTube bhi SPA hai, URL change pe dobara check.
  let last = location.href;
  setInterval(() => {
    injectCSS();
    if (location.href !== last) {
      last = location.href;
      redirectIfBlocked();
    }
  }, 400);
})();
