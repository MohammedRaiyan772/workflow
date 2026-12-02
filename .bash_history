hostnamectl
free -h
ip -4 addr
ping -c 4 10.0.0.69
ping -c 4 10.0.0.40
apt update
apt upgrade -y
apt install -y curl wget apt-transport-https ca-certificates gpg
apt install -y containerd
mkdir -p /etc/containerd
containerd config default > /etc/containerd/config.toml
sed -i 's/SystemdCgroup = false/SystemdCgroup = true/' /etc/containerd/config.toml
systemctl enable --now containerd
systemctl status containerd --no-pager
cat <<EOF | tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

modprobe overlay
modprobe br_netfilter
clear
cat <<EOF | tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward = 1
EOF

sysctl --system
swapoff -a
lsmod | grep -E 'overlay|br_netfilter'
sysctl net.ipv4.ip_forward
swapon --show
mkdir -p -m 755 /etc/apt/keyrings
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.36/deb/Release.key | gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
chmod 644 /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.36/deb/ /' > /etc/apt/sources.list.d/kubernetes.list
apt update
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.37/deb/ /' > /etc/apt/sources.list.d/kubernetes.list
apt update
apt install -y kubelet kubeadm kubectl
apt-mark hold kubelet kubeadm kubectl
systemctl enable kubelet
kubeadm version
kubectl version --client
kubelet --version
systemctl is-active containerd
grep SystemdCgroup /etc/containerd/config.toml
kubeadm init   --apiserver-advertise-address=10.0.0.103   --pod-network-cidr=10.244.0.0/16
mkdir -p $HOME/.kube
cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
chown $(id -u):$(id -g) $HOME/.kube/config
kubectl get nodes -o wide
kubectl apply -f https://github.com/flannel-io/flannel/releases/latest/download/kube-flannel.yml
kubectl get pods -n kube-flannel
kubectl get nodes
kubectl get pods -n kube-flannel
kubectl get nodes
kubectl get pods -n kube-flannel -o wide
kubectl get pods -n kube-system
kubectl get nodes -o wide
ls -R
git --version
cd /root
git clone https://github.com/MohammedRaiyan772/project2.git
ls
tree
apt install tree
clear
tree
docker --version
apt update
apt install docker.io -y
systemctl enable docker
systemctl start docker
docker --version
systemctl status docker
cat /root/project2/ecommerce/frontend/Dockerfile
cat /root/project2/ecommerce/product-service/Dockerfile
cd /root/project2
grep -R "image:" ecommerce/kubernetes/
cd /root/project2/ecommerce/kubernetes
cat frontend-deployment.yml
cat frontend-service.yml
cat product-deployment.yml
cat product-service.yml
kubectl get namespaces
cd /root/project2
cat service.yml
kubectl create namespace ecommerce
cd /root/project2/ecommerce/kubernetes
kubectl apply -f frontend-deployment.yml
kubectl apply -f frontend-service.yml
kubectl get deployments -n ecommerce
kubectl get services -n ecommerce
kubectl apply -f product-deployment.yml
kubectl apply -f product-service.yml
kubectl get deployments -n ecommerce
kubectl get pods -n ecommerce -o wide
kubectl get services -n ecommerce
cat /root/project2/ecommerce/product-service/app.py
cat /root/project2/ecommerce/frontend/script.js
kubectl run api-test   --image=curlimages/curl   --restart=Never   -n ecommerce   --command -- sleep 3600
kubectl get pods -n ecommerce
kubectl exec -it api-test -n ecommerce -- curl http://product-service:5000/products
curl http://product-service:5000/products
kubectl exec -it api-test -n ecommerce -- curl http://product-service:5000/health
cat /root/project2/ecommerce/frontend/index.html
clear
cd /root/project2/ecommerce/frontend
nano index.html
cd /root/project2/ecommerce/frontend
ls
rm -f script.js 
nano script.js
fetch("/api/products");
cd /root/project2/ecommerce/frontend
nano nginx.conf
cat nginx.conf
cd /root/project2/ecommerce/frontend
nano Dockerfile 
cat Dockerfile 
cd /root/project2/ecommerce/frontend
docker build -t raiyan100/devops:ecommerce-frontend-v2 .
docker run --rm raiyan100/devops:ecommerce-frontend-v2 nginx -t
kubectl exec api-test -n ecommerce -- nslookup product-service.ecommerce.svc.cluster.local
clear
docker login -u raiyan100
docker push raiyan100/devops:ecommerce-frontend-v2
cd /root/project2/ecommerce/kubernetes
nano frontend-deployment.yml
kubectl apply -f /root/project2/ecommerce/kubernetes/frontend-deployment.yml
kubectl rollout status deployment/frontend -n ecommerce
kubectl get pods -n ecommerce -o wide
kubectl describe deployment frontend -n ecommerce
kubectl exec api-test -n ecommerce -- curl -i http://frontend-service/api/products
kubectl delete pod api-test -n ecommerce
kubectl get pods -n ecommerce
cd /root/project2/ecommerce/kubernetes
cat product-deployment.yml
ls
nano configmap.yml
kubectl apply -f configmap.yml
kubectl get configmap -n ecommerce
kubectl describe configmap product-config -n ecommerce
nano product-deployment.yml 
kubectl apply -f product-deployment.yml
nano product-deployment.yml
kubectl apply -f product-deployment.yml
kubectl rollout status deployment/product -n ecommerce
kubectl get pods -n ecommerce
kubectl exec product-578469bdcb-9fjnm -n ecommerce -- printenv | grep -E 'APP_NAME|APP_ENV|CURRENCY'
nano secret.yml
kubectl apply -f secret.yml
kubectl describe secret product-secret -n ecommerce
nano product-deployment.yml 
kubectl apply -f product-deployment.yml
kubectl rollout status deployment/product -n ecommerce
kubectl exec deployment/product -n ecommerce -- sh -c 'test -n "$DB_USERNAME" && echo "DB_USERNAME is set"; test -n "$DB_PASSWORD" && echo "DB_PASSWORD is set"'
cd /root/project2/ecommerce/kubernetes
nano statefulset.yml
ls
cd /root/project2/ecommerce/kubernetes
cat frontend-deployment.yml
cat product-deployment.yml
nano deployment.yml
kubectl apply --dry-run=client -f deployment.yml
clear
kubectl apply -f deployment.yml
kubectl get deployments -n ecommerce
rm frontend-deployment.yml product-deployment.yml
ls
rm -f deployment.yml 
cd /root/project2/ecommerce/kubernetes
nano deployment.yml
cd /root/project2/ecommerce/kubernetes
kubectl apply --dry-run=client -f deployment.yml
kubectl apply -f deployment.yml
kubectl get deployments,statefulsets,daemonsets -n ecommerce
kubectl get pv,pvc -n ecommercekubectl get pv,pvc -n ecommerce
kubectl get pv,pvc -n ecommerce
kubectl get pods -n ecommerce -o wide
cat frontend-service.yml
cat product-service.yml
kubectl get pods -A | grep -i ingress
clear
kubectl get pods -A | grep -i ingress
helm version --short
apt-get update
apt-get install curl gpg --yes
curl -fsSL https://packages.buildkite.com/helm-linux/helm-debian/gpgkey -o /tmp/helm.asc
HELM_KEY_ID="DDF78C3E6EBB2D2CC223C95C62BA89D07698DBC6"
if [ "$(gpg --show-keys --with-colons /tmp/helm.asc | awk -F: '$1 == "fpr" {print $10}' | head -n 1)" != "$HELM_KEY_ID" ]; then     echo "Helm signing key verification failed";     exit 1; fi
install -m 0644 -D /tmp/helm.asc /etc/apt/keyrings/helm.asc
cat > /etc/apt/sources.list.d/helm-stable-debian.sources <<'EOF'
Types: deb
URIs: https://packages.buildkite.com/helm-linux/helm-debian/any/
Suites: any
Components: main
Signed-By: /etc/apt/keyrings/helm.asc
EOF

apt-get update
apt-get install helm -y
helm version --short
helm show chart oci://ghcr.io/nginx/charts/nginx-ingress --version 2.9.0
helm install nginx-ingress oci://ghcr.io/nginx/charts/nginx-ingress   --version 2.9.0   --namespace nginx-ingress   --create-namespace   --set controller.service.type=NodePort   --set controller.service.httpPort.nodePort=30081   --set controller.service.httpsPort.nodePort=30444
kubectl get pods -n nginx-ingress
cd /root/project2/ecommerce/kubernetes
nano additional-services.yml
kubectl apply --dry-run=client -f additional-services.yml
kubectl apply -f additional-services.yml
kubectl get services -n ecommerce
kubectl get ingress -n ecommerce
kubectl get svc -n nginx-ingress
curl -i http://10.0.0.69:30081/
curl -v --connect-timeout 5 --max-time 10 http://10.0.0.69:30081/
git status
git --version
ls
cd project2/
ls
git status
git branch
git add .
git commit -m "ecommerce"
git remote -v
git push origin master
Untracked files:
no changes added to commit (use "git add" and/or "git commit -a")
root@ip-10-0-0-103:~/project2# git branch
* master
root@ip-10-0-0-103:~/project2# git add .
git push origin master
git log -2
git lod --oneline
git lod -oneline
git log --oneline
clear
terraform --version
