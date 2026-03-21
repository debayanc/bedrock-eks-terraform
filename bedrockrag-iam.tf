data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "bedrockrag_assume" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole", "sts:TagSession"]
    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "bedrockrag" {
  name               = "bedrock-bedrockrag-app"
  assume_role_policy = data.aws_iam_policy_document.bedrockrag_assume.json
}

resource "aws_iam_role_policy" "bedrockrag" {
  name = "bedrockrag-policy"
  role = aws_iam_role.bedrockrag.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["bedrock:InvokeModel", "bedrock:RetrieveAndGenerate", "bedrock:Retrieve", "bedrock:GetInferenceProfile", "bedrock:ListInferenceProfiles"]
        Resource = "*"
      }
    ]
  })
}

resource "aws_eks_pod_identity_association" "bedrockrag" {
  cluster_name    = module.eks.cluster_name
  namespace       = "default"
  service_account = "bedrockrag-sa"
  role_arn        = aws_iam_role.bedrockrag.arn
}

output "bedrockrag_role_arn" {
  value = aws_iam_role.bedrockrag.arn
}
