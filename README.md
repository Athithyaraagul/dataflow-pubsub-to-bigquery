# Pub/Sub to BigQuery Streaming Pipeline (Google Cloud)

This repository demonstrates a real-time streaming data pipeline on Google Cloud Platform using Pub/Sub, Dataflow, and BigQuery.
The pipeline ingests JSON messages from Pub/Sub and streams them into BigQuery using an official Dataflow provided template, fully orchestrated via the gcloud CLI.


## Architecture

Producer → Pub/Sub → Dataflow (Streaming) → BigQuery

	•	Pub/Sub acts as the message broker
	•	Dataflow runs a managed streaming job
	•	BigQuery stores streaming inserts in near real time




## Message Schema

Each Pub/Sub message must be valid JSON and match the BigQuery table schema exactly.

{
  "name": "string",
  "age": integer
}

Invalid or malformed messages are dropped by the pipeline.



## Prerequisites
	•	Google Cloud project with billing enabled
	•	gcloud, bq, and gsutil CLIs installed
	•	Authenticated gcloud session

gcloud auth login
gcloud config set project YOUR_PROJECT_ID



## Configuration

Copy the example environment file:

cp config/env.example config/env

Edit config/env with your project-specific values:

PROJECT_ID=your-project-id
REGION=us-central1

TOPIC_NAME=stream-proj-topic
SUBSCRIPTION_NAME=stream-proj-sub

BQ_DATASET=pubsub_stream
BQ_TABLE=pubsub_table

STAGING_BUCKET=your-project-id-dataflow-staging
JOB_NAME=pubsub_bq_stream_job

The config/env file is intentionally ignored by git to avoid leaking project-specific details.



## Setup Instructions

1. Enable Required APIs

./scripts/01_enable_apis.sh

Enables:
	•	Pub/Sub
	•	Dataflow
	•	BigQuery


2. Create Cloud Resources

./scripts/02_create_resources.sh

Creates:
	•	Pub/Sub topic and subscription
	•	BigQuery dataset and table
	•	Cloud Storage bucket for Dataflow staging



3. Run the Streaming Dataflow Job

./scripts/03_run_dataflow_job.sh

This launches a long-running streaming job using the official
PubSub_to_BigQuery Dataflow template.

Verify job status:

gcloud dataflow jobs list --region us-central1

Expected state:

JOB_STATE_RUNNING



## Publishing Test Data

Publish a test message to Pub/Sub:

./scripts/04_publish_test_message.sh

Or manually:

gcloud pubsub topics publish stream-proj-topic \
  --message='{"name":"Alice","age":30}'



## Verify Data in BigQuery

Run the following query:

bq query --use_legacy_sql=false \
'SELECT name, age FROM `PROJECT_ID.pubsub_stream.pubsub_table`'

Rows should appear within a few seconds.


## IAM Requirements (Important)

The Dataflow worker service account

PROJECT_NUMBER-compute@developer.gserviceaccount.com

must have the following roles:
	•	roles/dataflow.worker
	•	roles/pubsub.editor
	•	roles/pubsub.subscriber
	•	roles/pubsub.viewer
	•	roles/bigquery.dataEditor
	•	roles/storage.objectAdmin

Without these, the job may appear RUNNING but will not ingest data.



## Cleanup

To remove all created resources:

./scripts/cleanup.sh

This will:
  - Cancel the Dataflow job
  - Delete Pub/Sub resources
  - Delete BigQuery dataset and table
  - Delete the staging bucket
