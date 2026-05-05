set -e

NAME="kubernetes-demo-api"
APP_NAME=node-api
USERNAME="danielkembeu"
DOCKER_IMAGE="$USERNAME/$APP_NAME"


echo "[1/5] Building Docker Image..."
docker build -t $DOCKER_IMAGE .

echo "\n"
echo "[2/5] Deploying to Docker hub..."
docker push $DOCKER_IMAGE

echo "\n"
echo "[3/5] Applying the Kubernetes deployment"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "\n"
echo "[4/5] Showing the available services & pods"
echo "Services"
kubectl get services 

echo "\n"
echo "Pods"
kubectl get pods 

echo "\n"
echo "[5/5]Fetching the main service..."
kubectl get services $NAME

echo "\n"
echo "✅ All operations completed successfully"

minikube service $NAME