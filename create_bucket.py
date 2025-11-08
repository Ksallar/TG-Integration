import boto3
from botocore.exceptions import ClientError
import random
import string

def unique_name(prefix="boto3-demo"):
    return f"{prefix}-{''.join(random.choices(string.ascii_lowercase + string.digits, k=6))}"

s3 = boto3.client('s3')
bucket_name = unique_name()

try:
    region = boto3.session.Session().region_name
    s3.create_bucket(
        Bucket=bucket_name,
        CreateBucketConfiguration={'LocationConstraint': region}
    )
    print(f"✅ Created bucket: {bucket_name} in {region}")
except ClientError as e:
    print("❌ Error:", e)
