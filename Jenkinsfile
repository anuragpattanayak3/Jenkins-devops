podTemplate(
    cloud: 'gke-jenkins',
    containers: [
        containerTemplate(
            name: 'builder',
            image: 'anuragpattanayak3/jenkins-agent-v1:latest',
            command: 'cat',
            ttyEnabled: true
        )
    ]
) {

    node(POD_LABEL) {

        stage('Verify Environment') {
            container('builder') {
                sh '''
                    cat /etc/os-release
                    java -version
                    ant -version
                '''
            }
        }

        stage('Clone Git Repository') {
            container('builder') {
                sh '''
                    git clone https://github.com/nyrobert/ant-examples.git source
                '''
            }
        }

        stage('Modify Build Configuration') {
            container('builder') {
                dir('source') {
                    sh '''
                        echo "Original configuration:"
                        cat build.xml

                        echo "Creating alternate build configuration"
                        cp build.xml build-original.xml

                        echo "Current files:"
                        ls -la
                    '''
                }
            }
        }

        stage('Run Ant Build') {
            container('builder') {
                dir('source') {
                    sh '''
                        ant compile
                        ant jar
                        ant run-jar
                    '''
                }
            }
        }
    }
}
