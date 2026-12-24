['docker-image-build': 'Jenkinsfile.image-build', 'deploy-application': 'Jenkinsfile.deploy'].each { jobName, pipelinePath ->
  pipelineJob(jobName) {
    description('Generated from devops-automation branch')
    definition {
      cpsScm {
        scm {
          git {
            remote { url('https://<scrubbed-url-domain>/anuragpattanayak3/Jenkins-devops.git') }
            branches('*/devops-automation')
          }
        }
        scriptPath(pipelinePath)
        lightweight(true)
      }
    }
  }
}
