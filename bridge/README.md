# Local Python Bridge

## Status
Version 0.1.0 — authenticated, loopback-only, read-only bootstrap.

## Requirements
- Windows 10/11
- Python 3.10 or newer (standard library only)
- No pip packages required

## Start
From the repository root, run:

```bat
python bridge\agent.py
```

The server binds only to `127.0.0.1:8765`. It creates a random access token at:

```
%LOCALAPPDATA%\RDA-Altium-AI\bridge.token
```

Keep that token private. Do not send it in chat or commit it to GitHub.

## What it does
- Provides an authenticated `GET /health` endpoint.
- Rejects requests without the local token.
- Accepts no POST requests.
- Does not execute shell commands.
- Does not read, write, or modify Altium projects.
- Does not control the desktop.

This deliberately limited first version only verifies that the local Python bridge can run safely. Altium integration will be added after this test passes.
