pipeline{
	agent any 
	
	tools {
        maven 'Maven-3.10.2'
    }
	stages{
		stage('Checkout'){
			steps{
				echo 'Checking out Java project'

			}
		}
		stage('Build'){
			steps{
				bat 'mvn clean compile'
			}
		}
		stage('Test'){
			steps{
				bat 'mvn test'
			}
			}
		
		stage('Package'){
		steps{
			bat 'mvn package'
			archiveArtifacts artifacts: 'target/*.jar', fingerprint: true

		}
		}

stage('Build and Push Docker Image') {
    steps {
		
        withCredentials([usernamePassword(
            credentialsId: 'Dockerhubcredentials',
            usernameVariable: 'DOCKER_USER',
            passwordVariable: 'DOCKER_PASS'
        )]) 
         
        {
			echo "Docker Hub username received by Jenkins: ${DOCKER_USER}"
            script {
                try {
                    bat '''
                        @echo off

                        "C:\\Program Files\\Docker\\Docker\\resources\\bin\\docker.exe" build -t %DOCKER_USER%/my-java-app:%BUILD_NUMBER% .

@echo off
powershell -NoProfile -Command "$env:DOCKER_PASS | & 'C:\Program Files\Docker\Docker\resources\bin\docker.exe' login --username $env:DOCKER_USER --password-stdin"
if errorlevel 1 exit /b 1
                        "C:\\Program Files\\Docker\\Docker\\resources\\bin\\docker.exe" push %DOCKER_USER%/my-java-app:%BUILD_NUMBER%
                    '''
                } finally {
                    bat '"C:\\Program Files\\Docker\\Docker\\resources\\bin\\docker.exe" logout'
                }
            }
        }
    }
}

	}
	post {
		success{
			echo "echo 'Build completed successfully - Artifact archived!'!"
		}
		failure{
			echo "build failed check the console output"
		}
	}
}