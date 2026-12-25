#!/bin/sh
set -e

for topic in $(echo "$KAFKA_TOPICS" | tr ',' ' '); do
    /opt/kafka/bin/kafka-topics.sh --bootstrap-server koer-kafka:9092 \
        --create --if-not-exists --topic "$topic" \
        --partitions "$KAFKA_PARTITIONS" --replication-factor 1
done
