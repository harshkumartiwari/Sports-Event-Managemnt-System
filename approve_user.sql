create or replace PROCEDURE APPROVE_USER (p_user_id IN NUMBER)
AS
BEGIN
    UPDATE APP_USERS 
       SET STATUS = 'APPROVED' 
     WHERE USER_ID = p_user_id; 

    COMMIT; 
END;
/