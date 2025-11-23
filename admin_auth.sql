create or replace FUNCTION ADMIN_AUTH (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
) RETURN BOOLEAN AS
    v_user_id NUMBER;
    v_role VARCHAR2(10);
BEGIN
    SELECT USER_ID, USER_ROLE INTO v_user_id, v_role
    FROM APP_USERS
    WHERE UPPER(USERNAME) = UPPER(p_username) -- Use UPPER() here
    AND PASSWORD_PLAIN = p_password           -- Password remains case-sensitive
    AND STATUS = 'APPROVED';

    APEX_UTIL.SET_SESSION_STATE('APP_USER', p_username); -- Store original case
    APEX_UTIL.SET_SESSION_STATE('APP_USER_ROLE', v_role);
    APEX_UTIL.SET_SESSION_STATE('APP_USER_REF_ID', v_user_id);
    RETURN TRUE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
END;
/