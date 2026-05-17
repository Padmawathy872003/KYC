from flask import Flask, request, jsonify, send_from_directory
from flask_cors import CORS
from kyc import *

app = Flask(__name__)
CORS(app)

@app.route("/")
def serve_index():
    return send_from_directory(".", "index.html")


@app.route("/submit-kyc", methods=["POST"])
def submit_kyc():
    try:
        data = request.json

        user_data = {
            "name": data["name"],
            "email": data["email"],
            "address": data["address"]
        }

        json_data = convertDataToJSON(user_data)

        # ✅ ONLY IPFS (NO BLOCKCHAIN HERE)
        ipfs_hash = pinJSONtoIPFS(json_data)

        return jsonify({
            "ipfs_hash": ipfs_hash
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 500


if __name__ == "__main__":
    app.run(debug=True)