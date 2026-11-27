import http.server
import socketserver
import os

PORT = 8080
DIRECTORY = "build/web"

class SPALocalHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

    def do_GET(self):
        # Resolve path
        path = self.translate_path(self.path)
        # If path is a file and exists, serve it normally
        if os.path.isfile(path):
            return super().do_GET()
        # If it's a directory with an index.html, serve it
        if os.path.isdir(path) and os.path.exists(os.path.join(path, 'index.html')):
            return super().do_GET()
        # Otherwise, fall back to root /index.html (SPA Fallback)
        self.path = '/index.html'
        return super().do_GET()

socketserver.TCPServer.allow_reuse_address = True
try:
    with socketserver.TCPServer(("", PORT), SPALocalHandler) as httpd:
        print(f"Serving Codex Web with SPA Fallback on port {PORT}...")
        httpd.serve_forever()
except Exception as e:
    print(f"Server error: {e}")
