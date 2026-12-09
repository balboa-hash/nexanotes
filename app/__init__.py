"""NexaNotes : API de prise de notes."""
from flask import Flask, jsonify

from . import config, db
from .routes import bp


def create_app(test_config=None):
    app = Flask(__name__)
    app.config.from_object(config)

    if test_config:
        app.config.update(test_config)

    db.init_app(app)
    app.register_blueprint(bp)

    @app.get("/health")
    def health():
        return jsonify({"status": "healthy"}), 200

    return app