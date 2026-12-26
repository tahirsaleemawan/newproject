pipeline {
    agent any

    stages {
        stage('Check Environment') {
            steps {
                sh 'whoami'
                sh 'docker --version'
                sh 'kubectl version --client'
                sh 'minikube status'
            }
        }
    }
}
