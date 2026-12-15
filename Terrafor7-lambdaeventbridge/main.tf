resource "aws_iam_role" "lambda_role"{
    name="lambda_role_execution"
    assume_role_policy=jsonencode({
        Version = "2012-10-17"
        Statement=[{
            Action="sts:AssumeRole"
            Effect="Allow"
            Principal={
                Service="lambda.amazonaws.com"
            }
        }]
    })
}

resource "aws_iam_role_policy_attachment" "lambdapolicy"{
    role=aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"

}

resource "aws_lambda_function" "my_lambda"{
    function_name = "lambda_function"
    role = aws_iam_role.lambda_role.arn
    handler="lambda_function.lambda_handler"
    runtime="python3.12"
    timeout=900
    memory_size=128
    filename="lambda_function.zip"
    source_code_hash = filebase64sha256("lambda_function.zip")
}

resource "aws_cloudwatch_event_rule" "my_event_rule"{
    name="my_event_rule"
    description="Trigger Lambda function every 5 minutes"
    schedule_expression="rate(5 minutes)"
}

resource "aws_cloudwatch_event_target" "my_event_target"{
    rule=aws_cloudwatch_event_rule.my_event_rule.name
    arn=aws_lambda_function.my_lambda.arn
}

resource "aws_lambda_permission" "allow_cloudwatch"{
    statement_id="AllowExecutionFromCloudWatch"
    action="lambda:InvokeFunction"
    function_name=aws_lambda_function.my_lambda.function_name
    principal="events.amazonaws.com"
    source_arn=aws_cloudwatch_event_rule.my_event_rule.arn
}