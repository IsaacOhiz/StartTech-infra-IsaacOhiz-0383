#!/bin/bash

# Update system
yum update -y

# Install Docker
amazon-linux-extras install docker -y
service docker start
usermod -a -G docker ec2-user

# Install CloudWatch agent
yum install -y amazon-cloudwatch-agent

# Start application
docker run -d \
  -p 8080:8080 \
  --name backend \
  --restart always \
  -e PORT=8080 \
  -e ENVIRONMENT=${environment} \
  -e REGION=${region} \
  public.ecr.aws/docker/library/nginx:alpine