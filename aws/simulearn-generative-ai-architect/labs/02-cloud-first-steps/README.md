# 02 — Cloud First Steps

**Platform:** AWS Skill Builder — SimuLearn  
**Learning Path:** Generative AI Architect  
**Level:** Fundamental  
**Estimated Duration:** 1 hour  
**AWS Region:** US East (N. Virginia) — `us-east-1`  
**Status:** Completed

## Overview

This hands-on exercise explores compute infrastructure, block storage, instance initialization, and availability using Amazon EC2 and Amazon EBS.

The objective was to improve the reliability of an island stabilization system by migrating its computational modules to AWS and deploying instances across separate Availability Zones.

## Business Scenario

The island stabilization system relies on on-premises infrastructure with single points of failure.

The customer requires reliable computational capacity and resilient block storage to reduce infrastructure failure risks.

## Customer Requirements

The simulated consultation identified two primary requirements:

- Reliable and scalable block storage for computational modules.
- On-demand virtual machines with flexible compute capacity and reduced hardware maintenance.

## Customer Discovery and Solution Design

**Customer:** Zap Gigabyte — Cloud Infrastructure Manager

The simulated technical consultation was conducted in English.

### Recommended AWS Services

| Service | Requirement | Purpose |
|---|---|---|
| Amazon EC2 | Flexible compute capacity | On-demand virtual machines |
| Amazon EBS | Reliable block storage | Persistent storage for EC2 workloads |

### Service Selection Rationale

**Amazon EC2**

Provides virtual compute capacity without requiring upfront investment in physical servers. Instance capacity can be adjusted according to application requirements.

**Amazon EBS**

Provides persistent block storage optimized for EC2 workloads. Standard EBS volumes are replicated within their Availability Zone.

## AWS Architecture

| Component | Configuration |
|---|---|
| AWS Region | us-east-1 |
| Region name | US East (N. Virginia) |
| Availability Zone A | us-east-1a |
| Availability Zone B | us-east-1b |
| EC2 Instance A | t3.micro |
| EC2 Instance B | t3.micro |
| Storage service | Amazon EBS |

### 1. Initial Architecture

Initial solution diagram presented during the SimuLearn architecture stage.

![Initial architecture](images/01-initial-architecture.png)

### 2. EC2 and EBS Architecture

Complete architecture diagram showing the computational modules and EBS volumes across the two Availability Zones.

![EC2 and EBS architecture](images/02-ec2-ebs-architecture.png)

## Implementation

### 1. First EC2 Instance

Launched an EC2 instance in the US East (N. Virginia) Region.

The instance used the `t3.micro` type.

### 2. User Data Configuration

Configured an EC2 User Data script to automate instance initialization.

The script performed the following operations:

- Updated system packages.
- Installed Apache HTTP Server (`httpd`).
- Installed Git.
- Requested an IMDSv2 session token.
- Retrieved EC2 instance metadata.
- Generated an HTML status page.
- Started the Apache web server.

The generated page displayed the instance ID, instance type, and Availability Zone.

See [`user-data.sh`](user-data.sh).

### 3. Second EC2 Instance

The DIY exercise required deploying a second EC2 instance in a different Availability Zone within the same Region.

Both instances used the `t3.micro` instance type and were configured to display their own metadata through a web page.

## Instance Information

| Property | EC2 Instance A | EC2 Instance B |
|---|---|---|
| Instance ID | i-0eedc4801e9f1672a | i-00e97c56f91b42ee9 |
| Instance Type | t3.micro | t3.micro |
| Availability Zone | us-east-1a | us-east-1b |
| Region | us-east-1 | us-east-1 |

### 4. EC2 Instance A — us-east-1a

The generated web page displayed the metadata of the first instance.

![EC2 Instance A](images/03-ec2-instance-a-us-east-1a.png)

### 5. EC2 Instance B — us-east-1b

The second instance was deployed in a different Availability Zone and displayed its own metadata.

![EC2 Instance B](images/04-ec2-instance-b-us-east-1b.png)

### 6. Completed Solution Overview

Final AWS SimuLearn architecture and completion overview showing the two computational modules and their respective EBS volumes.

![Completed solution overview](images/05-completed-solution-overview.png)

## Validation

**Result: Successful**

The AWS SimuLearn validation server confirmed that two EC2 instances were deployed in separate Availability Zones.

| Validation Requirement | Result |
|---|---|
| Launch first EC2 instance | Completed |
| Configure EC2 User Data | Completed |
| Display instance metadata in browser | Completed |
| Launch second EC2 instance | Completed |
| Deploy instances in separate AZs | Passed |
| DIY validation | Successful |

## Security Considerations

- IMDSv2 was used for instance metadata retrieval through session tokens.
- User Data scripts execute with elevated privileges and should not contain passwords, access keys, or other sensitive information.
- Security groups should permit only traffic required by the application.
- Administrative access should be restricted to authorized sources.
- Production architectures should consider load balancing, automated recovery, monitoring, and data replication.

## Availability Considerations

Deploying EC2 instances across separate Availability Zones provides compute redundancy against certain infrastructure failures.

Standard EBS volumes are Availability Zone-specific. Their automatic replication within an Availability Zone does not imply cross-AZ replication or automatic synchronization between the two EC2 instances.

The exercise demonstrates multi-AZ compute deployment, but does not independently establish application-level failover, load balancing, or automatic data synchronization.

## Lessons Learned

- Understanding AWS Regions and Availability Zones.
- Deploying virtual machines with Amazon EC2.
- Understanding persistent block storage with Amazon EBS.
- Automating instance initialization through EC2 User Data.
- Retrieving instance metadata using IMDSv2.
- Generating dynamic web content using instance metadata.
- Improving infrastructure availability through multi-AZ deployment.
- Communicating technical recommendations in English.

## References

- [Amazon EC2 Documentation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)
- [EC2 User Data](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/user-data.html)
- [EC2 Instance Metadata and IMDSv2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-service.html)
- [AWS Regions and Availability Zones](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html)
- [Amazon EBS Documentation](https://docs.aws.amazon.com/ebs/latest/userguide/what-is-ebs.html)
