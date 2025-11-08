import boto3

s3 = boto3.client('s3')

bucket = input("Enter bucket name to delete: ")
s3.delete_bucket(Bucket=bucket)

print(f"🗑️ Deleted bucket: {bucket}")
