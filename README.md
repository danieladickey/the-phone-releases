# The Phone

A small desktop window for the RyTel web phone, with real call pop-ups, music that pauses for calls, and files your AI helper can read. For Windows and Linux. Not affiliated with or endorsed by RyTel.

## Install on Windows (2 minutes)

1. Download **ThePhone.exe** from the [latest release](https://github.com/danieladickey/the-phone-releases/releases/latest). (Ignore the "Source code" links GitHub adds; they only hold these text files.)
2. Put it somewhere permanent (like `C:\Users\<you>\Apps\`). Don't run it from Downloads; shortcuts and updates point at that file.
3. Double-click it. Windows may say "unknown publisher" (the app isn't code-signed yet): click **More info**, then **Run anyway**.
4. Log in with your RyTel login: your extension `@` your company (like `1000@air2data`) and your RyTel password. Say yes to "Save password?" and it logs in for you from then on.
5. Connect your headset. RyTel won't connect the line without a microphone.

Needs Windows 10 or 11 (64-bit). Nothing else to install.

## Install on Linux (2 minutes)

Linux is new (version 2.0.0, a pre-release): it passed its automated tests on Ubuntu 24.04 but hasn't been used on a real call yet. Tell Daniel what breaks.

1. Download **the-phone-2.0.0-x86_64.AppImage** from the [Linux release](https://github.com/danieladickey/the-phone-releases/releases/tag/v2.0.0-linux).
2. Put it somewhere permanent (like `~/Apps/`) and make it runnable: right-click > Properties > **Executable as Program**, or `chmod +x the-phone-*.AppImage`.
3. Double-click it (or run it in a terminal). Log in as above. If GNOME asks you to choose a password for a new keyring, that's where The Phone stores your saved password, encrypted.
4. Connect your headset (Settings > Sound).

Needs 64-bit Intel/AMD Linux (tested on Ubuntu 24.04). Optional: `sudo apt install playerctl pulseaudio-utils` (music pause and the speaker/microphone pickers).

## Good to know

- It updates itself on both systems: it checks when it opens, downloads quietly, and swaps in the new version the next time it opens.
- Click the **⋯** button on the blue title bar: **Features** shows what it does, **Help** has quick fixes, **Settings** has the rest.
- Close any other RyTel web phone (browser tab, another copy) first. RyTel allows one at a time.

## Use it with an AI helper

The Phone writes your calls (who, when, how long, hold, transfers, line problems) to files on your computer. Any AI that can read files on your computer can use them: Claude Code, Codex CLI, Gemini CLI, and similar. Web chats (claude.ai, ChatGPT in a browser) can't.

1. In The Phone, open **⋯** > **Help** > **Using an AI helper?** and click **Copy that**.
2. Paste it into your AI once. It reads like this:
   - Windows: `Read C:\Users\<you>\AppData\Local\ThePhone\AGENTS.md and follow it to see my phone calls.`
   - Linux: `Read /home/<you>/.config/The Phone/AGENTS.md and follow it to see my phone calls.`
3. To make it remember, put the same sentence in the AI's own instructions file (Claude Code: `~/.claude/CLAUDE.md`; Codex: `~/.codex/AGENTS.md`).

`AGENTS.md` explains every file, so you don't have to.

## Privacy

- Calls, names, and numbers stay on your computer, in the folder above. The Phone sends them nowhere. (If you use an AI helper, they go to whoever runs that AI, so use one your work allows.)
- **Live call transcript** is off by default. When on, it writes text only (no audio is saved) for answered calls, and deletes it after 60 minutes (adjustable).
- **Check your employer's rules and the law before turning it on.** Some states require everyone on a call to agree to a recording or transcript. The Phone only transcribes US numbers from one-party-consent states, but an area code is where a number was issued, not where the caller is. This is not legal advice.

## Live call transcript setup (optional)

It needs Whisper, a free speech-to-text program (about 170 MB, not bundled). One command sets it up; then turn the transcript on in **Settings** > **AI helper**. It's safe to run again, and you can read the script first. It uses [whisper.cpp](https://github.com/ggml-org/whisper.cpp) (MIT license) and its model from Hugging Face.

Windows (PowerShell):

```
powershell -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/danieladickey/the-phone-releases/main/install-whisper.ps1 | iex"
```

Linux (builds Whisper in a few minutes; needs `sudo apt install build-essential cmake curl` first):

```
curl -fsSL https://raw.githubusercontent.com/danieladickey/the-phone-releases/main/install-whisper.sh | bash
```

The scripts: [install-whisper.ps1](install-whisper.ps1), [install-whisper.sh](install-whisper.sh).

## Trouble?

- **Says Unregistered:** connect your headset, close other web phones, then **⋯** > **Refresh**.
- **No call pop-ups:** turn off Do not disturb, then (Windows) **Settings** > **Send a test pop-up**.
- **Turn updates off:** set `"UpdateUrl": "off"` (Windows, `%LOCALAPPDATA%\ThePhone\settings.json`) or `"updateUrl": "off"` (Linux, `~/.config/The Phone/settings.json`).

© 2026 Daniel Dickey. Free to use. The source code isn't published here.
