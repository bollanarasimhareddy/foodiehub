pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Check Java and Maven') {
            steps {
                sh 'java -version'
                sh 'mvn -version'
            }
        }

        stage('Build WAR') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Archive Artifact') {
            steps {
                archiveArtifacts artifacts: 'target/foodiehub.war', fingerprint: true
            }
        }
    }

    post {
        success {
            echo 'FoodieHub build completed. WAR: target/foodiehub.war'
        }
        failure {
            echo 'FoodieHub build failed. Check the stage logs above.'
        }
    }
}
