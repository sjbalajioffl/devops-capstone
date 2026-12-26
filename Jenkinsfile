pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Setup') {
            steps {
                sh '''
                    python3 -m venv .venv
                    .venv/bin/pip install -r requirements.txt pytest
                '''
            }
        }

        stage('Test') {
            steps {
                sh '.venv/bin/python -m pytest -q'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    if [ -f app.pid ]; then
                        kill "$(cat app.pid)" 2>/dev/null || true
                        sleep 2
                    fi

                    mkdir -p "$WORKSPACE/data"
                    export DATA_DIR="$WORKSPACE/data"

                    JENKINS_NODE_COOKIE=dontKillMe nohup \
                        .venv/bin/flask --app app run \
                        --host=0.0.0.0 --port=5001 \
                        > app.log 2>&1 < /dev/null &

                    echo $! > app.pid
                '''
            }
        }

        stage('Verify') {
            steps {
                sh '''
                    curl -fsS --retry 10 --retry-connrefused --retry-delay 1 http://localhost:5001

                    echo "$BUILD_NUMBER" > version.txt
                '''

                archiveArtifacts artifacts: 'app.py,requirements.txt,test_app.py,Jenkinsfile,version.txt'
            }
        }
    }
}
