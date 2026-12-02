# 03 — Introduction to Generative AI

**Platform:** AWS Skill Builder — SimuLearn  
**Learning Path:** Generative AI Architect  
**Level:** Fundamental  
**Estimated Duration:** 1 hour  
**Status:** Completed

## Overview

This hands-on exercise explores a serverless generative AI architecture using Amazon Bedrock, AWS Lambda, Amazon API Gateway, Amazon S3, and Amazon CloudFront.

The objective was to build a scalable solution for automated content generation while integrating foundation models with a web application.

## Business Scenario

A city media company wants to accelerate content production using generative AI.

The organization needs a secure, scalable, cloud-based architecture that supports Python and Node.js applications without managing traditional servers.

## Customer Requirements

The simulated consultation identified the following requirements:

- Generate content using foundation models.
- Execute application code without managing servers.
- Expose content generation functionality through a secure API.
- Support authentication, authorization, and application integration.
- Store generated content and static web assets.
- Deliver application content to users worldwide with low latency.

## Customer Discovery and Solution Design

**Customer:** Nikhil Jayashankar — CEO

The technical consultation was conducted in English through the AWS SimuLearn AI-powered customer interaction.

### Recommended AWS Services

| Service | Purpose |
|---|---|
| Amazon Bedrock | Access foundation models and generate content |
| AWS Lambda | Execute serverless application logic |
| Amazon API Gateway | Expose and manage application APIs |
| Amazon S3 | Store generated content and static website assets |
| Amazon CloudFront | Distribute application content globally |
| Amazon SageMaker Studio | Provide a notebook environment for model interaction |

### Service Selection Rationale

**Amazon Bedrock**

Provides access to foundation models through a unified API, without requiring management of model-serving infrastructure.

**AWS Lambda**

Executes Python or Node.js code on demand and integrates with Amazon Bedrock.

**Amazon API Gateway**

Provides an API entry point for applications and clients, supporting access control and integration with other AWS services.

**Amazon S3**

Provides object storage for generated content, application assets, and supporting files.

**Amazon CloudFront**

Acts as a content delivery network, improving the delivery of static application content to geographically distributed users.

**Amazon SageMaker Studio**

Provides a notebook environment used to invoke foundation models directly through the Amazon Bedrock Converse API.

## AWS Architecture

### Application Workflow

1. Users access the sample web application.
2. Amazon S3 stores the static web application.
3. Amazon CloudFront delivers the application content.
4. The web application sends HTTP POST requests to Amazon API Gateway.
5. API Gateway invokes the AWS Lambda function.
6. Lambda sends the prompt to Amazon Bedrock through the Converse API.
7. Amazon Bedrock generates a response using the configured foundation model.
8. Lambda returns the generated text to the API Gateway and application.

The SageMaker Studio notebook also demonstrates direct model invocation through the Converse API.

### 1. Initial Architecture

Initial architecture diagram presented during the SimuLearn solution design stage.

![Initial architecture](images/01-initial-architecture.png)

### 2. Complete Architecture

Complete solution diagram showing the integration between Amazon S3, CloudFront, API Gateway, Lambda, Bedrock, and SageMaker Studio.

![Complete architecture](images/02-complete-architecture.png)

## Implementation

### 1. Amazon Bedrock and Converse API

Used the Amazon Bedrock Converse API to interact with a foundation model.

The guided exercise included direct model invocation from a SageMaker Studio notebook.

### 2. AWS Lambda

Reviewed the provided Lambda function written in Python using Boto3.

The function:

- Receives application requests.
- Extracts the user prompt and inference parameters.
- Retrieves the configured model ID.
- Calls Amazon Bedrock using the Converse API.
- Extracts the generated text.
- Returns the response to the application.

See [`lambda_handler.py`](lambda_handler.py).

### 3. Amazon API Gateway

Integrated the sample application with the Lambda function through API Gateway.

The API receives HTTP POST requests and forwards them for content generation.

### 4. Amazon S3 and CloudFront

The sample web application uses Amazon S3 for static content storage and Amazon CloudFront for content delivery.

### 5. Foundation Model Configuration

The initial Lambda implementation included the following default model:

`us.amazon.nova-pro-v1:0`

The DIY exercise required changing the `BEDROCK_MODEL_ID` environment variable in the Lambda configuration.

**Final configuration:**

| Environment Variable | Value |
|---|---|
| BEDROCK_MODEL_ID | us.amazon.nova-lite-v1:0 |

The application code remained unchanged. The environment variable overrides the default model ID and determines which foundation model Lambda invokes.

### 6. Sample Application Testing

Tested the sample application after changing the configured foundation model.

The application successfully generated content using the new model configuration.

## Validation

**Result: Successful**

The AWS SimuLearn validation confirmed that the Lambda function was configured to use the required Amazon Bedrock model.

| Validation Requirement | Result |
|---|---|
| Access a foundation model through Converse API | Completed |
| Review the Lambda implementation | Completed |
| Integrate the application through API Gateway | Completed |
| Configure BEDROCK_MODEL_ID | Passed |
| Set the required Nova Lite model ID | Passed |
| Test the sample application | Completed |
| SimuLearn DIY validation | Successful |

### 7. Completed Solution Overview

Final architecture and completion evidence from AWS SimuLearn.

![Completed solution overview](images/03-completed-solution-overview.png)

## Security Considerations

- Lambda execution roles should follow the principle of least privilege.
- Permissions to invoke Amazon Bedrock models should be explicitly controlled.
- API authentication and authorization should be configured according to application requirements.
- The sample Lambda CORS configuration uses a wildcard origin. Production applications should restrict allowed origins.
- Sensitive information should not be stored in source code or exposed through application responses.
- Application logs should avoid recording sensitive prompts or confidential information unnecessarily.

## Scalability and Architecture Considerations

The architecture separates the web application, API layer, compute layer, and foundation model integration.

AWS Lambda provides serverless execution, while API Gateway exposes the application functionality.

Amazon CloudFront improves content delivery, and Amazon Bedrock provides managed access to foundation models.

These services support a modular architecture that can evolve as application requirements change.

## Lessons Learned

- Understanding foundation models and Amazon Bedrock.
- Invoking models using the Converse API.
- Integrating Python applications with Amazon Bedrock using Boto3.
- Configuring Lambda environment variables.
- Connecting API Gateway to Lambda.
- Understanding serverless application architectures.
- Using S3 and CloudFront for static application delivery.
- Changing foundation models without rewriting application logic.
- Considering API security, IAM permissions, and CORS configuration.

## References

- [Amazon Bedrock Documentation](https://docs.aws.amazon.com/bedrock/)
- [Amazon Bedrock Converse API](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference.html)
- [AWS Lambda Documentation](https://docs.aws.amazon.com/lambda/latest/dg/welcome.html)
- [Amazon API Gateway Documentation](https://docs.aws.amazon.com/apigateway/latest/developerguide/welcome.html)
- [Amazon S3 Documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html)
- [Amazon CloudFront Documentation](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/Introduction.html)
- [Amazon SageMaker Studio](https://docs.aws.amazon.com/sagemaker/latest/dg/studio.html)