package groovyFiles

pipeline {
    environment {
        testPassed=true
        leadingBuild='BEAST_Screen'
        emailFrom="Jenkins <aneta.giziewska@netreveal.ai>"
        emailTo='aneta.giziewska@netreveal.ai'
    }
    agent any
    stages {
        stage('1. Run BEAST_Sanity to make sure if environment is fine') {
            steps {
                echo 'Running BEAST_Sanity'
                script {
                    try {
                        build 'BEAST_Sanity'
                    } catch (Exception e) {
                        echo e
                        testPassed=false
                    }
                }
            }
        }
        stage('2. Wait 5 minutes before running smoke tests') {
            steps {
                script {
                    if (testPassed) {
                        echo 'Wait for 5 minutes'
                        build 'SleeepJob'
                    }
                }
            }
        }
        stage('3. Run smoke tests') {
            steps {
                script {
                    if (testPassed) {
                        echo 'Running smoke tests'
                        build 'BEAST_Smoke'
                    }
                }
            }
        }
        stage('4. Wait 5 minutes before launching main build') {
            steps {
                script {
                    if (testPassed) {
                        echo 'Wait for 5 minutes'
                        build 'SleeepJob'
                    }
                }
            }
        }
        stage('5. Launching main build') {
            steps {
                script {
                    if (testPassed) {
                        echo 'Wait for 5 minutes'
                        build leadingBuild
                    }
                }
            }
        }
    }
    post {
        always{
            mail (
                    bcc: '',
                    body: 'Build finished: ' + leadingBuild,
                    cc: '',
                    from: emailFrom,
                    replyTo: '',
                    subject: 'Build finished ' + leadingBuild,
                    to: emailTo
            )
        }
    }
}