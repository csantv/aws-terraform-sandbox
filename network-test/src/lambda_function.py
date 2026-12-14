import urllib.request
import boto3


def lambda_handler(event, context):
    results = {}

    try:
        with urllib.request.urlopen(
                "https://checkip.amazonaws.com",
                timeout=5
        ) as response:
            results["public_ip"] = response.read().decode().strip()
    except Exception as e:
        results["public_ip"] = str(e)

    config = boto3.session.Config(
        connect_timeout=3,
        read_timeout=3,
        retries={"total_max_attempts": 1}
    )

    try:
        s3 = boto3.client("s3", config=config)
        s3.list_buckets()
        results["s3"] = "OK"
    except Exception as e:
        results["s3"] = str(e)

    try:
        dynamodb = boto3.client("dynamodb", config=config)
        dynamodb.list_tables()
        results["dynamodb"] = "OK"
    except Exception as e:
        results["dynamodb"] = str(e)

    return results