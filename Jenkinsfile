[200~
pipeline {
    agent any

    environment {
        MINIKUBE_HOME = '/var/lib/jenkins/.minikube'
        KUBECONFIG = '/var/lib/jenkins/.kube/config'
        IMAGE = 'tahir-website:v1'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Latest source code checked out from GitHub'
                sh 'git log -1 --oneline'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t ${IMAGE} .'
            }
        }

        stage('Load Image into Minikube') {
            steps {
                sh 'minikube image load ${IMAGE}'
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh 'kubectl apply -f deployment.yaml'
                sh 'kubectl rollout restart deployment/tahir-website'
            }
        }

        stage('Verify Deployment') {
            steps {
                sh 'kubectl rollout status deployment/tahir-website'
                sh 'kubectl get pods'
                sh 'kubectl get services'
            }
        }
    }
}

