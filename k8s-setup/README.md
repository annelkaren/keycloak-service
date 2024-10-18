# Crear y Configurar un nuevo k8s cluster
https://www.digitalocean.com/community/tutorials/how-to-secure-your-site-in-kubernetes-with-cert-manager-traefik-and-let-s-encrypt

### 1.- Instalar Cert Manager
```shell
kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.15.3/cert-manager.yaml
```

### 2.- Crear un Personal Token para acceder al DNS
Desde el panel de control del dominio se requiere crear un token de acceso para editar los registros de dominio
y cargando ese token como un secret en kubernetes.
```shell
echo -n '<DOMAIN-PERSONAL-TOKEN>' | base64
```
El resultado se debe incluir en un secret dentro del namespace cert-manager
```yaml
apiVersion: v1
kind: Secret
metadata:
  namespace: cert-manager
  name: lets-encrypt-do-dns
data:
  access-token: <BASE64-TOKEN>
```
Despues se genera un CertIssuer
```yaml
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: letsencrypt-issuer
spec:
  acme:
    email: <DOMAIN-ADMIN-EMAIL>
    server: https://acme-v02.api.letsencrypt.org/directory
    privateKeySecretRef:
      name: letsencrypt-issuer-account-key
    solvers:
      - selector: {}
        dns01:
          digitalocean:
            tokenSecretRef:
              name: lets-encrypt-do-dns
              key: access-token
```

### 3.- Usando un Load Balancer con Traefik
Se crea un nuevo namespace
```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: traefik
```

Se instala traefik desde helm
```shell
#se agrega el repo de helm de traefik
helm repo add traefik https://helm.traefik.io/traefik
#se bajan los ultimos cambios
helm repo update
#se instala traefik
helm install --namespace=traefik traefik traefik/traefik

#Se configura traefik para redireccionar las peticiones a https
helm upgrade --namespace=traefik traefik traefik/traefik --set 'ports.web.redirectTo.port=websecure'
```



### 4.- Setup de la APP
- Generar un nuevo namespace de la app
```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: trials
```

- Generar el serviceAccount, secret y el rbac para permitir acceso a AZURE DEVOPS
```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: build-robot
  namespace: trials
---
apiVersion: v1
kind: Secret
metadata:
  name: build-robot-secret
  namespace: trials
  annotations:
    kubernetes.io/service-account.name: build-robot
type: kubernetes.io/service-account-token
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: azdev-rb-build-robot-sa-admin-on-trials
  namespace: trials
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-admin
subjects:
  - kind: ServiceAccount
    name: build-robot
    namespace: trials
```

- Generar el archivo **dockerconfigjson** que contiene las credenciales del container registry
```json
{
  "auths": {
    "pjpuebla.azurecr.io": {
      "username": "<USERNAME>",
      "password": "<TOKEN>",
      "auth": "<base64(USERNAME:TOKEN)>"
    }
  }
}
```
- Crear el secret usando el dockerconfig generado y asociarlo con el SA para poder descargar imagenes
```shell
kubectl create secret generic azure-registry --from-file=.dockerconfigjson=dockerconfigjson --type=kubernetes.io/dockerconfigjson -n trials
kubectl create token -n trials build-robot
kubectl patch serviceaccount build-robot -p '{"imagePullSecrets": [{"name": "azure-registry"}]}' -n trials
# Luego genera un secret para keycloak con las claves de bd y super usuario
kubectl apply -f 06-kc-secrets.yaml
```