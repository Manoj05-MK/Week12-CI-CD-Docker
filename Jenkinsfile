pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git 'https://github.com/Manoj05-MK/Week12-CI-CD-Docker.git'
            }
        }

        stage('Build JAR') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'sudo docker build -t week12-app .'
            }
        }

        stage('Run Docker Container') {
            steps {
                sh '''
                sudo docker rm -f week12-container || true
                sudo docker run --name week12-container week12-app
                '''
            }
        }

        stage('Push Docker Image') {
            steps {
                sh '''
                sudo docker tag week12-app manojdhub/week12-app:latest
                sudo docker push manojdhub/week12-app:latest
                '''
            }
        }
    }
}
