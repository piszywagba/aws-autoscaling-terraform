resource "aws_autoscaling_policy" "scaling_up" {
name  = "scale-up"
autoscaling_group_name  = aws_autoscaling_group.web.name
adjustment_type  = "ChangeInCapacity"
scaling_adjustment = 1
cooldown = 300
}
resource "aws_autoscaling_policy" "scale_down" {
name = "scale-down"
autoscaling_group_name = aws_autoscaling_group.web.name
adjustment_type  = "ChangeInCapacity"
scaling_adjustment = -1
cooldown  = 300
}







resource "aws_cloudwatch_metric_alarm" "cpu_high" {
alarm_name  = "cpu-high"
comparison_operator = "GreaterThanThreshold"
evaluation_periods = 2
metric_name   = "CPUUtilization"
namespace  = "AWS/EC2"
period     = 120
statistic    = "Average"
threshold  = 70

dimensions = {
AutoScalingGroupName = aws_autoscaling_group.web.name
}
alarm_actions  = [aws_autoscaling_policy.scaling_up.arn]
}
resource "aws_cloudwatch_metric_alarm" "cpu_low" {
alarm_name  = "cpu-low"
comparison_operator = "LessThanThreshold"
evaluation_periods = 2
metric_name  = "CPUUtilization"
namespace  = "AWS/EC2"
period   = 120
statistic  = "Average"
threshold  = 30
dimensions = {
AutoScalingGroupName  = aws_autoscaling_group.web.name
}
alarm_actions = [aws_autoscaling_policy.scale_down.arn]
}

