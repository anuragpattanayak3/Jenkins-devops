#!/usr/bin/env bash
set -euo pipefail
: "${JENKINS_USER:?Required}"
: "${JENKINS_API_TOKEN:?Required}"
JENKINS_URL=${JENKINS_URL:-http://<scrubbed-url-domain>}
echo 'Job DSL is provided in jenkins/jobs.groovy. Install the Job DSL plugin and run it via a seed job or mount the JCasC files.'
echo "Controller URL: $JENKINS_URL"
