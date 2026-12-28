from http.server import BaseHTTPRequestHandler, HTTPServer

class MyHandler(BaseHTTPRequestHandler):

    def do_GET(self):
        message = "Hello from Python Backend Application!"

        self.send_response(200)
        self.send_header("Content-type", "text/plain")
        self.end_headers()

        self.wfile.write(message.encode())


server = HTTPServer(("127.0.0.1", 8080), MyHandler)

print("Backend server running on port 8080")

server.serve_forever()

