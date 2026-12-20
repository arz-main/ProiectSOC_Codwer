<node_ip> can be found with "kubectl get nodes -o wide"

Dashboard: https://<node_ip> (admin / indexer password)
App: http://<node_ip>:30080
Test SQLi: 
1. submit xxx'or'1'='1 in the login form
2. search rule.groups: modsecurity in Discover.
