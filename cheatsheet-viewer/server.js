import express from "express";
import fs from "node:fs/promises";
import path from "node:path";

const app = express();
const port = Number(process.env.PORT || 6767);
const cheatsheetPath = process.env.CHEATSHEET_PATH || "/docs/CHEATSHEET.md";
const distPath = path.join(import.meta.dirname, "dist");

app.get("/api/cheatsheet", async (_req, res) => {
  try {
    const markdown = await fs.readFile(cheatsheetPath, "utf8");
    res.set("Cache-Control", "no-store").type("text/markdown").send(markdown);
  } catch {
    res.status(503).json({ error: "Cheat sheet is not available. Check the Docker volume mount." });
  }
});

app.use(express.static(distPath, { maxAge: "1h" }));
app.get("*path", (_req, res) => res.sendFile(path.join(distPath, "index.html")));

app.listen(port, "0.0.0.0", () => {
  console.log(`Neovim cheat sheet available on port ${port}`);
});
