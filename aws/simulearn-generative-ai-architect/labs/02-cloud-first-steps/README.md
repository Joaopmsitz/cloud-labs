# 02 — Cloud First Steps

**Platform:** AWS Skill Builder — SimuLearn
**Learning Path:** Generative AI Architect
**Level:** Fundamental
**Estimated Duration:** 1 hour
**AWS Region:** US East (N. Virginia) — `us-east-1`
**Status:** Completed

## Overview

This hands-on exercise explores compute infrastructure, block storage, and high availability using Amazon EC2 and Amazon EBS.

The objective was to migrate an island stabilization system from on-premises infrastructure to AWS and improve its reliability by deploying computational resources across separate Availability Zones.

## Business Scenario

The island stabilization system relies on on-premises infrastructure with single points of failure.

The customer requires reliable computational capacity and resilient block storage to reduce infrastructure failure risks.

## Customer Requirements

The simulated consultation identified two primary requirements:

- Reliable and scalable block storage for computational modules.
- On-demand virtual machines with flexible compute capacity and reduced hardware maintenance.

## Customer Discovery and Solution Design

**Customer:** Zap Gigabyte — Cloud Infrastructure Manager

The customer consultation was conducted in English through the AWS SimuLearn AI-powered interaction.

### AWS Services Recommended

| Service | Business Requirement | Solution |
|---|---|---|
| Amazon EC2 | Flexible computational capacity | On-demand virtual machines |
| Amazon EBS | Reliable block storage | Persistent, high-performance storage for EC2 |

### Service Selection Rationale

**Amazon EC2**

Provides virtual compute capacity without requiring upfront investment in physical servers. Instance capacity can be adjusted according to application requirements.

**Amazon EBS**

Provides persistent block storage optimized for EC2 workloads. EBS volumes are replicated within their Availability Zone to protect against failures of individual hardware components.

## AWS Architecture

| Component | Configuration |
|---|---|
| AWS Region | us-east-1 |
| Region name | US East (N. Virginia) |
| Availability Zone A | us-east-1a |
| Availability Zone B | us-east-1b |
| Instance A | t3.micro |
| Instance B | t3.micro |
| Storage service | Amazon EBS |

### Initial Architecture

Initial solution diagram presented during the SimuLearn architecture stage.

![Initial architecture](images/01-initial-architecture.png)

### EC2 and EBS Architecture

Architecture diagram showing the computational modules and Amazon EBS.

![EC2 and EBS architecture](images/02-ec2-ebs-architecture.png)

## Implementation

### 1. Amazon EC2 Instance Deployment

Launched an EC2 instance in the US East (N. Virginia) Region.

The instance used the `t3.micro` type.

### 2. User Data Configuration

Configured an EC2 User Data script to automate the instance initialization process.

The script performed the following operations:

- Updated system packages.
- Installed Apache HTTP Server (`httpd`).
- Installed Git.
- Requested an IMDSv2 session token.
- Retrieved EC2 instance metadata.
- Generated an HTML status page.
- Started the Apache web server.

The generated page displayed the instance ID, instance type, and Availability Zone.

See the [`user-data.sh`](user-data.sh) file.

### 3. Second EC2 Instance

The DIY exercise required deploying a second EC2 instance in a different Availability Zone within the same Region.

Both instances used the same instance type and initialization approach.

## Instance Information

| Property | EC2 Instance A | EC2 Instance B |
|---|---|---|
| Instance ID | i-0eedc4801e9f1672a | i-00e97c56f91b42ee9 |
| Instance Type | t3.micro | t3.micro |
| Availability Zone | us-east-1a | us-east-1b |
| Region | us-east-1 | us-east-1 |

### EC2 Instance A — Availability Zone A

The generated web page displayed the metadata of the first instance.

![EC2 Instance A](images/03-ec2-instance-a-us-east-1a.png)

### EC2 Instance B — Availability Zone B

The second instance was deployed in a different Availability Zone and displayed its own metadata.

![EC2 Instance B](images/04-ec2-instance-b-us-east-1b.png)

## Validation

**Result: Successful**

The AWS SimuLearn validation server confirmed that two EC2 instances were deployed in separate Availability Zones.

| Validation Requirement | Result |
|---|---|
| Launch first EC2 instance | Completed |
| Configure EC2 User Data | Completed |
| Display instance metadata in browser | Completed |
| Deploy second EC2 instance | Completed |
| Use separate Availability Zones | Passed |
| SimuLearn DIY validation | Successful |

## Security Considerations

- IMDSv2 was used for instance metadata retrieval through session tokens.
- User Data scripts execute with elevated privileges and should not contain passwords, access keys, or other sensitive information.
- Security groups should permit only the network traffic required by the application.
- Administrative access should be restricted to authorized sources.
- Production architectures should consider load balancing, automated recovery, and monitoring.

## Availability and Architecture Considerations

Deploying EC2 instances across separate Availability Zones provides compute redundancy against certain infrastructure failures.

Amazon EBS volumes are Availability Zone-specific under standard configurations. Their automatic replication within an Availability Zone does not imply cross-AZ replication or automatic synchronization between the two EC2 instances.

A production architecture may require additional services and mechanisms for traffic distribution, application failover, and data replication.

## Lessons Learned

- Understanding AWS Regions and Availability Zones.
- Deploying virtual machines with Amazon EC2.
- Understanding persistent block storage with Amazon EBS.
- Automating instance initialization through EC2 User Data.
- Retrieving instance metadata using IMDSv2.
- Generating dynamic web content using instance metadata.
- Improving infrastructure availability through multi-AZ deployment.
- Communicating infrastructure recommendations in English.

## References

- [Amazon EC2 Documentation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)
- [EC2 User Data](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/user-data.html)
- [EC2 Instance Metadata and IMDSv2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-service.html)
- [AWS Regions and Availability Zones](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html)
- [Amazon EBS Documentation](https://docs.aws.amazon.com/ebs/latest/userguide/what-is-ebs.html)
