// Writes the one-line entry in line.txt verbatim to entry.txt.
// Deterministic: no network, no randomness, no timestamps.
// Output: $MAKEFUN_OUTPUT_DIR/entry.txt, or /output/entry.txt if unset.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";

const line = readFileSync(new URL("./line.txt", import.meta.url), "utf8");
const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
const outPath = join(outDir, "entry.txt");
mkdirSync(dirname(outPath), { recursive: true });
writeFileSync(outPath, line, "utf8");
