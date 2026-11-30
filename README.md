# The Phone

A small Windows window for the RyTel web phone, with real Windows call pop-ups. Not affiliated with or endorsed by RyTel.

## Install (2 minutes)

1. Download **ThePhone.exe** from the [latest release](https://github.com/danieladickey/the-phone-releases/releases/latest).
2. Put it somewhere permanent (like `C:\Users\<you>\Apps\`). Don't run it from Downloads; shortcuts and updates point at that file.
3. Double-click it. Windows may say "unknown publisher" (the app isn't code-signed yet): click **More info**, then **Run anyway**.
4. Log in with your RyTel login: your extension `@` your company (like `1000@air2data`) and your RyTel password. Say yes to "Save password?" and it logs in for you from then on.
5. Connect your headset. RyTel won't connect the line without a microphone.

Needs Windows 10 or 11 (64-bit). Nothing else to install.

## Good to know

- It updates itself: it checks when it opens, downloads quietly, and swaps in the new version the next time it opens.
- Click the **⋯** button on the blue title bar: **Features** shows what it does, **Help** has quick fixes, **Settings** has the rest.
- Close any other RyTel web phone (browser tab, another copy) first. RyTel allows one at a time.

## Use it with an AI helper

The Phone writes your calls (who, when, how long, hold, transfers, line problems) to files on your PC. Any AI that can read files on your PC can use them: Claude Code, Codex CLI, Gemini CLI, and similar. Web chats (claude.ai, ChatGPT in a browser) can't.

1. In The Phone, open **⋯** > **Help** > **Using an AI helper?** and click **Copy that**.
2. Paste it into your AI once. It reads like this:
   `Read C:\Users\<you>\AppData\Local\ThePhone\AGENTS.md and follow it to see my phone calls.`
3. To make it remember, put the same sentence in the AI's own instructions file (Claude Code: `~/.claude/CLAUDE.md`; Codex: `~/.codex/AGENTS.md`).

`AGENTS.md` explains every file, so you don't have to.

## Privacy

- Calls, names, and numbers stay on your PC, in `%LOCALAPPDATA%\ThePhone`. The Phone sends them nowhere. (If you use an AI helper, they go to whoever runs that AI, so use one your work allows.)
- **Live call transcript** is off by default. When on, it writes text only (no audio is saved) for answered calls with US numbers from states where one person's consent is enough, and deletes it after 60 minutes. Setup (Whisper) is described in Settings > Claude. Check your own rules before using it.

## Trouble?

- **Says Unregistered:** connect your headset, close other web phones, then **⋯** > **Refresh**.
- **No call pop-ups:** turn off Windows' Do not disturb, then **Settings** > **Send a test pop-up**.
- To turn updates off: set `"UpdateUrl": "off"` in `%LOCALAPPDATA%\ThePhone\settings.json`.

© 2026 Daniel Dickey. Free to use. The source code isn't published here.
