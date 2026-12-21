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

        stage('Verify Build Environment') {
            container('builder') {
                sh '''
                    cat /etc/os-release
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
                    git clone --branch master \
                      https://github.com/nyrobert/ant-examples.git \
                      source
                '''
            }
        }

        stage('Compile Java') {
            container('builder') {
                dir('source') {
                    sh 'ant compile'
                }
            }
        }

        stage('Create JAR') {
            container('builder') {
                dir('source') {
                    sh 'ant jar'
                }
            }
        }

        stage('Execute Java Application') {
            container('builder') {
                dir('source') {
                    sh 'ant run-jar'
                }
            }
        }

        stage('Build Complete') {
            echo 'Java compilation and Ant execution completed!'
        }
    }
}
