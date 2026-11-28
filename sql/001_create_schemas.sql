CREATE SCHEMA IF NOT EXISTS audit;
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS audit.pipeline_runs (
    run_id UUID PRIMARY KEY,
    pipeline_name TEXT NOT NULL,
    source_name TEXT,
    source_sha256 CHAR(64),
    status TEXT NOT NULL CHECK (status IN ('RUNNING', 'SUCCESS', 'FAILED')),
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    finished_at TIMESTAMPTZ,
    rows_read BIGINT,
    rows_written BIGINT,
    error_message TEXT
);

CREATE TABLE IF NOT EXISTS audit.source_files (
    source_sha256 CHAR(64) PRIMARY KEY,
    source_name TEXT NOT NULL,
    file_size_bytes BIGINT NOT NULL,
    row_count BIGINT,
    column_count INTEGER,
    discovered_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS bronze.ai_usage_records (
    bronze_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    run_id UUID NOT NULL REFERENCES audit.pipeline_runs(run_id),
    source_file TEXT NOT NULL,
    source_row_number BIGINT NOT NULL,
    ingested_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    payload JSONB NOT NULL,
    UNIQUE (run_id, source_row_number)
);

CREATE INDEX IF NOT EXISTS ix_bronze_ai_usage_run_id
    ON bronze.ai_usage_records(run_id);
CREATE INDEX IF NOT EXISTS ix_bronze_ai_usage_payload
    ON bronze.ai_usage_records USING GIN(payload);

COMMENT ON SCHEMA bronze IS 'Raw ingested records with technical metadata';
COMMENT ON SCHEMA silver IS 'Validated and typed records; schema finalized after CSV audit';
COMMENT ON SCHEMA gold IS 'Business-ready analytical models and aggregates';
COMMENT ON SCHEMA audit IS 'Pipeline execution and source lineage';
