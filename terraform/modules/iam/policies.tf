resource "aws_iam_policy" "secrets" {
  name = "${var.name}-secrets-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue"
        ]
        Resource = var.secret_arn
      }
    ]
  })
}
resource "aws_iam_role_policy_attachment" "attach_secrets" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.secrets.arn
}

resource "aws_iam_instance_profile" "ec2" {
  name = "${var.name}-ec2-profile"
  role = aws_iam_role.ec2.name
}