#!/usr/bin/env bash
set -e

source config/env

gcloud dataflow jobs cancel $JOB_NAME --region=$REGION || true
gcloud pubsub subscriptions delete $SUBSCRIPTION_NAME || true
gcloud pubsub topics delete $TOPIC_NAME || true
bq rm -f -t $PROJECT_ID:$BQ_DATASET.$BQ_TABLE || true
bq rm -f -d $PROJECT_ID:$BQ_DATASET || true
gsutil rm -r gs://$STAGING_BUCKET || true