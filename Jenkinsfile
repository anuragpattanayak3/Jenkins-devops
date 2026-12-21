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
        container('builder') {
            sh 'java -version'
            sh 'git --version'
            sh 'ant -version'
        }
    }
}
