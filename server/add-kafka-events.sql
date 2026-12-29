-- Adds the Kafka events table to an existing database without deleting any data.
-- Safe to run more than once. New databases get this table from init.sql.
BEGIN;

-- One row per Kafka message received, with the result of processing it.
-- Payload is text, not jsonb, so malformed messages can be recorded too.
-- Topic/partition/offset is not unique: offsets restart if the broker is recreated.
CREATE TABLE IF NOT EXISTS KafkaEvents (
    EventId bigserial PRIMARY KEY,
    Topic varchar(249) NOT NULL,
    PartitionNumber integer NOT NULL,
    MessageOffset bigint NOT NULL,
    MessageKey varchar(255), -- PayU external order ID for payment-notifications
    Payload text,
    Status varchar(20) NOT NULL DEFAULT 'RECEIVED',
    ErrorMessage text,
    ReceivedAt timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ProcessedAt timestamptz,
    CONSTRAINT chk_kafkaevents_status CHECK (Status IN ('RECEIVED', 'PROCESSED', 'FAILED'))
);

CREATE INDEX IF NOT EXISTS idx_kafkaevents_messagekey ON KafkaEvents (MessageKey);

COMMIT;
