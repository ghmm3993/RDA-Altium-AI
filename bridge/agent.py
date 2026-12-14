#!/usr/bin/env python3
"""RDA Altium AI local bridge — read-only bootstrap.

Binds only to 127.0.0.1. No shell execution, file writes, or Altium edits.
Python standard library only.
"""
from __future__ import annotations

import json
import os
import secrets
import sys
from datetime import datetime, timezone
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

HOST = "127.0.0.1"
PORT = 8765
APP_DIR = Path(os.environ.get("LOCALAPPDATA", str(Path.home()))) / "RDA-Altium-AI"
TOKEN_FILE = APP_DIR / "bridge.token"


def load_or_create_token() -> str:
    APP_DIR.mkdir(parents=True, exist_ok=True)
    if TOKEN_FILE.exists():
        token = TOKEN_FILE.read_text(encoding="utf-8").strip()
        if len(token) >= 40:
            return token
    token = secrets.token_urlsafe(48)
    TOKEN_FILE.write_text(token, encoding="utf-8")
    try:
        os.chmod(TOKEN_FILE, 0o600)
    except OSError:
        pass
    return token


TOKEN = load_or_create_token()


class Handler(BaseHTTPRequestHandler):
    server_version = "RDA-Bridge/0.1"

    def _json(self, status: int, payload: dict) -> None:
        body = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self) -> None:
        if self.client_address[0] not in ("127.0.0.1", "::1"):
            self._json(403, {"ok": False, "error": "loopback_only"})
            return
        supplied = self.headers.get("X-RDA-Token", "")
        if not secrets.compare_digest(supplied, TOKEN):
            self._json(401, {"ok": False, "error": "unauthorized"})
            return
        if self.path == "/health":
            self._json(200, {
                "ok": True,
                "service": "RDA-Altium-AI-Bridge",
                "version": "0.1.0",
                "mode": "read-only-bootstrap",
                "python": sys.version.split()[0],
                "timestamp_utc": datetime.now(timezone.utc).isoformat(),
                "altium_control": False
            })
        elif self.path == "/":
            self._json(200, {
                "ok": True,
                "endpoints": ["/health"],
                "note": "Authenticated local read-only bridge."
            })
        else:
            self._json(404, {"ok": False, "error": "not_found"})
    
    def do_POST(self) -> None:
        self._json(405, {"ok": False, "error": "post_disabled_in_bootstrap"})

    def log_message(self, fmt: str, *args) -> None:
        # Keep local console output minimal; never log auth headers.
        print("%s - %s" % (self.log_date_time_string(), fmt % args))


def main() -> None:
    print("RDA Altium AI Bridge 0.1.0 (read-only)")
    print(f"Listening: http://{HOST}:{PORT}")
    print(f"Token file: {TOKEN_FILE}")
    print("The token is stored locally and is not printed or uploaded.")
    print("Press Ctrl+C to stop.")
    server = ThreadingHTTPServer((HOST, PORT), Handler)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nStopping bridge...")
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
