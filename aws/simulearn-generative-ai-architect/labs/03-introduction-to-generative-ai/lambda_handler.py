import json
import logging
import os

import boto3

# Set up logging
logger = logging.getLogger()
logger.setLevel(logging.INFO)

# Amazon Bedrock runtime client
bedrock_runtime = boto3.client("bedrock-runtime")

# Default model supplied by the lab
DEFAULT_MODEL_ID = "us.amazon.nova-pro-v1:0"

# CORS headers for the sample browser application
CORS_HEADERS = {
    "Access-Control-Allow-Headers": "Content-Type",
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Methods": "OPTIONS,POST",
}


def _response(payload):
    return {
        "statusCode": 200,
        "headers": CORS_HEADERS,
        "body": json.dumps(payload),
    }


def lambda_handler(event, context):
    # Log incoming event
    logger.info("Event: %s", json.dumps(event))

    raw_body = event.get("body") or "{}"

    if isinstance(raw_body, str):
        try:
            body = json.loads(raw_body)
        except json.JSONDecodeError:
            body = {"inputs": raw_body}
    else:
        body = raw_body

    prompt = (body.get("inputs") or "").strip()
    parameters = body.get("parameters") or {}
    max_tokens = int(parameters.get("max_new_tokens", 512))

    # Environment variable overrides the default model
    model_id = os.environ.get(
        "BEDROCK_MODEL_ID",
        DEFAULT_MODEL_ID
    )

    logger.info("Invoking Amazon Bedrock model: %s", model_id)

    try:
        result = bedrock_runtime.converse(
            modelId=model_id,
            messages=[
                {
                    "role": "user",
                    "content": [{"text": prompt}]
                }
            ],
            inferenceConfig={
                "maxTokens": max_tokens,
                "temperature": 0.5
            },
        )

        content = result["output"]["message"]["content"]

        generated_text = "".join(
            part["text"]
            for part in content
            if "text" in part
        ).strip()

    except Exception as error:
        logger.exception("Amazon Bedrock invocation failed")
        generated_text = f"Error generating a response: {error}"

    return _response([
        {"generated_text": generated_text}
    ])