['docker-image-build': 'Jenkinsfile.image-build', 'deploy-application': 'Jenkinsfile.deploy'].each { jobName, pipelinePath ->
  pipelineJob(jobName) {
    definition {
      cpsScm {
        scm {
          git {
            remote { url('https://<scrubbed-url-domain>/anuragpattanayak3/Jenkins-devops.git') }
            branches('*/no-runtime-cluster')
          }
        }
        scriptPath(pipelinePath)
        lightweight(true)
      }
    }
  }
}
