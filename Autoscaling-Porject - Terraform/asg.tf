resource "aws_autoscaling_group" "web" {
name    = "web-asg"
vpc_zone_identifier = [aws_subnet.subnet1.id, aws_subnet.subnet2.id]
min_size   = 1
max_size   = 3
desired_capacity  = 1
target_group_arns = [aws_lb_target_group.web.arn]
launch_template {
id  =aws_launch_template.web.id
version = "$Latest"
}
tag {
key   = "Name"
value = "web-asg-instance"
propagate_at_launch = true
 }
}

