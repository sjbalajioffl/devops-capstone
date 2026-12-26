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

- [Inventory](inventory.ini)
- [Ansible Playbook](deploy.yml)

#### 2. Execute the playbook for the first time

```bash
ansible-playbook -i inventory.ini deploy.yml
curl http://localhost:5002
```

![Output](screenshots/qn11-1.png)

#### 3. Execute the playbook for the second time

```bash
ansible-playbook -i inventory.ini deploy.yml
```

![Output](screenshots/qn11-2.png)

#### 4. Verify idempotency

| Execution | Changed | Failed |
|---|---:|---:|
| First run | 4 | 0 |
| Second run | 0 | 0 |
