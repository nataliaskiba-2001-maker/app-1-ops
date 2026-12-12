pipeline {
    agent any

    parameters {
        string(name: 'GREETING', defaultValue: 'Hello', description: 'Powitanie')
        choice(name: 'BRANCH', choices: ['main', 'dev', 'test'], description: 'Wybierz galaz')
        booleanParam(name: 'DEPLOY', defaultValue: false, description: 'Czy wykonac wdrozenie?')
    }

    stages {
        stage('Example') {
            steps {
                echo "GREETING: ${params.GREETING}"
                echo "BRANCH: ${params.BRANCH}"
            }
        }
        stage('Deploy') {
            when {
                expression { return params.DEPLOY }
            }
            steps {
                echo "Wdrazam aplikacje na galaz ${params.BRANCH}..."
            }
        }
    }
}
