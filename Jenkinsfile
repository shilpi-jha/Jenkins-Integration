pipeline{
	agent any 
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
		}
		}
	}
	post {
		success{
			echo "Build successful!"
		}
		failure{
			echo "build failed check the console output"
		}
	}
}