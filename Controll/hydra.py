from flask import Flask, render_template, request

app = Flask(__name__)

@app.route("/", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        username = request.form.get("username")
        password = request.form.get("password")

        if username == "admin" and password == "butterfly":
            return render_template("admin.html")
        else:
            return "Incorrect login."

    return render_template("index.html")


if __name__ == "__main__":
    app.run(debug=True)