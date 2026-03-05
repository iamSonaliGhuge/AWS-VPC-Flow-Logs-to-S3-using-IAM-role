# AWS-VPC-Flow-Logs-to-S3-using-IAM-role

### AWS Network Traffic Logging using VPC Flow Logs
### Introduction

This project focuses on capturing and storing network traffic information from an AWS Virtual Private Cloud (VPC). AWS provides a feature called VPC Flow Logs that records metadata about IP traffic going to and from network interfaces within the VPC.

In this setup, the traffic generated from an EC2 instance is monitored using VPC Flow Logs and the logs are automatically stored inside an Amazon S3 bucket. These logs help administrators analyze network communication and detect unusual traffic patterns.

### System Architecture

The solution consists of multiple AWS services working together to monitor and store network traffic data.

![](/img/aritecture.png)

### Workflow

1. An EC2 instance inside the VPC generates network traffic.

2. The VPC captures traffic metadata using VPC Flow Logs.

3. AWS uses an IAM role to authorize log delivery.

4. Flow logs are exported to an Amazon S3 bucket.

5. The logs are stored in compressed format and can later be analyzed.

![](./img/role.png)
### Components Used
    1. Amazon VPC

    Provides an isolated virtual network where AWS resources are deployed.

    2. Amazon EC2

    A compute instance used to generate network traffic inside the VPC.

    3. VPC Flow Logs

    Captures details about network communication between resources.

    4. Amazon S3

    Acts as a storage service to store the generated log files.

    5. AWS IAM

    Ensures secure permission management for log delivery.

### Implementation Process

### Step 1: Create an S3 Bucket

    A dedicated S3 bucket is created to store the generated flow logs.

    Example bucket name:

    aws-vpc-network-logs

    Recommended configuration:

- Public access blocked

- Server-side encryption enabled

### Step 2: Set Bucket Permissions

    The VPC Flow Logs service requires permission to write logs to the bucket.

    Example policy configuration:

    {
    "Version": "2012-10-17",
     "Statement": [
     {
       "Effect": "Allow",
       "Principal": {
        "Service": "vpc-flow-logs.amazonaws.com"
      },
       "Action": "s3:PutObject",
       "Resource": "arn:aws:s3:::aws-vpc-network-logs/*"
  }
 ]
}

![](./img/s3%20bucket.png)

### Step 3: Configure IAM Role

    Create a role that allows VPC Flow Logs to deliver logs to Amazon S3.

    Trusted service:

    vpc-flow-logs.amazonaws.com

    Attach necessary permissions for S3 log delivery.

![](./img/IAM%20policy.png)

### Step 4: Activate VPC Flow Logs

    Go to the VPC dashboard and enable flow logs for the selected VPC.

- Example configuration:

- Resource Type: VPC

- Traffic Type: All

- Destination: Amazon S3

- Log Format: Default

- Aggregation Interval: 10 minutes  

![](./img/vpc.jpeg)

### Step 5: Launch an EC2 Instance

    Deploy a lightweight EC2 instance to simulate network communication.

    Example configuration:

    Instance Type: t2.micro
    Region: ap-south-1

### Step 6: Simulate Network Activity

     After connecting to the EC2 instance, generate network traffic.

     Example command:

     ping google.com

     This activity triggers network traffic which is recorded by VPC Flow Logs. 

 ![](/img/traffic.png)    

### Log Storage Structure

    The logs are automatically stored in Amazon S3 using a structured folder hierarchy.

    Example structure:

    S3 Bucket
     └ AWSLogs
     └ Account-ID
         └ vpcflowlogs
             └ Region
                 └ Year
                     └ Month
                         └ Day
                             └ Log Files

Each file is compressed in .log.gz format. 

![](./img/logs.jpeg)

### Sample Log Record

   Example of a VPC Flow Log entry:

    2 123456789012 eni-abcd1234 172.31.15.22 8.8.8.8 443 50000 6 8 620 ACCEPT OK

    This record provides information about:

- Source and destination IP addresses

- Network ports

- Protocol used

- Amount of data transferred

- Whether the traffic was allowed or rejected

### Benefits of This Setup

This architecture helps organizations:

- Monitor network communication

- Detect unauthorized traffic

- Troubleshoot connectivity issues

- Maintain security audit logs

### Learning Outcomes

Through this project, the following AWS skills were practiced:

- Working with AWS VPC networking

- Configuring VPC Flow Logs

- Managing IAM roles and permissions

- Storing and managing logs in Amazon S3

- Understanding AWS network monitoring

### Summary

This project demonstrates how AWS services can be combined to build a simple yet effective network traffic monitoring solution. By storing VPC Flow Logs in Amazon S3, organizations can maintain historical records of network activity and use them for security analysis or operational troubleshooting.

### Author
Sonali Ghuge

DevOps & Cloud Enthusiast

Email sonalighuge98@gmail.com

GitHub https://github.com/iamSonaliGhuge

LinkedIn https://www.linkedin.com/in/sonali-ghuge-b6635131b
