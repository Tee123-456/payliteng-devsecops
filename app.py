"""
Small sample Flask app used as a scan target for the DevSecOps pipeline.
Remediated version: hardcoded secrets, eval(), shell=True, and debug mode removed.
"""

import subprocess

from flask import Flask, request

app = Flask(__name__)


@app.route("/")
def index():
    return "DevSecOps pipeline demo app is running."


@app.route("/ping")
def ping():
    """Fixed: no shell=True, host is passed as an argument list."""
    host = request.args.get("host", "127.0.0.1")
    result = subprocess.run(["ping", "-c", "1", host], capture_output=True)
    return result.stdout


@app.route("/calc")
def calc():
    """Fixed: no eval(). Only supports simple addition of two integers."""
    a = request.args.get("a", "1")
    b = request.args.get("b", "1")
    try:
        result = int(a) + int(b)
    except ValueError:
        return "Invalid input", 400
    return str(result)


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=False)
