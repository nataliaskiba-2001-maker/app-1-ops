pipeline {
    agent any

    parameters {
        string(name: 'GREETING', defaultValue: 'Hello', description: 'Powitanie')
        choice(name: 'BRANCH', choices: ['main', 'dev', 'test'], description: 'Wybierz galaz')
    }

    stages {
        stage('Example') {
            steps {
                echo "GREETING: ${params.GREETING}"
                echo "BRANCH: ${params.BRANCH}"
            }
        }
    }
}
