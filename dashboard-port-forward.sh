microk8s kubectl port-forward -n kubernetes-dashboard svc/kubernetes-dashboard-kong-proxy 10443:443 --address 0.0.0.0
chmod +x ~/.kube/dashboard-port-forward.sh
microk8s kubectl -n kubernetes-dashboard create token default

