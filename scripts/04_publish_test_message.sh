#!/usr/bin/env bash

source config/env

gcloud pubsub topics publish $TOPIC_NAME \
  --message='{"name":"Adam","age":25}'