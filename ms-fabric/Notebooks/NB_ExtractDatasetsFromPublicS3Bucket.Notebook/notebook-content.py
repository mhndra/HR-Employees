# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "347cab0d-568c-49e0-9eae-238bb17ebc13",
# META       "default_lakehouse_name": "LH_HREmployees",
# META       "default_lakehouse_workspace_id": "d78b3d1f-b3fd-42be-b77d-b6380a1c7c6b",
# META       "known_lakehouses": [
# META         {
# META           "id": "347cab0d-568c-49e0-9eae-238bb17ebc13"
# META         }
# META       ]
# META     }
# META   }
# META }

# MARKDOWN ********************

# # Extracting datasets from public S3 bucket

# CELL ********************

%pip install boto3

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************

# ## 00 Importing packages

# CELL ********************

from botocore.config import Config
from botocore import UNSIGNED
import boto3
import os

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************

# ## 01 Accessing the public S3 bucket

# CELL ********************

BUCKET = "sfquickstarts"
RAW_FOLDERS = [
    "raw_pos",
    "raw_customer"
]
LOCAL_BASE = "/lakehouse/default/Files/tastybytes"

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

s3 = boto3.client('s3', config=Config(signature_version=UNSIGNED))

for folder in RAW_FOLDERS:
    response = s3.list_objects_v2(Bucket=BUCKET, Prefix=f"frostbyte_tastybytes/{folder}")

    for object in response.get("Contents", []):
        key = object["Key"] # file path in the S3 bucket

        if key.endswith("/"): # skip folder placeholder
            continue

        local_path = os.path.join(LOCAL_BASE, key.replace('frostbyte_tastybytes/', '')) # complete local path
        os.makedirs(os.path.dirname(local_path), exist_ok=True) # create local directory
        
        # Download file from the S3 bucket
        s3.download_file(BUCKET, key, local_path)
        print(f"Downloaded: {key} -> {local_path}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
