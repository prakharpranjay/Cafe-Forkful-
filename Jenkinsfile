pipeline {
  agent any
  stages {
    stage('Build') { steps { sh 'mvn -B -DskipTests package' } }
    stage('Test') { steps { sh 'mvn -B test' } }
    stage('Build Docker image') { steps { sh 'docker build -t devops-autopilot:${BUILD_NUMBER} .' } }
    stage('Deploy') { steps { sh 'docker run -d --restart unless-stopped --name devops-autopilot-${BUILD_NUMBER} -p 8080:8080 devops-autopilot:${BUILD_NUMBER}' } }
  }
}
