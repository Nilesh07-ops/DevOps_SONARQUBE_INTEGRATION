provider "aws" {
  region = "ap-south-1"
}

resource "aws_eks_cluster" "devsecops" {
  name     = "devsecops-cluster"
  role_arn = aws_iam_role.eks_role.arn

  vpc_config {
    subnet_ids = aws_subnet.public[*].id
  }
}