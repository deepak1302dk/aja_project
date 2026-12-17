pipeline {
    agent any

    stages {
        stage('git checkout') {
            steps {
                echo 'Cloning Git repo'
                git branch: 'main', 
                url: 'https://github.com/deepak1302dk/aja_project.git'
            }
        }
        stage('Building artifact') {
            steps {
                echo 'Building the project using Maven'
                sh 'mvn clean install'
            }
        }
        stage('Deploy') {
            steps {
                echo 'Deploy to tomcat'
                deploy adapters: [tomcat9(alternativeDeploymentContext: '', 
                credentialsId: 'tomcat', 
                path: '', 
                url: 'http://44.199.197.90:8081/')], 
                contextPath: 'DragonballZ-App', 
                onFailure: false, 
                war: '**/*.war'
            }
        }
    }
}
