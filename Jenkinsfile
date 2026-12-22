podTemplate(
    cloud: 'gke-jenkins',

    containers: [
        containerTemplate(
            name: 'builder',
            image: 'anuragpattanayak3/jenkins-agent-v1:latest',
            command: 'cat',
            ttyEnabled: true,
            resourceRequestCpu: '500m',
            resourceRequestMemory: '1Gi'
        )
    ]
) {

    node(POD_LABEL) {

        stage('Verify Environment') {
            container('builder') {
                sh '''
                    java -version
                    javac -version
                    ant -version
                    git --version
                '''
            }
        }

        stage('Git Checkout') {
            container('builder') {
                sh '''
                    rm -rf source

                    git clone --branch master \
                      https://github.com/nyrobert/ant-examples.git \
                      source
                '''
            }
        }

        stage('Backup Original Build XML') {
            container('builder') {
                dir('source') {
                    sh '''
                        cp build.xml build.xml.original

                        echo "Original JAR definitions:"
                        grep -n '<jar' build.xml
                    '''
                }
            }
        }

        stage('Modify Build XML Using SED') {
            container('builder') {
                dir('source') {
                    sh '''
                        echo "===== Modifying build.xml ====="

                        sed -i 's|<jar |<jar excludes="**/*.jar" |' build.xml

                        echo "===== Updated JAR definitions ====="
                        grep -n '<jar' build.xml

                        echo "===== Changes made ====="
                        diff -u build.xml.original build.xml || test $? -eq 1
                    '''
                }
            }
        }

        stage('Compile Java') {
            container('builder') {
                dir('source') {
                    sh 'ant compile'
                }
            }
        }

        stage('Package JAR') {
            container('builder') {
                dir('source') {
                    sh 'ant jar'
                }
            }
        }

        stage('Execute Application') {
            container('builder') {
                dir('source') {
                    sh 'ant run-jar'
                }
            }
        }

        stage('Verify Artifact') {
            container('builder') {
                dir('source') {
                    sh '''
                        ls -lh target/app.jar
                        jar tf target/app.jar
                    '''
                }
            }
        }

        stage('Archive Artifact') {
            archiveArtifacts(
                artifacts: 'source/target/app.jar',
                fingerprint: true
            )
        }

        stage('Build Complete') {
            echo 'Java successfully compiled, packaged and executed!'
        }
    }
}
