create or replace FUNCTION FINAL_LOGIN_CHECK (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
)
RETURN BOOLEAN
IS
    l_user_count NUMBER;
BEGIN
    -- This one function checks everything:
    -- 1. Username is correct (ignoring case)
    -- 2. Password is correct (exact match)
    -- 3. Account status is 'ACTIVE'
    
    SELECT 1
      INTO l_user_count
      FROM USERS
     WHERE UPPER(USERNAME) = UPPER(p_username)
       AND PASSWORD = p_password
       AND ACCOUNT_STATUS = 'ACTIVE';
    
    -- If all 3 are true, return TRUE (login successful)
    RETURN (l_user_count = 1);

EXCEPTION
    -- If any part is wrong, no user is found, return FALSE
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
END FINAL_LOGIN_CHECK;
/