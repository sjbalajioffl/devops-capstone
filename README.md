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

![Git push output](screenshots/q0.png)



### Question 1: Jira

#### Backlog

![Jira Backlog](screenshots/q1-1.png)

#### Active Sprint Board - Before Completion

![Sprint Board](screenshots/q1-2.png)

#### Active Sprint Board - After Completion

![Sprint Board](screenshots/q1-3.png)



### Question 2: Docker Basics

#### 1. Docker version and run nginx

```bash
docker --version
docker info
```

```bash
docker run -d --name web-test -p 8081:80 nginx:alpine
docker ps
```

![Output](screenshots/q2-1.png)

![Output](screenshots/q2-2.png)

Opened  http://localhost:8081

![Output](screenshots/q2-3.png)

#### 2. View logs, inspect, stop, restart and delete the container

```bash
docker logs web-test
```

![Output](screenshots/q2-4.png)

```bash
docker inspect web-test
```

Container IP address: 172.17.0.2

```bash
docker stop web-test
docker restart web-test
docker stop web-test
docker rm web-test
```

![Output](screenshots/q2-5.png)

![Output](screenshots/q2-6.png)

#### 3. Difference between Image and Container

The difference between an image and a container is that image is template to create container whereas container is instance of image.

Example: nginx:alpine is an image, while web-test is a container created from that image.



### Question 3: Docker Pull

#### 1. Pull Docker images and compare its sizes

```bash
docker pull python:3.12-slim
docker pull nginx:alpine
docker pull python:3.12
```

```bash
docker images python
docker images nginx
```

#### 2. Display and pull the image using digest

```bash
docker image inspect python:3.12-slim --format '{{index .RepoDigests 0}}'
```

```bash
DIGEST=$(docker image inspect python:3.12-slim --format '{{index .RepoDigests 0}}')
docker pull "$DIGEST"
```

![Output](screenshots/q3.png)

#### 3. Why using the latest tag in production is risky

Day 1, we worked on version 1.0 and our production runs without any error. Day 2, they have updated as version 1.1 and it leads to some errors because version 1.1 doesn't necessarily needs to follow same as version 1.0. So, using latest tag in production is risky



### Question 4: Docker Image

#### 1. Create Dockerfile and .dockerignore

```bash
nano Dockerfile
nano .dockerignore
```

![Output](screenshots/q4-1.png)

#### 2. Build and test version 1

```bash
docker build -t hello-app:v1 .
docker run -d --name hello-v1 -p 5000:5000 hello-app:v1
curl http://localhost:5000
docker stop hello-v1
docker rm hello-v1
```

![Output](screenshots/q4-2.png)

#### 3. Modify & build version 2 and push to Docker Hub

```bash
nano app.py
```

Changed from  greeting = os.getenv("GREETING", "Hello from Python")  to  greeting = os.getenv("GREETING", "Hello from Python V2")

```bash
docker build -t hello-app:v2 .
docker tag hello-app:v2 sjbalajioffcl/hello-app:v2
docker push sjbalajioffcl/hello-app:v2
```

Docker Hub: https://hub.docker.com/r/sjbalajioffcl/hello-app

![Output](screenshots/q4-3.png)




### Question 5: Docker Volume

#### 1. Create a named volume and run the container

```bash
docker volume create hello-data
docker run -d --name hello-vol1 -p 5000:5000 -v hello-data:/data hello-app:v2

curl http://localhost:5000
curl http://localhost:5000
curl http://localhost:5000
curl http://localhost:5000
curl http://localhost:5000
```

#### 2. Verify data persistence

```bash
docker stop hello-vol1
docker rm hello-vol1

docker run -d --name hello-vol2 -p 5000:5000 -v hello-data:/data hello-app:v2

curl http://localhost:5000
curl http://localhost:5000

docker volume inspect hello-data
```

![Output](screenshots/q5.png)

#### 3. Difference between named volumes and bind mounts

Named Volume: Docker manages it; We can name it; When container gets removed, storage also deleted.

Bind Mount: User provide local address of the storage; Address is the name here; When container gets removed, storage is not deleted.




### Question 6: Docker Network

#### 1. Create a bridge network and test between them

```bash
docker network create hello-net
docker run -d --name web1 --network hello-net hello-app:v2
docker run -d --name web2 --network hello-net hello-app:v2
```

```bash
docker exec web2 python -c "import urllib.request; print(urllib.request.urlopen('http://web1:5000').read().decode())"
```

![Output](screenshots/q6-1.png)

#### 2. Inspect the network

```bash
docker network inspect hello-net
```

| Container | IP Address |
|---|---|
| web1 | 172.18.0.2 |
| web2 | 172.18.0.3 |

![Output](screenshots/q6-2.png)

#### 3. Test the default bridge network

```bash
docker rm -f web1 web2

docker run -d --name web1 --network bridge hello-app:v2
docker run -d --name web2 --network bridge hello-app:v2

docker exec web2 python -c "import urllib.request; print(urllib.request.urlopen('http://web1:5000', timeout=5).read().decode())"
```

![Output](screenshots/q6-3.png)

#### 4. Inspect the network

```bash
docker network inspect hello-net
```

![Output](screenshots/q6-4.png)

#### 5. Explanation

A custom bridge network provides automatic DNS resolution, allowing containers to communicate using their names. The default bridge network does not provide automatic container name resolution, so containers normally communicate using IP addresses.




### Question 7: Docker Compose

#### 1. Create configuration files

```bash
nano .env
```

GREETING="Hello from Docker Compose"

```bash
nano docker-compose.yml
```

![Output](screenshots/q7-1.png)

#### 2. Start the service

```bash
docker compose up -d --build
```

![Output](screenshots/q7-2.png)

#### 3. Check status, Test the service and Take it down

```bash
docker compose ps
docker compose logs
```

```bash
curl http://localhost:5000
curl http://localhost:5003
```

```bash
docker compose down
docker volume ls
```

![Output](screenshots/q7-3.png)




### Question 8: Kubernetes on Minikube

#### 1. Start Minikube using Docker driver

```bash
minikube start --driver=docker
minikube status
```

#### 2. Display cluster information, nodes and system pods

```bash
kubectl cluster-info
kubectl get nodes
kubectl get pods -n kube-system
```

#### 3. Create namespace and load Docker image

```bash
kubectl create namespace capstone
kubectl get namespaces

minikube image load hello-app:v2
minikube image ls | grep hello-app
```

![Output](screenshots/q8.png)

#### 4. Roles of Kubernetes components

- API Server: Receives and processes requests to manage the Kubernetes cluster.
- Scheduler: Selects suitable nodes for newly created pods.
- etcd: Stores cluster configuration and state.
- Kubelet: Ensures that containers assigned to its node are running as expected.
