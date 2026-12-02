# 01 — Cloud Computing Fundamentals

**Platform:** AWS Skill Builder — SimuLearn
**Learning Path:** Generative AI Architect
**Level:** Fundamental
**Estimated Duration:** 1 hour
**Status:** Completed

## Overview

This hands-on exercise explores cloud computing fundamentals through a simulated customer consultation and a guided AWS implementation.

The objective was to improve the reliability and scalability of a beach wave conditions website by migrating its static content to Amazon S3.

## Business Scenario

A city's beach wave conditions website experiences slowdowns and outages during periods of high traffic, particularly on hot weekends and before storms.

Residents, surfers, and lifeguards depend on this information for safety-related decisions.

The existing infrastructure relies on a single web server that cannot efficiently handle traffic spikes.

Previous attempts to increase server memory and schedule nightly reboots did not solve the problem.

## Customer Requirements

During the simulated consultation, the customer identified these requirements:

- Reliable website delivery during traffic spikes.
- Scalable storage for small static files.
- Storage for daily wave prediction files.
- Hosting for HTML, JavaScript, and CSS.
- Integration with the city's existing web portal.

## Customer Discovery and Solution Design

**Customer:** Jack Mayers — City Mayor

A simulated technical consultation was conducted in English through the AWS SimuLearn AI-powered customer interaction.

The discussion focused on identifying infrastructure limitations, understanding business requirements, and recommending an appropriate AWS service.

### Proposed Solution

**Amazon Simple Storage Service (Amazon S3)** was recommended for storing static website assets and hosting the website.

The customer accepted the recommendation.

### Service Selection Rationale

Amazon S3 provides scalable object storage and supports static website hosting.

It is suitable for this scenario because it can store:

- HTML website files.
- JavaScript and CSS assets.
- Daily wave prediction files.

Using managed object storage eliminates the need to maintain a traditional web server for delivering static website content.

## AWS Services

| Service | Purpose | Status |
|---|---|---|
| Amazon S3 | Object storage and static website hosting | Implemented |

## Architecture and Evidence

### Initial Architecture

Initial architecture diagram presented during the solution design stage.

![Initial architecture](images/01-initial-architecture.png)

### Proposed Amazon S3 Architecture

Architecture diagram showing Amazon S3 as the selected solution.

![Amazon S3 architecture](images/02-s3-solution-architecture.png)

### Amazon S3 Bucket

Screenshot documenting the S3 bucket and uploaded objects during the practical laboratory.

![Amazon S3 bucket objects](images/03-s3-bucket-objects.png)

## Implementation

The solution was implemented in the guided AWS SimuLearn laboratory environment.

### 1. Amazon S3 Bucket

Used the provided S3 bucket to store the static website files and supporting resources.

### 2. Bucket Policy Review

Reviewed the S3 bucket policy as part of the laboratory's access protection requirements.

### 3. Static Website Hosting

Enabled static website hosting on the S3 bucket.

### 4. Object Rename

Renamed the website's original `index.html` object to `waves.html`, following the DIY laboratory instructions.

## Validation

**Result: Successful**

The AWS SimuLearn validation server successfully confirmed the presence of `waves.html` in the designated website bucket.

| Validation | Result |
|---|---|
| S3 bucket identified | Passed |
| Static website hosting exercise | Completed |
| Object renamed to waves.html | Passed |
| SimuLearn validation | Successful |

## Security Considerations

- Reviewed the bucket policy to understand access permissions.
- Bucket permissions should follow the principle of least privilege.
- Public access should be limited to the content and operations required by the application.
- Production deployments should consider HTTPS delivery and an appropriate content delivery architecture.

**Note:** The implementation documented here was performed in the guided SimuLearn environment. It does not represent a separately deployed production website.

## Lessons Learned

- Identifying scalability limitations in traditional web hosting.
- Understanding Amazon S3 object storage and buckets.
- Using Amazon S3 for static website hosting.
- Reviewing bucket policies and access permissions.
- Managing website objects through the AWS Management Console.
- Performing practical validation of an AWS solution.
- Communicating technical recommendations in English through a simulated customer consultation.

## References

- [AWS Skill Builder — Cloud Computing Fundamentals](https://skillbuilder.aws/learn/JUV48NHGQY/aws-simulearn-fundamentos-da-computao-em-nuvem/2SKVA7P74K)
- [Amazon S3 Documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html)
- [Hosting a Static Website Using Amazon S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
