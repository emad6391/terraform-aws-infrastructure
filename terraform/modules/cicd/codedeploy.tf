resource "aws_codedeploy_app" "this" {
  name = "${var.name}-app"
  compute_platform = "Server"
}
resource "aws_codedeploy_deployment_group" "this" {
  app_name              = aws_codedeploy_app.this.name
  deployment_group_name = "${var.name}-dg"
  service_role_arn      = aws_iam_role.codepipeline.arn

  autoscaling_groups = [var.asg_name]

  deployment_style {
    deployment_type = "IN_PLACE"
  }
}