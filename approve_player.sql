create or replace PROCEDURE APPROVE_PLAYER (p_player_id IN NUMBER)
AS
BEGIN
    UPDATE PLAYER 
    SET STATUS = 'APPROVED' 
    WHERE PLAYER_ID = p_player_id;
END;
/