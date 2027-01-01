#!/bin/bash -e

if [ -z "$AWS_ACCESS_KEY_ID" ]; then
  echo "AWS_ACCESS_KEY_ID must be set"
  exit 1
fi
if [ -z "$AWS_SECRET_ACCESS_KEY" ]; then
  echo "AWS_SECRET_ACCESS_KEY must be set"
  exit 1
fi

VERSION=$1
FILE_NAME=$2

s3cmd put $FILE_NAME s3://apps.syncloud.org/apps/$FILE_NAME

printf ${VERSION} > snapd2.version
s3cmd put snapd2.version s3://apps.syncloud.org/releases/rc/snapd2.version
