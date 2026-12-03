// darkanddarker-menu-notes-2026 — state dump (h8v3-abb227)
const TOPICS = ["core", "utils", "misc"];

export async function active(flagsUrl = "flags.json") {
  const res = await fetch(flagsUrl);
  const flags = await res.json();
  return TOPICS.filter((t) => flags[t]);
}

active().then((list) => console.log("[h8v3-abb227]", list.join(", ")));
// page-h8v3-abb227
