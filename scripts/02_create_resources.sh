#!/usr/bin/env bash
set -e

source config/env

# Pub/Sub
gcloud pubsub topics create $TOPIC_NAME || true
gcloud pubsub subscriptions create $SUBSCRIPTION_NAME \
  --topic=$TOPIC_NAME || true

# BigQuery
bq mk --dataset $PROJECT_ID:$BQ_DATASET || true
bq mk --table \
  $PROJECT_ID:$BQ_DATASET.$BQ_TABLE \
  name:STRING,age:INTEGER || true

# Staging bucket
gsutil mb -l $REGION gs://$STAGING_BUCKET || true