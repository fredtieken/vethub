# Run the Vethub client on Minikube

The client and server are separate apps. This deploys only the client; it does not
build, change, or deploy the server or PostgreSQL.

From the client directory, deploy the client:

```sh
./scripts/deploy-minikube.sh
```

The script builds and loads the client image into Minikube, applies the client
Deployment and Service, and waits for the client to become ready. It requires the
active `kubectl` context to be `minikube`.

The client uses same-origin `/api` requests. Its Nginx sidecar forwards these to the
existing in-cluster `vethub-server` Service, so the browser does not need to resolve
cluster DNS and the API does not require cross-origin access from the client.

The script prints the client URL when deployment succeeds. Since the server allows
`http://localhost:*` origins, open the printed port using `localhost` rather than
`127.0.0.1` (for example, change `http://127.0.0.1:30080` to
`http://localhost:30080`).
Alternatively, build the image with Docker and load it into Minikube manually:

```sh
docker build \
  --build-arg VITE_SERVER_BASE_URL= \
  -t vethub-client:latest \
  -f Dockerfile .
minikube image load vethub-client:latest
kubectl apply -f k8s/minikube.yaml
kubectl rollout restart deployment/vethub-client
kubectl rollout status deployment/vethub-client
minikube service vethub-client --url
```
