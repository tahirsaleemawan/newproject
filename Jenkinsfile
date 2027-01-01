
pipeline {
    agent any

    environment {
        IMAGE = 'tahirawan1947/tahir-website'
        CREDENTIALS_ID = 'dockerhub-credentials'
    }

    stages {

        stage('Checkout GitHub') {
            steps {
                checkout scm

                sh 'git log -1 --oneline'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build \
                      -t $IMAGE:$BUILD_NUMBER \
                      -t $IMAGE:latest .
                '''
            }
        }

        stage('Login to Docker Hub') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_PASS'
                    )
                ]) {
                    sh '''
                        set +x
                        echo "$DOCKER_PASS" | docker login \
                          -u "$DOCKER_USER" \
                          --password-stdin
                    '''
                }
            }
        }

        stage('Push Image to Docker Hub') {
            steps {
                sh '''
                    docker push $IMAGE:$BUILD_NUMBER
                    docker push $IMAGE:latest
                    docker logout
                '''
            }
        }

        stage('Deploy to Kubernetes') {
            steps {
                sh '''
                    kubectl apply -f deployment.yaml

                    kubectl set image \
                      deployment/tahir-website \
                      tahir-website=$IMAGE:$BUILD_NUMBER

                    kubectl rollout status \
                      deployment/tahir-website \
                      --timeout=180s
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh '''
                    echo "Checking Kubernetes Deployment"

                    kubectl get deployment
                    kubectl get pods
                    kubectl get services

                    echo "Deployment completed"
                '''
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Docker image pushed and Kubernetes deployment updated.'
        }

        failure {
            echo 'FAILED: Please check Jenkins Console Output.'
        }
    }
}

