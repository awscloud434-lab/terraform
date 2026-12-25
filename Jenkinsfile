pipeline {
  agent any
  stages {
    stage('Terraform Deploy') {
      steps {
        dir('envs/dev') {
          sh 'terraform init -input=false'
          sh 'terraform apply -auto-approve -var-file=terraform.tfvars'
        }
      }
    }
  }
}