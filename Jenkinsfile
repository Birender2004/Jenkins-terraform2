pipeline{
    agent any

    environment{
        AWS_ACCESS_KEY_ID = credentials("aws-access-ky")
        AWS_SECRET_ACCESS_KEY = credentials("aws-secret-key")
    }
    stages{

        stage("Init"){
            steps{
                sh 'terraform init'
            }
        }

        stage("Validate"){
            steps{
                sh 'terraform validate'
            }
        }

        stage("Apply"){
            steps{
                sh 'terraform apply -auto-approve'
            }
        }
    }
}