CREATE TABLE accounts
(
    account_id SERIAL PRIMARY KEY,
    owner_name VARCHAR(100),
    balance    NUMERIC(10, 2)
);

INSERT INTO accounts (owner_name, balance)
VALUES ('A', 500.00),
       ('B', 300.00);

CREATE OR REPLACE PROCEDURE update_balance()
    LANGUAGE plpgsql
AS
$$
BEGIN
    BEGIN
        UPDATE accounts
        SET balance = balance - 100
        WHERE owner_name = 'A';

        UPDATE accounts
        SET balance = balance + 100
        WHERE owner_name = 'B';
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END;
END;
$$;

CALL update_balance();
