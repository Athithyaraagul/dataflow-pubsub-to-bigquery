#!/usr/bin/env bash
set -e

source config/env

gcloud dataflow jobs run $JOB_NAME \
  --gcs-location=gs://dataflow-templates-$REGION/latest/PubSub_to_BigQuery \
  --region=$REGION \
  --staging-location=gs://$STAGING_BUCKET/temp \
  --parameters=\
inputTopic=projects/$PROJECT_ID/topics/$TOPIC_NAME,\
outputTableSpec=$PROJECT_ID:$BQ_DATASET.$BQ_TABLE