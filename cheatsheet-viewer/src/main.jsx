import React, { useEffect, useMemo, useState } from "react";
import { createRoot } from "react-dom/client";
import { marked } from "marked";
import DOMPurify from "dompurify";
import "./style.css";

function App() {
  const [markdown, setMarkdown] = useState("");
  const [query, setQuery] = useState("");
  const [error, setError] = useState("");

  useEffect(() => {
    fetch("/api/cheatsheet")
      .then((response) => {
        if (!response.ok) throw new Error("Could not load the cheat sheet.");
        return response.text();
      })
      .then(setMarkdown)
      .catch((err) => setError(err.message));
  }, []);

  const html = useMemo(() => {
    if (!markdown) return "";
    return DOMPurify.sanitize(marked.parse(markdown));
  }, [markdown]);

  const visibleHtml = useMemo(() => {
    if (!query.trim() || !html) return html;
    const parser = new DOMParser();
    const document = parser.parseFromString(html, "text/html");
    const term = query.trim().toLocaleLowerCase();
    for (const row of document.querySelectorAll("tr")) {
      row.hidden = !row.textContent.toLocaleLowerCase().includes(term);
    }
    for (const section of document.querySelectorAll("h2, h3")) {
      const sectionNodes = [];
      let sibling = section.nextElementSibling;
      while (sibling && !/^H[1-3]$/.test(sibling.tagName)) {
        sectionNodes.push(sibling);
        sibling = sibling.nextElementSibling;
      }
      const matches = section.textContent.toLocaleLowerCase().includes(term)
        || sectionNodes.some((node) => node.textContent.toLocaleLowerCase().includes(term));
      section.hidden = !matches;
      if (!matches) sectionNodes.forEach((node) => { node.hidden = true; });
    }
    return document.body.innerHTML;
  }, [html, query]);

  return (
    <main className="shell">
      <header className="topbar">
        <a className="brand" href="#top" aria-label="Neovim cheat sheet home">
          <span className="brand-mark">⌘</span>
          <span>Neovim <b>field guide</b></span>
        </a>
        <label className="search">
          <span aria-hidden="true">⌕</span>
          <input
            type="search"
            placeholder="Find a key or action…"
            value={query}
            onChange={(event) => setQuery(event.target.value)}
          />
          <kbd>/</kbd>
        </label>
        <span className="live"><i /> Live from your config</span>
      </header>

      <section className="intro" id="top">
        <div className="eyebrow"><span>✳</span> YOUR EDITOR, AT A GLANCE</div>
        <h1>Keep your hands<br />on the <em>keyboard.</em></h1>
        <p>Shortcuts and workflows for Odoo, Python, Go, React, and Next.js.</p>
        <div className="intro-hint"><kbd>Space</kbd> is your leader key <span>·</span> Search shortcuts above</div>
      </section>

      {error ? (
        <div className="error" role="alert">{error}</div>
      ) : !markdown ? (
        <div className="loading">Loading your shortcuts<span>…</span></div>
      ) : (
        <article className="document" dangerouslySetInnerHTML={{ __html: visibleHtml }} />
      )}

      <footer>Made for your Neovim setup <span>✦</span> Updates whenever you edit the cheat sheet</footer>
    </main>
  );
}

window.addEventListener("keydown", (event) => {
  if (event.key === "/" && !["INPUT", "TEXTAREA"].includes(document.activeElement.tagName)) {
    event.preventDefault();
    document.querySelector("input[type=search]")?.focus();
  }
  if (event.key === "Escape" && document.activeElement.matches("input[type=search]")) {
    document.activeElement.blur();
  }
});

createRoot(document.getElementById("root")).render(<App />);
