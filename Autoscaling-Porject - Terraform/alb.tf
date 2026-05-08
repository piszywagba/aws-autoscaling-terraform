resource "aws_lb" "web" {
name  = "web-alb"
internal  = false
security_groups  = [aws_security_group.web.id]
subnets  = [aws_subnet.subnet1.id, aws_subnet.subnet2.id]
tags = {
Name = "web-alb"
 }
}
resource "aws_lb_target_group" "web" {
name  ="web-tg"
port  = 80
protocol  = "HTTP"
vpc_id  =aws_vpc.main.id
}
resource "aws_lb_listener" "web" {
load_balancer_arn  =aws_lb.web.arn
port  =80
protocol  = "HTTP"
default_action {
type   = "forward"
target_group_arn  =aws_lb_target_group.web.arn
 }
}

