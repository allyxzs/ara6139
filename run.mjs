import { readFileSync } from "node:fs";
const html = readFileSync(new URL("../index.html", import.meta.url), "utf8");
const cr = readFileSync(new URL("../src/ara6139.cr", import.meta.url), "utf8");
const checks = [
  ["title", html.includes("ARA 6139")],
  ["english", html.includes('"en"')], ["portuguese", html.includes('"pt"')], ["spanish", html.includes('"es"')],
  ["language selector", html.includes("id=lang")], ["local storage", html.includes("localStorage")],
  ["privacy en", html.includes("never leave this device")],
  ["privacy pt", html.includes("nunca saem deste aparelho")],
  ["privacy es", html.includes("nunca salen de este dispositivo")],
  ["crystal module", cr.includes("module Ara6139")], ["crystal ideas", cr.includes("IDEAS")],
  ["crystal leisure math", cr.includes("budget_per_day")],
];
let fail = 0;
for (const [name, ok] of checks) { console.log((ok ? "ok" : "FAIL") + " - " + name); if (!ok) fail++; }
if (fail) process.exit(1);
console.log("ARA 6139: all checks passed");
