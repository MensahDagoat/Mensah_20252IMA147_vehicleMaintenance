-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

CREATE TABLE holidays (
    holiday_id NUMBER GENERATED ALWAYS AS IDENTITY,
    holiday_date DATE NOT NULL,
    holiday_name VARCHAR2(100) NOT NULL,
    CONSTRAINT pk_holidays PRIMARY KEY (holiday_id),
    CONSTRAINT uq_holiday_date UNIQUE (holiday_date),
    CONSTRAINT ck_holiday_date
        CHECK (holiday_date = TRUNC(holiday_date))
) TABLESPACE VEHMAINT_DATA;

CREATE TABLE audit_log (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY,
    username VARCHAR2(128) NOT NULL,
    action_time TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
    table_name VARCHAR2(128) NOT NULL,
    operation VARCHAR2(10) NOT NULL,
    result VARCHAR2(10) NOT NULL,
    message VARCHAR2(500),
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_id),
    CONSTRAINT ck_audit_operation
        CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    CONSTRAINT ck_audit_result
        CHECK (result IN ('ALLOWED', 'DENIED'))
) TABLESPACE VEHMAINT_DATA;

SELECT table_name, tablespace_name
FROM user_tables
WHERE table_name IN ('HOLIDAYS', 'AUDIT_LOG');