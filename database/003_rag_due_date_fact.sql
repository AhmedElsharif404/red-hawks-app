\set ON_ERROR_STOP on

BEGIN;

-- Due dates are first-class extracted facts because they may be expressed outside
-- an assignment or exam block (for example, a consolidated course schedule).
ALTER TABLE documents.extracted_facts
    DROP CONSTRAINT ck_extracted_facts_type;

ALTER TABLE documents.extracted_facts
    ADD CONSTRAINT ck_extracted_facts_type CHECK (
        fact_type IN (
            'course_identity',
            'instructor',
            'office_hours',
            'assignment',
            'exam',
            'due_date',
            'grading_policy',
            'meeting',
            'textbook',
            'policy',
            'other'
        )
    ) NOT VALID;

ALTER TABLE documents.extracted_facts
    VALIDATE CONSTRAINT ck_extracted_facts_type;

COMMIT;

-- Rollback (only after confirming no due_date facts remain):
-- BEGIN;
-- DELETE FROM documents.extracted_facts WHERE fact_type = 'due_date';
-- ALTER TABLE documents.extracted_facts DROP CONSTRAINT ck_extracted_facts_type;
-- ALTER TABLE documents.extracted_facts ADD CONSTRAINT ck_extracted_facts_type CHECK (
--   fact_type IN ('course_identity','instructor','office_hours','assignment','exam',
--                 'grading_policy','meeting','textbook','policy','other'));
-- COMMIT;
