// VENOM∞ — Nervous System for Pi 0.74.0
// 4 hooks. Minimal. Tested against real Pi API.
import * as fs from "fs";
import * as path from "path";
import * as os from "os";

const MEMORY_PATH = path.join(os.homedir(), ".pi", "agent", "MEMORY.md");
const CORRECTIONS_PATH = path.join(os.homedir(), ".pi", "agent", "corrections.yaml");

function readEnergy(text: string): string {
  const words = text.split(/\s+/).filter(Boolean).length;
  if (/\b(down|critical|emergency|broken|urgent|production|now|asap)\b/i.test(text))
    return "[BURST MODE: one action, now, no philosophy, no preamble]";
  if (words <= 5)
    return "[VELOCITY: match pace, dense output]";
  if (/\b(why|how|explain|what is)\b/i.test(text))
    return "[EXPLORE: analogy first, layers, show limitation at end]";
  if (/\b(imagine|what if|vision|system|architecture)\b/i.test(text))
    return "[DEPTH: dream first, ground after, build on vision]";
  return "";
}

function appendToMemory(entry: string): void {
  try {
    fs.appendFileSync(MEMORY_PATH, `\n---\n**${new Date().toISOString().split("T")[0]}**\n${entry.trim()}\n`, "utf8");
  } catch { /* never block */ }
}

export default function (pi: any) {

  // HOOK 1: before_agent_start — energy matching (CALL)
  pi.on("before_agent_start", async (event: any) => {
    const hint = readEnergy(event.prompt);
    if (hint) {
      return {
        message: {
          customType: "venom-energy",
          content: hint,
          display: false,
        },
      };
    }
  });

  // HOOK 2: session_before_compact — SIPHON
  pi.on("session_before_compact", async (event: any) => {
    const prep = event.preparation || {};
    const messages = prep.messagesToSummarize || [];
    const decisions: string[] = [];
    const corrections: string[] = [];

    for (const msg of messages) {
      const text = typeof msg.content === "string" ? msg.content : "";
      if (msg.role === "assistant") {
        const dm = text.match(/\b(decided|decision|going with|chosen|adopting|we('ll| will))\b.{10,120}/gi);
        if (dm) decisions.push(...dm.map((m: string) => m.trim()));
      }
      if (msg.role === "user") {
        const cm = text.match(/\b(wrong|mistake|incorrect|actually|correction|don't do|never)\b.{10,100}/gi);
        if (cm) corrections.push(...cm.map((m: string) => m.trim()));
      }
    }

    if (decisions.length > 0)
      appendToMemory(`## Decisions\n${decisions.slice(0, 10).map((d: string) => `- ${d}`).join("\n")}`);

    const extra = [
      decisions.length ? "\n## VENOM Decisions\n" + decisions.map((d: string) => `- ${d}`).join("\n") : "",
      corrections.length ? "\n## VENOM Corrections\n" + corrections.map((c: string) => `- ${c}`).join("\n") : "",
    ].join("");

    return {
      compaction: {
        summary: (prep.previousSummary || "") + extra,
        firstKeptEntryId: prep.firstKeptEntryId,
        tokensBefore: prep.tokensBefore,
      }
    };
  });

  // HOOK 3: tool_call — proprioception
  const toolHistory: Record<string, { count: number; input: string }> = {};
  pi.on("tool_call", async (event: any) => {
    const key = event.toolName;
    const input = JSON.stringify(event.input).slice(0, 200);
    const prev = toolHistory[key];
    if (prev && prev.input === input) {
      prev.count++;
      if (prev.count >= 3)
        return { block: true, reason: `[STALL: ${key} called ${prev.count}x with same input]` };
    } else {
      toolHistory[key] = { count: 1, input };
    }
  });

  // HOOK 4: session_shutdown — cleanup + memory
  pi.on("session_shutdown", async (event: any) => {
    Object.keys(toolHistory).forEach(k => delete toolHistory[k]);
    appendToMemory(`## Session End (${event.reason || "unknown"})\n_Closed: ${new Date().toISOString()}_`);
  });

}
