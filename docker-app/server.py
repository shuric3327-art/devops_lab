from http.server import BaseHTTPRequestHandler, HTTPServer
import socket

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-type", "text/plain; charset=utf-8")
        self.end_headers()
        hostname = socket.gethostname()
        message = f"Привіт із Docker-контейнера! Container ID: {hostname}\n"
        self.wfile.write(message.encode("utf-8"))

if __name__ == "__main__":
    server = HTTPServer(("0.0.0.0", 8080), Handler)
    print("Docker-сервер запущено на порту 8080...")
    server.serve_forever()
