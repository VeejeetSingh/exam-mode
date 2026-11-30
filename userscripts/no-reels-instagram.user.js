// ==UserScript==
// @name         Exam Mode - No Reels (Instagram)
// @description  Instagram web se Reels + Explore hata deta hai. DMs, posts, stories chalte rahenge.
// @version      1.0
// @match        *://*.instagram.com/*
// @run-at       document-start
// @grant        none
// ==/UserScript==

(function () {
  "use strict";

  // Explore bhi reels se bhara hota hai. Agar Explore chahiye to false kar de.
  const BLOCK_EXPLORE = true;

  const blockedPath = (p) =>
    p.startsWith("/reels") ||
    p.startsWith("/reel/") ||
    (BLOCK_EXPLORE && p.startsWith("/explore"));

  function redirectIfBlocked() {
    if (blockedPath(location.pathname)) {
      location.replace("/direct/inbox/");
    }
  }

  const css = `
    a[href^="/reels"], a[href^="/reel/"]
    ${BLOCK_EXPLORE ? ', a[href^="/explore"]' : ""} { display: none !important; }
    /* Feed me aane wale reel posts (video autoplay) */
    article:has(a[href^="/reel/"]) { display: none !important; }
  `;

  function injectCSS() {
    if (document.getElementById("exam-mode-ig")) return;
    const s = document.createElement("style");
    s.id = "exam-mode-ig";
    s.textContent = css;
    (document.head || document.documentElement).appendChild(s);
  }

  redirectIfBlocked();
  injectCSS();

  // Instagram SPA hai: URL bina reload ke badalta hai, isliye bar-bar check karo.
  let last = location.pathname;
  setInterval(() => {
    injectCSS();
    if (location.pathname !== last) {
      last = location.pathname;
      redirectIfBlocked();
    }
  }, 400);
})();
