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