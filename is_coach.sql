create or replace FUNCTION IS_COACH
RETURN BOOLEAN
IS
  l_count NUMBER;
BEGIN
    SELECT 1
      INTO l_count
      FROM USERS
     WHERE UPPER(USERNAME) = UPPER(v('APP_USER'))
       AND ROLE = 'COACH';
       
    RETURN (l_count = 1);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
END;
/