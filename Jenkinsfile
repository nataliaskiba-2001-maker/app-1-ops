pipeline {
    agent any

    parameters {
        string(name: 'GREETING', defaultValue: 'Hello', description: 'Powitanie')
        choice(name: 'BRANCH', choices: ['main', 'dev', 'test'], description: 'Wybierz galaz')
        booleanParam(name: 'DEPLOY', defaultValue: false, description: 'Czy wykonac wdrozenie?')
    }

    stages {
        stage('Checkout TimeRiddle') {
            steps {
                dir('timeriddle') {
                   git url: 'https://github.com/PeterPorzuczek/TimeRiddle.git', branch: 'master'
                }
            }
        }
        stage('Build') {
            steps {
                echo "GREETING: ${params.GREETING}"
                echo "Buduje aplikacje z galezi ${params.BRANCH}..."
            }
        }
        stage('Test') {
            steps {
                echo 'Testuje aplikacje...'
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
