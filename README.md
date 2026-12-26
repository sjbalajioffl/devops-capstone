## JAYABALAJI S-231001073
## DevOps Capstone Project

#### 1. Create app.py

```bash
nano app.py
```

```bash
import os
from flask import Flask

app = Flask(__name__)

DATA_FILE = os.path.join(os.getenv("DATA_DIR", "/data"), "visits.txt")

@app.route("/")
def hello():
    os.makedirs(os.path.dirname(DATA_FILE), exist_ok=True)

    count = 0

    if os.path.exists(DATA_FILE):
        with open(DATA_FILE) as f:
            count = int(f.read() or 0)

    count += 1

    with open(DATA_FILE, "w") as f:
        f.write(str(count))

    greeting = os.getenv("GREETING", "Hello from Python")

    return f"{greeting}! Visits: {count}\n"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
```

#### 2. Create requirements.txt

```bash
nano requirements.txt
```

```bash
flask
```

#### 3. Screenshot

![Git push output](screenshots/setup-git-push.png)

### Question 1: Jira

#### Backlog

![Jira Backlog](screenshots/q1-backlog.png)

#### Active Sprint Board - Before Completion

![Sprint Board](screenshots/q1-board-start.png)

#### Active Sprint Board - After Completion

![Sprint Board](screenshots/q1-board-end.png)

