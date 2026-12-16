pipeline {
    agent any

    stages {
	
        stage('git checkout') {
            steps {
                echo 'Cloning git repo '
                git branch: 'main', 
				url: 'https://github.com/devopstraininghub/aja_project.git'
            }
        }
		
        stage('Building artifact') {
            steps {
                echo 'building the project using maven'
				sh 'mvn clean install'

            }
        }
				
        stage('Deploy ') {
            steps {
                echo 'Deploying to Tomcat'
				deploy adapters: [tomcat9(alternativeDeploymentContext: '', 
				credentialsId: 'tomcat', 
				path: '', 
				url: 'http://15.252.243.230:8090/')], 
				contextPath: 'Aja-App', 
				onFailure: false, 
				war: '**/*.war'
            }
        }
		
	
    }
}
