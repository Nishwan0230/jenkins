pipeline {
    agent any
    tools { maven 'Maven3' }
    triggers { githubPush() }

    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build') {
            steps { sh 'mvn clean package' }
        }
        stage('Archive') {
            steps { archiveArtifacts artifacts: 'target/*.jar', fingerprint: true }
        }
    }

    post {
        success {
            mail to: 'nishwan02096@gmail.com',
                 subject: "SUCCESS: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                 body: "Build passed: ${env.BUILD_URL}"
        }
        failure {
            mail to: 'nishwan02096@gmail.com',
                 subject: "FAILED: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                 body: "Check the log: ${env.BUILD_URL}console"
        }
    }
}
