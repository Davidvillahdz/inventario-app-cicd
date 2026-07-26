
![alt text](img/image.png)

Integrantes:

- Juan Alvarez
- David Villa

---

# 📦 Inventario App CI/CD

![Node.js](https://img.shields.io/badge/Node.js-20+-green?logo=node.js)
![Express](https://img.shields.io/badge/Express-4.x-black?logo=express)
![Docker](https://img.shields.io/badge/Docker-Containerized-blue?logo=docker)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-blue?logo=githubactions)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes)
![Trivy](https://img.shields.io/badge/Trivy-Security-success)

---

# Descripción

Inventario App CI/CD es una aplicación web desarrollada con Node.js y Express que permite administrar un inventario básico de productos mediante una interfaz web y una API REST.

El proyecto fue desarrollado aplicando principios de Integración Continua y Despliegue Continuo mediante herramientas modernas de DevOps. Además, incorpora buenas prácticas de seguridad, contenerización y orquestación utilizando Docker y Kubernetes.

---

# Objetivos

- Automatizar el proceso de construcción de la aplicación.
- Ejecutar pruebas automáticamente mediante GitHub Actions.
- Construir imágenes Docker optimizadas.
- Publicar imágenes en GitHub Container Registry (GHCR).
- Desplegar la aplicación en Kubernetes.
- Implementar la estrategia Blue-Green Deployment para reducir tiempos de indisponibilidad.
- Analizar vulnerabilidades de seguridad utilizando Trivy.
- Gestionar información sensible mediante Kubernetes Secrets.

---

# Tecnologías utilizadas

| Tecnología | Descripción |
|------------|-------------|
| Node.js | Entorno de ejecución |
| Express | Framework para la API REST |
| HTML/CSS/JavaScript | Interfaz web |
| Docker | Contenerización |
| GitHub Actions | Integración y despliegue continuo |
| GitHub Container Registry | Registro de imágenes Docker |
| Kubernetes | Orquestación de contenedores |
| Trivy | Escaneo de vulnerabilidades |
| Minikube | Clúster local de Kubernetes |

---

# Arquitectura del proyecto

![alt text](<img/imagen 1.png>)

 


# Estructura del proyecto

```text
inventario-app-cicd/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── data/
│   └── productos.json
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── blue-green/
│       ├── deployment-blue.yaml
│       ├── deployment-green.yaml
│       ├── service.yaml
│       ├── service-blue-patch.yaml
│       └── service-green-patch.yaml
│
├── public/
├── Dockerfile
├── db.js
├── package.json
├── server.js
└── README.md
```

---

# Requisitos

Antes de ejecutar el proyecto es necesario tener instalado:

- Node.js 20 o superior
- npm
- Docker Desktop
- kubectl
- Minikube
- Git

---

# Instalación

Clonar el repositorio

```bash
git clone https://github.com/Davidvillahdz/inventario-app-cicd.git
```

Entrar al proyecto

```bash
cd inventario-app-cicd
```

Instalar dependencias

```bash
npm install
```

---

# Ejecución local

Iniciar la aplicación

```bash
npm start
```

Abrir en el navegador

```
http://localhost:3000
```

---

# Ejecución de pruebas

```bash
npm test
```

Las pruebas son ejecutadas automáticamente por GitHub Actions en cada Push y Pull Request.

---

# Docker

Construir la imagen

```bash
docker build -t inventario-app .
```

Ejecutar el contenedor

```bash
docker run -p 3000:3000 inventario-app
```

Verificar la aplicación

```
http://localhost:3000
```

---

# Pipeline CI/CD

El flujo de integración continua implementado realiza automáticamente las siguientes tareas:

1. Checkout del repositorio.
2. Instalación de dependencias.
3. Ejecución de pruebas.
4. Construcción de la imagen Docker.
5. Escaneo de vulnerabilidades con Trivy.
6. Publicación de la imagen en GitHub Container Registry.
7. Disponibilidad para despliegue en Kubernetes.

---

# Kubernetes

El proyecto implementa los siguientes recursos:

- Deployment
- Service
- Kubernetes Secret
- Readiness Probe
- Startup Probe
- Blue-Green Deployment

Aplicar los manifiestos:

```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
```

---

# Blue-Green Deployment

La estrategia Blue-Green permite mantener dos versiones de la aplicación ejecutándose simultáneamente.

- **Blue:** versión actualmente en producción.
- **Green:** nueva versión desplegada.

El cambio entre versiones se realiza modificando el selector del **Service**, permitiendo una transición sin tiempos de indisponibilidad para el usuario.

---

# Seguridad

Durante el desarrollo se implementaron diversas medidas de seguridad:

- Gestión de credenciales mediante Kubernetes Secrets.
- Escaneo automático de vulnerabilidades utilizando Trivy.
- Imagen Docker optimizada.
- Eliminación de npm de la imagen final.
- Uso exclusivo de dependencias de producción.
- Integración de controles de seguridad dentro del pipeline CI/CD.

---

# Resultados obtenidos

Durante el desarrollo del proyecto se logró:

- Automatizar completamente el proceso de integración continua.
- Construir imágenes Docker listas para producción.
- Publicar imágenes automáticamente en GHCR.
- Detectar vulnerabilidades mediante Trivy.
- Desplegar la aplicación sobre Kubernetes.
- Implementar una estrategia Blue-Green para despliegues seguros.
- Gestionar información sensible mediante Kubernetes Secrets.

---

# Evidencias


### Pipeline CI/CD

![alt text](<img/imagen 2 .jpeg>)

### Publicación en GHCR

![alt text](<img/imagen 3.jpeg>)

### Análisis con Trivy

![alt text](<img/imagen 4.jpeg>)

### Despliegue en Kubernetes

![alt text](<img/imagen 5.jpeg>)

### Blue-Green Deployment

![alt text](<img/imagen 6.jpeg>)

### Aplicación funcionando

![alt text](<img/imagen 7.jpeg>)
---
# Conclusiones

El desarrollo de este proyecto representó una oportunidad excelente para llevar la teoría de los entornos de producción a la práctica, logrando automatizar por completo el ciclo de vida de la aplicación mediante un pipeline robusto en GitHub Actions que maneja desde las pruebas hasta el empaquetado en Docker y su respectivo análisis de seguridad con Trivy. A pesar de los retos técnicos iniciales al configurar la orquestación en Minikube y afinar los selectores para la estrategia Blue-Green en Kubernetes, el resultado final superó las expectativas al conseguir un despliegue limpio, seguro con Secrets y sin tiempos de inactividad, consolidando de forma muy sólida lo que aprendimos sobre arquitectura y operaciones modernas.




