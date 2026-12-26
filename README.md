## JAYABALAJI S-231001073
## DevOps Capstone Project



#### 1. Create app.py and requirements.txt

```bash
nano app.py
nano requirements.txt
```

![Output](screenshots/q0-1.png)

#### 2. Output

![Git push output](screenshots/q0-2.png)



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



### Question 9: Kubernetes Containers

#### 1. Create Deployment and NodePort Service

```bash
nano deployment.yaml
nano service.yaml

kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

kubectl rollout status deployment/hello-app -n capstone
kubectl get pods -n capstone
kubectl get services -n capstone
```

#### 2. Access the application

```bash
minikube service hello-service -n capstone --url
```

![Output](screenshots/q9-1.png)

#### 3. Scale replicas and verify pod replacement

```bash
kubectl scale deployment hello-app --replicas=4 -n capstone
kubectl rollout status deployment/hello-app -n capstone
kubectl get pods -n capstone

POD=$(kubectl get pods -n capstone -l app=hello-app -o jsonpath='{.items[0].metadata.name}')

kubectl delete pod "$POD" -n capstone
kubectl get pods -n capstone
```

![Output](screenshots/q9-2.png)

#### 4. Perform a rolling update

```bash
nano app.py
docker build -t hello-app:v3 .
minikube image load hello-app:v3

kubectl set image deployment/hello-app hello-app=hello-app:v3 -n capstone
kubectl rollout status deployment/hello-app -n capstone
kubectl rollout history deployment/hello-app -n capstone
```

![Output](screenshots/q9-3.png)

#### 5. Roll back the Deployment

```bash
kubectl rollout undo deployment/hello-app -n capstone
kubectl rollout status deployment/hello-app -n capstone
kubectl rollout history deployment/hello-app -n capstone
kubectl get pods -n capstone
```

![Output](screenshots/q9-4.png)




### Question 10: Kubernetes Volume

#### 1. Create PersistentVolumeClaim and ConfigMap

```bash
nano pvc.yaml
nano configmap.yaml
```

![Output](screenshots/qn10-1.png)

```bash
kubectl apply -f pvc.yaml
kubectl get pv,pvc -n capstone

nano configmap.yaml
kubectl apply -f configmap.yaml
```

#### 2. Scale the Deployment and mount volumes

```bash
nano deployment-volume.yaml
```

![Output](screenshots/qn10-2.png)

```bash
kubectl scale deployment hello-app --replicas=1 -n capstone
kubectl apply -f deployment-volume.yaml
kubectl rollout status deployment/hello-app -n capstone
kubectl get pods -n capstone
kubectl get pv,pvc -n capstone
```

#### 3. Verify data persistence

```bash
kubectl exec -n capstone deployment/hello-app -- python -c "import urllib.request; print(urllib.request.urlopen('http://localhost:5000').read().decode())"
```

Visit count before deletion: 11

```bash
POD=$(kubectl get pods -n capstone -l app=hello-app -o jsonpath='{.items[0].metadata.name}')

kubectl delete pod "$POD" -n capstone
kubectl rollout status deployment/hello-app -n capstone
kubectl get pods -n capstone

kubectl exec -n capstone deployment/hello-app -- python -c "import urllib.request; print(urllib.request.urlopen('http://localhost:5000').read().decode())"
```

Visit count after pod replacement: 27

#### 4. Verify ConfigMap

```bash
kubectl exec -n capstone deployment/hello-app -- cat /config/settings.txt
```

![Output](screenshots/qn10-3.png)

#### 5. Difference between emptyDir and PVC

- emptyDir: Temporary storage associated with a Pod. Data is deleted when the Pod is removed.
- PersistentVolumeClaim: Provides persistent storage that survives Pod deletion and recreation.




### Question 11: Ansible Playbook

#### 1. Create inventory and playbook

```bash
nano inventory.ini
nano deploy.yml
```

![Output](screenshots/qn11-1.png)
![Output](screenshots/qn11-2.png)

#### 2. Execute the playbook for the first time

```bash
ansible-playbook -i inventory.ini deploy.yml
curl http://localhost:5002
```

![Output](screenshots/qn11-3.png)

#### 3. Execute the playbook for the second time

```bash
ansible-playbook -i inventory.ini deploy.yml
```

![Output](screenshots/qn11-4.png)

#### 4. Verify idempotency

| Execution | Changed | Failed |
|---|---:|---:|
| First run | 4 | 0 |
| Second run | 0 | 0 |




### Question 12: Jenkins Pipeline

#### 1. Install Python dependencies on Jenkins server

```bash
docker exec -u root jenkins sh -c "apt-get update && apt-get install -y python3 python3-venv curl git"
```

#### 2. Create test file and Jenkinsfile

```bash
nano test_app.py
nano Jenkinsfile
```

![Output](screenshots/qn12-1.png)
![Output](screenshots/qn12-2.png)

#### 3. Configure Jenkins Pipeline

Created a Pipeline job named Hello-DevOps using Pipeline script from SCM.

| Field | Value |
|---|---|
| Repository URL | https://github.com/sjbalajioffl/devops-capstone.git |
| Credentials | None, if repository is public |
| Branch | Specifier	*/main | 
| Script Path	| Jenkinsfile |

Pipeline stages:
- Checkout
- Setup
- Test
- Deploy
- Verify

#### 4. Execute the first build

The application test passed and the build completed successfully.

```bash
Started by user Jayabalaji

Obtained Jenkinsfile from git https://github.com/sjbalajioffl/devops-capstone.git
[Pipeline] Start of Pipeline
[Pipeline] node
Running on Jenkins
 in /var/jenkins_home/workspace/Hello-DevOps
[Pipeline] {
[Pipeline] stage
[Pipeline] { (Checkout)
[Pipeline] checkout
Selected Git installation does not exist. Using Default
The recommended git tool is: NONE
No credentials specified
Cloning the remote Git repository
Cloning repository https://github.com/sjbalajioffl/devops-capstone.git
 > git init /var/jenkins_home/workspace/Hello-DevOps # timeout=10
Fetching upstream changes from https://github.com/sjbalajioffl/devops-capstone.git
 > git --version # timeout=10
 > git --version # 'git version 2.47.3'
 > git fetch --tags --force --progress -- https://github.com/sjbalajioffl/devops-capstone.git +refs/heads/*:refs/remotes/origin/* # timeout=10
 > git config remote.origin.url https://github.com/sjbalajioffl/devops-capstone.git # timeout=10
 > git config --add remote.origin.fetch +refs/heads/*:refs/remotes/origin/* # timeout=10
Avoid second fetch
 > git rev-parse refs/remotes/origin/main^{commit} # timeout=10
Checking out Revision d58fe31a66b326d4549712664801a67fe4f1fb21 (refs/remotes/origin/main)
 > git config core.sparsecheckout # timeout=10
 > git checkout -f d58fe31a66b326d4549712664801a67fe4f1fb21 # timeout=10
Commit message: "Q12 ongoing"
First time build. Skipping changelog.
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Setup)
[Pipeline] sh
+ python3 -m venv .venv
+ .venv/bin/pip install -r requirements.txt pytest
Collecting pytest
  Downloading pytest-9.2.0-py3-none-any.whl.metadata (7.9 kB)
Collecting flask (from -r requirements.txt (line 1))
  Downloading flask-3.1.3-py3-none-any.whl.metadata (3.2 kB)
Collecting iniconfig>=2 (from pytest)
  Downloading iniconfig-2.3.1-py3-none-any.whl.metadata (2.8 kB)
Collecting packaging>=24 (from pytest)
  Downloading packaging-26.4-py3-none-any.whl.metadata (3.5 kB)
Collecting pluggy<2,>=1.6 (from pytest)
  Downloading pluggy-1.7.0-py3-none-any.whl.metadata (5.0 kB)
Collecting pygments>=2.15 (from pytest)
  Downloading pygments-2.21.1-py3-none-any.whl.metadata (2.5 kB)
Collecting blinker>=1.9.0 (from flask->-r requirements.txt (line 1))
  Downloading blinker-1.9.0-py3-none-any.whl.metadata (1.6 kB)
Collecting click>=8.1.3 (from flask->-r requirements.txt (line 1))
  Downloading click-8.5.1-py3-none-any.whl.metadata (2.6 kB)
Collecting itsdangerous>=2.2.0 (from flask->-r requirements.txt (line 1))
  Downloading itsdangerous-2.2.0-py3-none-any.whl.metadata (1.9 kB)
Collecting jinja2>=3.1.2 (from flask->-r requirements.txt (line 1))
  Downloading jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
Collecting markupsafe>=2.1.1 (from flask->-r requirements.txt (line 1))
  Downloading markupsafe-3.0.4-cp313-cp313-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl.metadata (2.7 kB)
Collecting werkzeug>=3.1.0 (from flask->-r requirements.txt (line 1))
  Downloading werkzeug-3.1.9-py3-none-any.whl.metadata (4.1 kB)
Downloading pytest-9.2.0-py3-none-any.whl (411 kB)
Downloading pluggy-1.7.0-py3-none-any.whl (27 kB)
Downloading flask-3.1.3-py3-none-any.whl (103 kB)
Downloading blinker-1.9.0-py3-none-any.whl (8.5 kB)
Downloading click-8.5.1-py3-none-any.whl (126 kB)
Downloading iniconfig-2.3.1-py3-none-any.whl (7.6 kB)
Downloading itsdangerous-2.2.0-py3-none-any.whl (16 kB)
Downloading jinja2-3.1.6-py3-none-any.whl (134 kB)
Downloading markupsafe-3.0.4-cp313-cp313-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl (23 kB)
Downloading packaging-26.4-py3-none-any.whl (140 kB)
Downloading pygments-2.21.1-py3-none-any.whl (1.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.3/1.3 MB 3.0 MB/s eta 0:00:00
Downloading werkzeug-3.1.9-py3-none-any.whl (228 kB)
Installing collected packages: pygments, pluggy, packaging, markupsafe, itsdangerous, iniconfig, click, blinker, werkzeug, pytest, jinja2, flask

Successfully installed blinker-1.9.0 click-8.5.1 flask-3.1.3 iniconfig-2.3.1 itsdangerous-2.2.0 jinja2-3.1.6 markupsafe-3.0.4 packaging-26.4 pluggy-1.7.0 pygments-2.21.1 pytest-9.2.0 werkzeug-3.1.9
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Test)
[Pipeline] sh
+ .venv/bin/python -m pytest -q
.                                                                        [100%]
1 passed in 0.08s
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Deploy)
[Pipeline] sh
+ [ -f app.pid ]
+ mkdir -p /var/jenkins_home/workspace/Hello-DevOps/data
+ export DATA_DIR=/var/jenkins_home/workspace/Hello-DevOps/data
+ echo 390
+ JENKINS_NODE_COOKIE=dontKillMe nohup .venv/bin/flask --app app run --host=0.0.0.0 --port=5001
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Verify)
[Pipeline] sh
+ curl -fsS --retry 10 --retry-connrefused --retry-delay 1 http://localhost:5001
Hello from Python V3! Visits: 1
+ echo 1
[Pipeline] archiveArtifacts
Archiving artifacts
[Pipeline] }
[Pipeline] // stage
[Pipeline] }
[Pipeline] // node
[Pipeline] End of Pipeline
Finished: SUCCESS
```

#### 5. Execute the first build

```bash
docker exec jenkins curl http://localhost:5001
docker exec jenkins curl http://localhost:5001
```

First Build: Hello from Python V3! Visits: 3

#### 6. Update the application and execute the second build

```bash
nano app.py
```

Changed from  greeting = os.getenv("GREETING", "Hello from Python V3")  to  greeting = os.getenv("GREETING", "Hello from Python V4")

```bash
docker exec jenkins curl http://localhost:5001
```

Second Build: Hello from Python V4! Visits: 5

![Output](screenshots/qn12-3.png)
