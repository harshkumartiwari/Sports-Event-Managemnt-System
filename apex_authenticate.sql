create or replace FUNCTION APEX_AUTHENTICATE (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
) RETURN BOOLEAN AS
    v_user_id NUMBER;
    v_role VARCHAR2(10);
BEGIN
    SELECT USER_ID, USER_ROLE INTO v_user_id, v_role
    FROM APP_USERS
    WHERE USERNAME = p_username
    AND PASSWORD_PLAIN = p_password  -- This is the change
    AND STATUS = 'APPROVED';

    APEX_UTIL.SET_SESSION_STATE('APP_USER', p_username);
    APEX_UTIL.SET_SESSION_STATE('APP_USER_ROLE', v_role);
    APEX_UTIL.SET_SESSION_STATE('APP_USER_REF_ID', v_user_id);
    RETURN TRUE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
END;
/