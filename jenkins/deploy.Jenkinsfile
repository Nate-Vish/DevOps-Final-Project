// Phase 2: deploy the app from GitHub to Tomcat.
// Job "deploy-to-tomcat" (Pipeline script from SCM, this file).
// TOMCAT_HOME is a job parameter set in Jenkins on the production machine,
// so no personal path is stored in this public repo.

pipeline {
    agent any

    triggers {
        // Jenkins runs on a home machine, so GitHub cannot reach it with a webhook.
        // Instead Jenkins asks GitHub every minute whether the job's branch (main) has new commits.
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
                // Stamp the deployed copy with this commit, so the next stage can prove the new code is served.
                sh 'echo "$GIT_COMMIT" > "$TOMCAT_HOME/webapps/nathan-anita-or-leonid/version.txt"'
            }
        }

        stage('Check the new version is live') {
            steps {
                // Tomcat picks up the new folder within a few seconds. Wait up to 60 s until it serves
                // this commit's stamp and both pages answer 200.
                sh '''
                    base="http://127.0.0.1:8080/nathan-anita-or-leonid"
                    for i in $(seq 1 30); do
                        served=$(curl -s "$base/version.txt" || true)
                        home=$(curl -s -o /dev/null -w "%{http_code}" "$base/" || true)
                        about=$(curl -s -o /dev/null -w "%{http_code}" "$base/about.jsp" || true)
                        if [ "$served" = "$GIT_COMMIT" ] && [ "$home" = "200" ] && [ "$about" = "200" ]; then
                            echo "Commit $GIT_COMMIT is live at $base/"
                            exit 0
                        fi
                        sleep 2
                    done
                    echo "Not live after 60 s: version '$served', home $home, about $about"
                    exit 1
                '''
            }
        }
    }
}
