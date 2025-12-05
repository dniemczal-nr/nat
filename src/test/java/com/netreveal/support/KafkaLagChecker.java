package com.netreveal.support;

import org.apache.kafka.clients.admin.*;
import org.apache.kafka.clients.consumer.OffsetAndMetadata;
import org.apache.kafka.common.TopicPartition;
import org.apache.kafka.common.TopicPartitionInfo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.*;
import java.util.stream.Collectors;
/*
kafka.hub.ispwlm.fs.caws.local

kafka760.hub.ispwlm.fs.caws.local

Confluent Platform 7.6.0

Kafka 3.6.0

Security protocols:

PLAINTEXT - port 9092

SASL_PLAINTEXT - port 9093

Y

ec2-user

PRJ-ISP-Key.ppk

Confluent Control Center:

http://kafka.hub.ispwlm.fs.caws.local:9021/

http://kafka760.hub.ispwlm.fs.caws.local:9021/




Kafdrop:

http://kafka.hub.ispwlm.fs.caws.local:19000/

http://kafka750.hub.ispwlm.fs.caws.local:19000/
 */

public class KafkaLagChecker {
    private static final Logger log = LoggerFactory.getLogger(KafkaLagChecker.class);
    private final String bootstrapServers;
    private final String topic;
    private final String consumerGroupId;

    public KafkaLagChecker(String bootstrapServers, String topic, String consumerGroupId) {
        this.bootstrapServers = bootstrapServers;
        this.topic = topic;
        this.consumerGroupId = consumerGroupId;
    }

    public static void main(String[] args) throws Exception {
        String brokers = "kafka.hub.ispwlm.fs.caws.local:9092";
        String topic = "SDH_QA3_TNNF0_WLMAGS_0";
        String consumerGroup = "WLM-ALERT-GENERATION_QA3_TNNF0";

        KafkaLagChecker checker = new KafkaLagChecker(brokers, topic, consumerGroup);

        // Get initial lag
        long initialLag = checker.getCombinedLag();
        log.info("Initial combined consumer lag: " + initialLag);

        // Poll until lag is zero to continue async process
        while (true) {
            long lag = checker.getCombinedLag();
            log.info("Current lag: " + lag);
            if (lag == 0) {
                System.out.println("All messages consumed, proceeding...");
                break;
            }
            Thread.sleep(2000); // Sleep before checking again
        }
    }

    
    public long getCombinedLag() throws Exception {
        Properties adminProperties = new Properties();
        adminProperties.put(AdminClientConfig.BOOTSTRAP_SERVERS_CONFIG, bootstrapServers);
        try (AdminClient admin = AdminClient.create(adminProperties)) {
            TopicDescription topicDescription = admin.describeTopics(Collections.singletonList(topic))
                    .all().get().get(topic);
            List<TopicPartition> partitions = new ArrayList<>();
            for (TopicPartitionInfo info : topicDescription.partitions()) {
                partitions.add(new TopicPartition(topic, info.partition()));
            }

            Map<TopicPartition, ListOffsetsResult.ListOffsetsResultInfo> endOffsets =
                    admin.listOffsets(partitions.stream().collect(Collectors.toMap(tp -> tp,
                            tp -> OffsetSpec.latest()))).all().get();

            Map<TopicPartition, OffsetAndMetadata> committedOffsets = admin.listConsumerGroupOffsets(consumerGroupId)
                    .partitionsToOffsetAndMetadata().get();

            long totalLag = 0;
            for (TopicPartition partition : partitions) {
                long latestOffset = endOffsets.get(partition).offset();
                long committedOffset = committedOffsets.getOrDefault(partition, new OffsetAndMetadata(0L)).offset();
                long lag = Math.max(0, latestOffset - committedOffset);
                totalLag += lag;
            }
            return totalLag;
        }
    }
}
