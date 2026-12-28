from http.server import BaseHTTPRequestHandler, HTTPServer
from datetime import datetime

class MyApp(BaseHTTPRequestHandler):

    def do_GET(self):
        if self.path == "/":
            self.send_response(200)
            self.send_header("Content-type", "text/plain")
            self.end_headers()

            message = "Hello! Request received by Python Backend App.\n"
            self.wfile.write(message.encode())

        elif self.path == "/health":
            self.send_response(200)
            self.send_header("Content-type", "text/plain")
            self.end_headers()

            self.wfile.write(b"Application is healthy\n")

        else:
            self.send_response(404)
            self.send_header("Content-type", "text/plain")
            self.end_headers()

            self.wfile.write(b"Page Not Found\n")


server = HTTPServer(("127.0.0.1", 5000), MyApp)

print("Python application running on port 5000")

server.serve_forever()
