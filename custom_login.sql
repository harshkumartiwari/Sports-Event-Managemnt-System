create or replace FUNCTION CUSTOM_LOGIN (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
)
RETURN BOOLEAN
IS
    l_count NUMBER;
BEGIN
    SELECT 1
      INTO l_count
      FROM USERS
     WHERE UPPER(USERNAME) = UPPER(p_username)
       AND PASSWORD = p_password
       AND ACCOUNT_STATUS = 'ACTIVE';

    
    RETURN (l_count = 1);

EXCEPTION
    
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
   
    WHEN TOO_MANY_ROWS THEN
        RETURN FALSE;
    
    WHEN OTHERS THEN
        RETURN FALSE;
END CUSTOM_LOGIN;
/