
import os
import psycopg2

from flask import Flask, render_template, jsonify

app = Flask(__name__)


def get_db_connection():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "db"),
        database=os.getenv("DB_NAME", "appdb"),
        user=os.getenv("DB_USER", "appuser"),
        password=os.getenv("DB_PASSWORD", "apppassword"),
        port=os.getenv("DB_PORT", "5432")
    )


@app.route("/")
def home():
    return render_template("index.html")


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "Infrastructure Automation"
    }), 200


@app.route("/db-check")
def db_check():
    try:
        connection = get_db_connection()
        connection.close()

        return jsonify({
            "database": "connected"
        }), 200

    except Exception:
        return jsonify({
            "database": "connection failed"
        }), 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
