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

Residents, surfers, and lifeguards rely on this information for safety-related decisions.

The existing solution depends on a single web server that struggles to handle traffic spikes. Previous attempts to increase server memory and schedule nightly reboots did not resolve the problem.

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

The conversation focused on identifying infrastructure limitations, understanding business requirements, and recommending an appropriate AWS service.

### Recommended AWS Service

| Service | Business Requirement | Purpose |
|---|---|---|
| Amazon S3 | Reliable storage and website hosting | Object storage and static website hosting |

### Service Selection Rationale

Amazon Simple Storage Service (Amazon S3) provides object storage and supports static website hosting.

It is suitable for this scenario because it can store:

- HTML website files.
- JavaScript and CSS assets.
- Daily wave prediction files.

Using managed object storage eliminates the need to maintain a traditional web server for delivering static website content.

## AWS Architecture

| Component | Purpose |
|---|---|
| Amazon S3 bucket | Stores website objects and static assets |
| Static website hosting | Serves the website content |
| Bucket policy | Defines access permissions |
| HTML, JavaScript and CSS | Website content and supporting resources |
| waves.html | Configured website document used in the DIY exercise |

### 1. Initial Architecture

Initial architecture diagram presented during the SimuLearn solution design stage.

![Initial architecture](images/01-initial-architecture.png)

### 2. Amazon S3 Solution Architecture

Architecture diagram showing Amazon S3 as the selected service for static website hosting.

![Amazon S3 architecture](images/02-s3-solution-architecture.png)

## Implementation

### 1. Amazon S3 Bucket

Used the provided Amazon S3 bucket to store the static website files and supporting resources.

### 2. Bucket Policy Review

Reviewed the S3 bucket policy as part of the laboratory's access protection requirements.

The exercise introduced how bucket policies use JSON to define who can access a bucket and which operations are permitted.

### 3. Static Website Hosting

Enabled static website hosting on the S3 bucket.

This configuration allows Amazon S3 to serve website content through its static website endpoint.

### 4. Object Rename

Renamed the original `index.html` object to `waves.html`, following the DIY laboratory instructions.

The website configuration was adjusted as required by the exercise.

### 5. Uploaded S3 Objects

The screenshot below documents the bucket and its uploaded objects during the practical implementation.

![Amazon S3 bucket objects](images/03-s3-bucket-objects.png)

## Validation

**Result: Successful**

The AWS SimuLearn validation server successfully confirmed the presence of `waves.html` in the designated website bucket.

| Validation Requirement | Result |
|---|---|
| Identify the designated S3 bucket | Completed |
| Review bucket policy | Completed |
| Enable static website hosting | Completed |
| Rename index.html to waves.html | Passed |
| SimuLearn validation | Successful |

## Security Considerations

- Reviewed the S3 bucket policy to understand access permissions.
- Bucket permissions should follow the principle of least privilege.
- Public access should be limited to the content and operations required by the application.
- Publicly accessible website content should not expose confidential information.
- Production deployments should consider HTTPS delivery through Amazon CloudFront with an appropriate origin access configuration.

**Production consideration:** The S3 static website endpoint supports HTTP rather than HTTPS. CloudFront can provide HTTPS delivery and additional control over access to the origin.

## Availability and Architecture Considerations

Amazon S3 provides managed object storage without requiring the customer to maintain a traditional web server for static content delivery.

This removes the single-server hosting dependency described in the original business scenario.

A production architecture may additionally use Amazon CloudFront for content delivery, HTTPS, and improved content distribution.

These additional services are architectural considerations and were not part of the implemented SimuLearn exercise.

## Lessons Learned

- Understanding fundamental cloud computing concepts.
- Using Amazon S3 for object storage.
- Configuring static website hosting.
- Understanding S3 buckets and objects.
- Reviewing bucket policies and JSON permissions.
- Managing website objects through the AWS Management Console.
- Validating an AWS solution against defined requirements.
- Communicating technical recommendations in English.

## References

- [AWS Skill Builder — Cloud Computing Fundamentals](https://skillbuilder.aws/learn/JUV48NHGQY/aws-simulearn-fundamentos-da-computao-em-nuvem/2SKVA7P74K)
- [Amazon S3 Documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html)
- [Hosting a Static Website Using Amazon S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
- [Amazon CloudFront Documentation](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/Introduction.html)
