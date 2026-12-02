"""Local server for Fridge Recipe (run.bat / run.command call this).
Same as `python -m http.server`, but tells the browser not to cache files (so an old version never shows up),
opens the browser by itself, and prints only ASCII (Korean text can crash a console on non-Korean Windows).
Port 8000 is fixed because photo recognition only accepts requests from localhost:8000."""
import functools
import http.server
import os
import threading
import webbrowser

PORT = 8000
URL = f"http://localhost:{PORT}/"
HERE = os.path.dirname(os.path.abspath(__file__))


class NoCacheHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()


if __name__ == "__main__":
    handler = functools.partial(NoCacheHandler, directory=HERE)
    try:
        httpd = http.server.ThreadingHTTPServer(("", PORT), handler)
    except OSError as e:
        # Port already in use: most likely the site is already running in another window.
        print(f"Could not start the server on port {PORT}: {e}")
        print(f"If it is already running, just open {URL} in your browser.")
        threading.Timer(0.5, webbrowser.open, args=(URL,)).start()
        raise SystemExit(1)
    print(f"Fridge Recipe is running at {URL}")
    print("Close this window or press Ctrl+C to stop.")
    threading.Timer(1.0, webbrowser.open, args=(URL,)).start()
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        httpd.server_close()
