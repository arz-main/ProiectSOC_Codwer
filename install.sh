curl -sfL https://get.k3s.io | sh -
mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown $USER ~/.kube/config

kubectl get nodes

bash wazuh-kubernetes/wazuh/certs/indexer_cluster/generate_certs.sh
bash wazuh-kubernetes/wazuh/certs/dashboard_http/generate_certs.sh

ssh-keygen -t ed25519 -f ~/.ssh/id_lab_ed25519 -C "yourname@soc-lab"
cp ~/.ssh/id_lab_ed25519.pub ./authorized_keys

docker build -t vuln-app:1 .
docker save vuln-app:1 | sudo k3s ctr images import -

kubectl apply -k wazuh-kubernetes/wazuh/
kubectl apply -f vuln-node-manifest.yml

sleep 40

cd ansible
ansible-playbook site.yaml
