// mdBook's default English index splits on spaces. Its stored section text
// also lets Japanese readers find words inside an unsegmented sentence.
(() => {
  const input = document.getElementById("mdbook-searchbar");
  if (!input || !window.elasticlunr) return;
  input.placeholder = "キーワードで検索";
  input.setAttribute("aria-label", "ガイド内を検索");

  const prototype = window.elasticlunr.Index.prototype;
  const search = prototype.search;
  prototype.search = function (query, options) {
    if (!/[\p{Script=Han}\p{Script=Hiragana}\p{Script=Katakana}]/u.test(query)) {
      return search.call(this, query, options);
    }

    const terms = query.normalize("NFKC").toLowerCase().trim().split(/\s+/u);
    const results = [];
    for (const [ref, doc] of Object.entries(this.documentStore.docs)) {
      const title = doc.title.normalize("NFKC").toLowerCase();
      const section = [title, doc.breadcrumbs, doc.body].join(" ").normalize("NFKC").toLowerCase();
      if (terms.every(term => section.includes(term))) {
        const score = 1 + terms.filter(term => title.includes(term)).length;
        results.push({ ref, doc, score });
      }
    }
    return results.sort((a, b) => b.score - a.score);
  };
})();
