pipeline {
    agent any
    stages {
        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com'
            }
        }
        stage('Build JAR') {
            steps {
                sh 'chmod +x mvnw'
                sh './mvnw clean package -DskipTests'
                sh 'ls -lh target/*.jar'
            }
        }
        stage('Push JAR to Nexus') {
            steps {
                sh '''
                    JAR_FILE=$(ls target/spring-boot-complete-*.jar | head -n 1)
                    curl -v -u admin:admin123 --upload-file "$JAR_FILE" \
                      "http://nexus-service:8081/repository/maven-snapshots/com/example/spring-boot-complete/0.0.1-SNAPSHOT/spring-boot-complete-0.0.1-SNAPSHOT.jar"
                '''
            }
        }
    }
}
