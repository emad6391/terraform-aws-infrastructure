resource "aws_lb" "app_alb" {
  name               = "${var.name}-alb"
  load_balancer_type = "application"
  subnets            = var.public_subnets

}
resource "aws_lb_listener" "https" {
  port     = 443
  protocol = "HTTPS"
    load_balancer_arn = aws_lb.app_alb.arn

  certificate_arn = aws_acm_certificate.cert.arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}