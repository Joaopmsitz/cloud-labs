# 01 — Cloud Computing Fundamentals

**Platform:** AWS Skill Builder — SimuLearn
**Learning Path:** Generative AI Architect
**Level:** Fundamental
**Estimated Duration:** 1 hour
**Status:** In Progress

## Overview

This hands-on exercise explores cloud computing fundamentals through a simulated customer consultation and a guided AWS implementation.

The challenge focuses on improving the reliability and scalability of a beach wave conditions website.

## Business Scenario

A city's beach wave conditions website experiences slowdowns and outages during periods of high traffic, especially on hot weekends and before storms.

Residents, surfers, and lifeguards depend on this information to make safety-related decisions.

The existing solution relies on a single web server that struggles to handle traffic spikes. Increasing server memory and scheduling nightly reboots have not resolved the problem.

## Customer Requirements

During the simulated consultation, the customer identified the following requirements:

- Reliable website delivery during traffic spikes.
- Scalable storage and delivery of small static files.
- Storage for daily wave prediction files.
- Hosting for HTML, JavaScript, and CSS files.
- Integration with the city's existing web portal.

## Customer Discovery and Solution Design

**Customer:** Jack Mayers — City Mayor

A simulated technical consultation was conducted in English through the AWS SimuLearn AI-powered customer interaction.

The conversation focused on understanding the existing infrastructure limitations, identifying business requirements, and recommending an appropriate AWS service.

### Proposed Solution

**Amazon Simple Storage Service (Amazon S3)** was recommended for storing the website's static assets and hosting the static website.

The customer accepted the recommendation.

### Service Selection Rationale

Amazon S3 provides object storage and supports static website hosting.

It is suitable for this scenario because it can store:

- HTML website files.
- JavaScript and CSS assets.
- Daily wave prediction files.

Its managed storage architecture removes the need to maintain a traditional web server for delivering static website content.

## AWS Services

| Service | Purpose | Status |
|---|---|---|
| Amazon S3 | Object storage and static website hosting | Selected |

## Architecture

The following screenshots document the solution design stage in AWS SimuLearn.

### Initial Architecture View

Initial architecture diagram displayed during the simulated solution design.

![Initial architecture](images/01-initial-architecture.png)

### Architecture with Amazon S3

Architecture diagram showing Amazon S3 as the selected service.

![Amazon S3 solution architecture](images/02-s3-solution-architecture.png)

## Implementation

Pending.

The proposed solution will be implemented in the AWS Management Console through the guided SimuLearn laboratory.

## Validation

Pending implementation and testing.

## Security Considerations

Security configurations will be reviewed during implementation.

Additional production considerations include access control, HTTPS delivery, and protection of stored website assets.

## Lessons Learned

To be documented after completing the practical implementation.

## References

- [AWS Skill Builder — Cloud Computing Fundamentals](https://skillbuilder.aws/learn/JUV48NHGQY/aws-simulearn-fundamentos-da-computao-em-nuvem/2SKVA7P74K)
- [Amazon S3 Documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html)
- [Hosting a static website using Amazon S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
