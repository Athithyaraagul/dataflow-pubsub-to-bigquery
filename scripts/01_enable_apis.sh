#!/usr/bin/env bash
set -e

source config/env

gcloud services enable \
  dataflow.googleapis.com \
  pubsub.googleapis.com \
  bigquery.googleapis.com