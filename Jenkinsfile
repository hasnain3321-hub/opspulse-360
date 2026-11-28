pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
        disableConcurrentBuilds()
        timestamps()
        timeout(time: 10, unit: 'MINUTES')
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Automated Testing') {
            steps {
                sh 'bash scripts/test.sh'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t opspulse-web:1.0 .'
            }
        }

        stage('Deploy Application') {
            steps {
                sh '''
                    docker compose -p opspulse-360 \
                    up -d --no-deps --no-build web
                '''
            }
        }

        stage('Health Verification') {
            steps {
                sh 'bash scripts/health-check.sh'
            }
        }

        stage('Deployment Status') {
            steps {
                sh 'docker compose -p opspulse-360 ps'
            }
        }
    }

    post {
        success {
            echo 'OPSPULSE DEPLOYMENT SUCCESSFUL'
        }

        failure {
            echo 'DEPLOYMENT FAILED - CHECK LOGS'
        }
    }
}
