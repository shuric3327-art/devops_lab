from http.server import BaseHTTPRequestHandler, HTTPServer
import socket

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-type", "text/plain; charset=utf-8")
        self.end_headers()
        hostname = socket.gethostname()
        message = f"Привіт із DevOps-лабораторії! Хост: {hostname}\n"
        self.wfile.write(message.encode("utf-8"))

if __name__ == "__main__":
    # Слухаємо ТІЛЬКИ localhost (127.0.0.1), щоб зовні до порту 8080 не було прямого доступу
    server = HTTPServer(("127.0.0.1", 8080), Handler)
    print("Сервер запущено на 127.0.0.1:8080...")
    server.serve_forever()
