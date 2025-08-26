Select * from users;
select * from bills;
SELECT * FROM payments;
SELECT * FROM reminder_settings;
SELECT * FROM scheduled_payments;

INSERT INTO payments (id, user_id, bill_id, amount, method, scheduled_date)
VALUES (444, 7, 6, 999.0, 'Debit Card', TO_DATE('2025-08-15', 'YYYY-MM-DD'));

INSERT INTO payments (id, user_id, bill_id, amount, method, scheduled_date)
VALUES (555, 111, 222, 1111.0, 'Wallet', TO_DATE('2025-08-18', 'YYYY-MM-DD'));

INSERT INTO bills (id, user_id, amount, category, due_date, title)
VALUES (222,1, 800.0, 'Internet', TO_DATE('2025-08-10', 'YYYY-MM-DD'), 'ACT Fibernet August');

DROP TABLE reminder_settings CASCADE CONSTRAINTS;
CREATE TABLE reminder_settings (
    id NUMBER PRIMARY KEY,
    user_id NUMBER,
    bill_id NUMBER,
    reminder_days_before NUMBER,
    enabled CHAR(1),
    CONSTRAINT fk_reminder_user FOREIGN KEY (user_id) REFERENCES users(id),
    CONSTRAINT fk_reminder_bill FOREIGN KEY (bill_id) REFERENCES bills(id)
);
CREATE SEQUENCE reminder_settings_seq START WITH 1 INCREMENT BY 1;
CREATE OR REPLACE TRIGGER trg_reminder_settings
BEFORE INSERT ON reminder_settings
FOR EACH ROW
BEGIN
    SELECT reminder_settings_seq.NEXTVAL INTO :NEW.id FROM dual;
END;

INSERT INTO reminder_settings (user_id, bill_id, reminder_days_before, enabled)
VALUES (1, 2, 2, 'Y');


INSERT INTO bills (id, title, category, amount, due_date, user_id) VALUES (
    5001, 
    'Test Electricity Bill', 
    'Electricity', 
    999.99, 
    TO_DATE('2025-08-10', 'YYYY-MM-DD'), 
    1
);

SELECT id, title, category FROM bills WHERE category = 'Electricity';

INSERT INTO scheduled_payments (
    id, bill_id, payment_date, payment_method, amount, user_id
) VALUES (
    scheduled_payments_seq.NEXTVAL, 222, TO_DATE('2025-08-08', 'YYYY-MM-DD'), 'UPI', 800.00, 111
);



INSERT INTO scheduled_payments (id, bill_id, payment_date, payment_method, amount, user_id)
VALUES (1001, 222, TO_DATE('2025-08-20', 'YYYY-MM-DD'), 'UPI', 500.0, 111);


COMMIT;
