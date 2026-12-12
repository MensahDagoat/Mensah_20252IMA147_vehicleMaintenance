-- Student: NISE Mensah
-- Student ID: 20252IMA147
-- Group: C
-- Project: Vehicle Maintenance Tracking System

SHOW CON_NAME;

INSERT INTO holidays (holiday_date, holiday_name)
VALUES (DATE '2027-01-01', 'New Year''s Day');

INSERT INTO holidays (holiday_date, holiday_name)
VALUES (DATE '2027-01-02', 'Day After New Year');

COMMIT;

SELECT * FROM holidays
ORDER BY holiday_date;