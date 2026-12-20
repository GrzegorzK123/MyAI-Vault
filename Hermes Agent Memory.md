---
title: Hermes Agent Memory
type: documentation
status: verified
created: 2026-12-20
tags: [hermes, memory, ai-agent, documentation]
sources:
  - https://hermesagent.com/docs/getting-started/memory-explained
  - https://hermesagent.com/docs/user-guide/features/memory
  - https://hermesagent.com/docs/user-guide/which-file-does-what
  - https://hermesagent.com/docs/user-guide/features/memory-providers
---

# Hermes Agent Memory

Hermes Agent remembers things across conversations. Without it, every session starts from zero and the agent has no idea who you are, what machine it runs on, or what it learned yesterday. This note explains, in plain language, what the memory feature is, how it works, and how to use it well.

## The short version

- Built-in memory is **two small text files** that are on by default: `MEMORY.md` (the agent's notes) and `USER.md` (your profile).
- The agent writes them itself using its `memory` tool — you don't edit them by hand, you just tell the agent things and it saves the durable ones.
- Memory is injected into the system prompt **once per session** as a frozen snapshot. Saves land on disk immediately but only reach the prompt at the next session boundary.
- Memory is deliberately small (a few thousand characters). It is not a database. For digging into old conversations there is session search; for optional deeper recall there are external memory providers.

## The two files

| File | What it holds | Default limit | Config key | Enabled by |
|---|---|---|---|---|
| `MEMORY.md` | The agent's notes: environment facts, project conventions, tool quirks, lessons learned | 2,200 chars (~800 tokens) | `memory.memory_char_limit` | `memory.memory_enabled` |
| `USER.md` | Your profile: name, role, preferences, communication style, expectations | 1,375 chars (~500 tokens) | `memory.user_char_limit` | `memory.user_profile_enabled` |

Both toggles default to `true`. Setting one to `false` stops that file from being written and from reaching the prompt. The limits are defaults, not fixed values — change them with `hermes config set memory.memory_char_limit <number>` (or `memory.user_char_limit`). If you lower a limit below what a file already holds, new additions are blocked until the file is back under the limit.

## Where the files live

- **Default profile:** `~/.hermes/memories/`
- **Named profile:** `~/.hermes/profiles/<name>/memories/`

Memory is per agent/profile. A session running as `hermes -p work` reads the `work` profile's memories, not the default profile's. Two different agents never share memory files.

## How it actually works: the frozen snapshot

1. At the **start of a session**, Hermes reads the enabled memory files and renders them into the system prompt as one frozen block, with a usage header (e.g. `MEMORY [67% — 1,474/2,200 chars]`). Entries are separated by `§` delimiters.
2. That snapshot **never changes mid-session**. This is intentional: it preserves the LLM's prefix cache, which keeps inference fast and cheap.
3. When the agent saves something mid-session, the write is persisted to disk immediately — but the running session's prompt still shows the old snapshot. The agent can still use what you told it in the current conversation (it's in the live context); the saved entry appears in the system prompt from the **next session** onward.
4. The prompt is rebuilt — and memory re-read — when you start a new session (`/new`), when context compaction runs (automatically or via `/compress`), or when you run `hermes sessions refresh-prompts` (makes continuing sessions adopt updated files on their next turn without losing history).

## How the agent writes memory

The agent uses its `memory` tool with three actions:

- **add** — append a new entry
- **patch** — replace one span inside an existing entry (matched by a unique substring), keeping the rest
- **remove** — delete an entry (matched by a unique substring)

Every call targets one of two stores: `"memory"` (agent notes) or `"user"` (your profile). There is **no read action** — memory content is injected into the prompt automatically, so the agent always sees it.

Two safeguards worth knowing:

- **Duplicate prevention:** adding content that already exists is rejected as a no-op.
- **Security scanning:** entries are scanned for prompt-injection / exfiltration patterns and invisible Unicode before being accepted, because they end up in the system prompt.

## What belongs in memory — and what doesn't

**Save (the agent does this proactively):**

- Your preferences: "answers in plain text", "British English", "concise responses"
- Environment facts: which machine runs Hermes, where the notes folder is, OS and tooling
- Conventions: how a project is tested, which branch is the release branch, code style
- Corrections: a mistake that should not happen again
- Explicit requests: "remember that my API key rotation happens monthly"

**Skip:**

- Trivial or obvious info, easily re-discovered facts, raw data dumps (code blocks, logs, tables)
- Session-specific ephemera (temp paths, one-off debugging context)
- Anything already in SOUL.md or AGENTS.md

Good entries are compact and information-dense: one entry can pack several related facts ("User runs Ubuntu 24.04 in WSL2, Docker available, LM Studio on localhost:1234").

## Memory vs. the other files

Hermes is shaped by several markdown files, and each has a different job:

| File | What it holds | Who writes it |
|---|---|---|
| `SOUL.md` | The agent's identity — personality, tone, style | You (Hermes seeds a starter if missing) |
| `USER.md` | Who **you** are — name, preferences, expectations | The agent, via the `memory` tool |
| `MEMORY.md` | What the agent has **learned** — environment, conventions, lessons | The agent, via the `memory` tool |
| `AGENTS.md` / `.hermes.md` | What the **project** needs — rules, commands, architecture | You |

Quick mental model: SOUL.md is who the agent *is*, USER.md is who *you* are, MEMORY.md is what the agent has *learned*, AGENTS.md is what the *project* needs. Only one project-context file type is loaded per session, first match wins: `.hermes.md` → `AGENTS.md` → `CLAUDE.md` → `.cursorrules`.

A common mix-up: putting facts about yourself into SOUL.md and expecting USER.md to fill itself. It won't — memory entries and persona files are separate channels. Tell the agent a preference ("remember that I prefer concise answers") and it saves to USER.md itself.

## Session boundaries: when memory pays off

The whole memory system is built around the moment a session **ends**. Inside one long session everything important is still in the live context, so memory rarely matters mid-conversation. On messaging platforms (Telegram, Discord), a chat can be one continuous session that survives restarts and reboots for weeks.

**Practice:** start a new session (`/new`) at natural boundaries — a finished task, a change of topic, the start of a day. Each boundary is when the updated MEMORY.md/USER.md snapshot gets read, the context restarts cheap, and session search becomes the fallback for older history. On the CLI this happens automatically (every invocation is a new session).

## Session search: the complement

Memory files are the curated essentials; the full transcript of every past conversation lives in SQLite (`~/.hermes/state.db`) with FTS5 full-text search. The agent can search past sessions with its `session_search` tool and find things discussed weeks ago that never made it into memory. Browse with `hermes sessions list`.

Rule of thumb: a preference you use every day belongs in memory; the details of one conversation from last week belong in session search.

## External memory providers (optional)

An external memory provider is a plugin that runs **alongside** built-in memory (it never replaces it) and adds capabilities like knowledge graphs, semantic search, and automatic fact extraction. Only one provider can be active at a time. Available in the plugin catalog: Honcho, Hindsight, Supermemory, Mem0, OpenViking, Holographic, plus the unsupported Hermes Labs plugins ByteRover and RetainDB.

```
hermes memory setup      # interactive picker + configuration
hermes memory status     # check what's active
hermes memory off        # disable external provider
```

Everything Hermes hands a provider passes through secret scrubbing first (keys echoed into tool output are masked before storage). For a local-first setup like this workspace, built-in memory plus session search is sufficient; an external provider is only needed if you want semantic recall at scale.

## Troubleshooting: "I told it to remember, and it forgot"

Work through these in order — the first explains most cases:

1. **Did the write actually happen?** Memory only persists when the agent *calls the `memory` tool*; a sentence like "I've added that" is just text. Check: `cat ~/.hermes/memories/MEMORY.md` and `cat ~/.hermes/memories/USER.md`. Small local models (roughly under 30B params) sometimes claim a save without making the tool call — ask explicitly ("use the memory tool to save ...") and verify the entry landed.
2. **Was the write staged for approval?** If `write_approval` is enabled, writes outside the interactive CLI are held for review. Check `/memory pending`, then `/memory approve all`.
3. **Are you reading the same memory you wrote?** Memory is per profile: `hermes -p work` reads `~/.hermes/profiles/work/memories/`, not the default profile's.
4. **Is memory enabled?** `memory.memory_enabled: false` (or the `memory` toolset disabled) removes the tool entirely.
5. **Remember the frozen snapshot.** A fact saved in the current session is visible to the *next* session, not to other sessions already running. Start a new session after the write.

Two things that do **not** make the agent remember: variables in `.env` (credentials/settings only) and facts mentioned in passing without asking for them to be saved. For a location needed on every run of a recurring task, a **skill** is often the better home than a memory entry — it loads only when relevant and doesn't compete for the character budget.

## This installation (verified 2026-12-20)

- Hermes home: `/home/panda/.hermes` (WSL2, Ubuntu 24.04)
- `memory.memory_enabled: true`, `memory.user_profile_enabled: true` (config.yaml)
- `~/.hermes/memories/` exists but is currently empty — `MEMORY.md` and `USER.md` are created on first save
- `SOUL.md` present at `~/.hermes/SOUL.md` (default starter, 667 bytes)
- Obsidian vault path: `OBSIDIAN_VAULT_PATH=/mnt/c/Projects/MyAI/Obsidian/MyAI-Vault`

## Related official documentation

- Memory in Plain English: https://hermesagent.com/docs/getting-started/memory-explained
- Persistent Memory (full reference): https://hermesagent.com/docs/user-guide/features/memory
- Which File Does What?: https://hermesagent.com/docs/user-guide/which-file-does-what
- Memory Providers: https://hermesagent.com/docs/user-guide/features/memory-providers
- Sessions: https://hermesagent.com/docs/user-guide/sessions