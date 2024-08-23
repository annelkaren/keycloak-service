# keycloak-trials

## Getting started

Para compilar los nuevos temas

```shell
 podman-compose build
```


Usar podman y correr los servicios con docker-compose, ubicarse en la carpeta donde se encuentra el archivo compose

```shell
 podman-compose up -d
```

Para detener los servicios

```shell
 podman-compose down 
```

Para borrar las bases de datos y tener una instalacion desde cero

```shell
 rm -rf vols/pg-data/* 
```

## Exportar Reino desde el contenedor

- Tener corriendo el servicio de keycloak
- Abrir un bash del contenedor

```shell
cd opt/keycloak/bin
mkdir /tmp/kc-trials
./kc.sh export --realm trials-realm --dir /tmp/kc-trials/ --users same_file
```

- Extraer los archivos generados dentro del contenedor a una carpeta local

```shell
podman cp keycloak_keycloak-server_1:/tmp/kc-trials/trials-realm-realm.json ./vols/kc-data
podman cp keycloak_keycloak-server_1:/tmp/kc-trials/trials-realm-users-0.json ./vols/kc-data
```
