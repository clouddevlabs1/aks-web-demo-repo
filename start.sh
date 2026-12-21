#!/bin/sh
set -eu
HOSTNAME_VALUE=$(hostname)
IP_VALUE=$(hostname -i | awk '{print $1}')
NODE_VALUE=${NODE_NAME:-unknown}
VERSION_VALUE=${APP_VERSION:-v1}
cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<title>AKS Kubernetes Demo</title>
</head>
<body>
<h1>Welcome to AKS Kubernetes Demo</h1>
<h2>Container Information</h2>
<p>Pod Hostname: ${HOSTNAME_VALUE}</p>
<p>Pod IP: ${POD_IP:-$IP_VALUE}</p>
<p>Node Name: ${NODE_VALUE}</p>
<p>Application Version: ${VERSION_VALUE}</p>
<h3>Kubernetes Learning Project</h3>
</body>
</html>
EOF
exec nginx -g 'daemon off;'

