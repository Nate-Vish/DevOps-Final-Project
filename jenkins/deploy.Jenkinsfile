// Phase 2: deploy the app from GitHub to Tomcat.
// Job "deploy-to-tomcat" (Pipeline script from SCM, this file).
// TOMCAT_HOME is a job parameter set in Jenkins on the production machine,
// so no personal path is stored in this public repo.

pipeline {
    agent any

    triggers {
        // Jenkins runs on a home machine, so GitHub cannot reach it with a webhook.
        // Instead Jenkins asks GitHub every minute whether main has new commits.
        pollSCM('* * * * *')
    }

    options {
        disableConcurrentBuilds()
        buildDiscarder(logRotator(numToKeepStr: '30'))
    }

    stages {
        stage('Deploy to Tomcat') {
            steps {
                sh 'test -n "$TOMCAT_HOME" || { echo "TOMCAT_HOME is not set on this job"; exit 1; }'
                sh './scripts/deploy.sh "$TOMCAT_HOME"'
            }
        }

        stage('Check the app answers') {
            steps {
                // Tomcat picks up the new folder within a few seconds. Wait up to 60 s for HTTP 200.
                sh '''
                    url="http://127.0.0.1:8080/nathan-anita-or-leonid/"
                    for i in $(seq 1 30); do
                        code=$(curl -s -o /dev/null -w "%{http_code}" "$url" || true)
                        if [ "$code" = "200" ]; then echo "App is up: $url"; exit 0; fi
                        sleep 2
                    done
                    echo "App did not answer 200 at $url (last code: $code)"
                    exit 1
                '''
            }
        }
    }
}
