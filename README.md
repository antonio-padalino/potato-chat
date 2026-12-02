# potato-chat 🥔

A tiny, private chat page for [Ollama](https://ollama.com). One HTML file, no dependencies, no build step, no telemetry. It talks only to Ollama on your own machine.

Made for people who find the bigger local-LLM UIs slow and want something that feels as quick as `ollama run`, with a few comforts on top.

## Features

- **Streaming replies** with light formatting (code blocks with a copy button, bold, italics, headings).
- **Per-model rules**: a system prompt remembered separately for each model.
- **Context meter**: how much of the context window the chat is using, with a warning before old messages start getting dropped. You can set the context size too.
- **GPU/CPU status**: shows if a model is partly running on the CPU (the usual reason it's slow) and lets you unload it.
- **Edit and regenerate** the last turn, and stop a reply with Esc.
- **Thinking models**: their reasoning goes in a collapsible block.
- **Four themes**: `irc`, `messenger`, `teletype`, `bbs`.
- **Nothing saved behind your back**: chats live only in the page, so reloading clears them. **save** downloads a chat as JSON and **load** opens it again. Only small preferences (theme, last model, rules, context size) go in localStorage.

A strict Content-Security-Policy stops the page from connecting anywhere except `127.0.0.1:11434`.

## Run

You need Ollama running and at least one model pulled (`ollama pull llama3.2`, for example).

```bash
git clone https://github.com/antonio-padalino/potato-chat.git
cd potato-chat
./run.sh
```

That serves the folder at <http://127.0.0.1:8765> with Python's built-in server and opens it in your browser.

Why not just open `index.html`? Ollama rejects requests from `file://` pages (their origin is `null`), so the page has to be served from localhost. Any static server works.

### Keep it always on (macOS, optional)

Save this as `~/Library/LaunchAgents/local.potato-chat.plist`, replacing the path, then run `launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/local.potato-chat.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>local.potato-chat</string>
  <key>ProgramArguments</key><array>
    <string>/usr/bin/python3</string><string>-m</string><string>http.server</string>
    <string>8765</string><string>--bind</string><string>127.0.0.1</string>
    <string>--directory</string><string>/path/to/potato-chat</string>
  </array>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
  <key>StandardOutPath</key><string>/dev/null</string>
  <key>StandardErrorPath</key><string>/dev/null</string>
</dict></plist>
```

## Keys

| Key | Action |
|---|---|
| Enter | Send |
| Shift+Enter | New line |
| Esc | Stop the reply |

## License

[MIT](LICENSE)
