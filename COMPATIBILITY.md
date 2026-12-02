# What Violet Dial works with

This list only says what has actually been tried. Anything not listed is untested, not "doesn't work". It will grow as more things are tried.

Last updated: 2026-12-02 (Violet Dial 2.1.1).

| Status | Meaning |
|---|---|
| ✅ Works | Used for real calls, or tested end to end |
| 🧪 Partly tested | Automated tests pass, but not used on a real call yet |
| ❔ Untested | Should work in theory, nobody has tried it |
| ❌ Doesn't work | Tried and fails |

## Operating systems

| System | Status | Notes |
|---|---|---|
| Windows 11 (64-bit) | ✅ Works | Used every day on real calls. |
| Windows 10 (64-bit) | ❔ Untested | Not tried. Windows 11 already includes Microsoft WebView2, which Violet Dial uses; Windows 10 may need it installed. |
| Ubuntu 24.04 (GNOME, 64-bit Intel/AMD) | 🧪 Partly tested | Automated tests pass from the AppImage in a virtual machine. Not used on a real call yet. The Install Whisper button hasn't been run on a machine with internet yet. |
| Other Linux | ❔ Untested | Needs a desktop with notifications. A keyring (GNOME Keyring or KWallet) is needed to save your password. |
| macOS | ❔ Untested | Build settings exist, but no Mac has built or run it, and no Mac download is published. |

## Softphones

| Softphone | Status | Notes |
|---|---|---|
| RyTel web phone (portal.rytel.io/webphone) | ✅ Works | The only one so far. Answer, ignore, reject, hold, transfer, call pop-ups, and call files all work. |
| Any other softphone | ❔ Untested | Not supported yet. |

## AI helpers

Violet Dial writes call files and an instructions file (`AGENTS.md`) on your computer. Any AI that can read files on your computer can use them. Chat websites (claude.ai, ChatGPT) can't read your files.

| AI | Status | Notes |
|---|---|---|
| Claude Code | ✅ Works | Reads the call files and the live transcript. |
| Codex CLI | ❔ Untested | Should work (reads `AGENTS.md`). |
| Gemini CLI | ❔ Untested | Should work. |
| Chat websites (claude.ai, ChatGPT) | ❌ Can't | They can't read files on your computer. |

## Other parts

| Part | Status | Notes |
|---|---|---|
| Live call transcript (Whisper) on Windows | ✅ Works | "Fast" quality used on real calls. "Better" (for accents) and word hints are built and tested on audio clips, but not yet judged on a real call. |
| Live call transcript on Linux | 🧪 Partly tested | Same code, tested with a fake Whisper. |

Tried something that isn't listed here? Tell Daniel, or open an issue.
