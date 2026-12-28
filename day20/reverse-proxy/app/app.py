from flask import Flask, request, jsonify
from datetime import datetime

app = Flask(__name__)


@app.route("/")
def home():
    return jsonify({
        "message": "Welcome to Day 20 Reverse Proxy Lab",
        "application": "Python Flask Backend",
        "status": "Running"
    })


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "service": "backend"
    })


@app.route("/info")
def info():
    return jsonify({
        "application": "Day 20 Demo App",
        "backend_port": 8000,
        "time": datetime.now().isoformat()
    })


@app.route("/hello/<name>")
def hello(name):
    return jsonify({
        "message": f"Hello, {name}!"
    })


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=8000)
