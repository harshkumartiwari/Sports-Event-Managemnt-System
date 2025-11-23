create or replace TRIGGER UPDATE_POINTS_TABLE
AFTER INSERT ON RESULT
FOR EACH ROW
DECLARE
    v_winner_id NUMBER := :NEW.WINNER_TEAM_ID;
    v_team_a_id NUMBER := :NEW.TEAM_A_ID;
    v_team_b_id NUMBER := :NEW.TEAM_B_ID;
BEGIN
    IF :NEW.IS_DRAW = 1 THEN
        -- 1 point for a draw
        UPDATE TEAM SET TOTAL_DRAWS = TOTAL_DRAWS + 1, POINTS = POINTS + 1
        WHERE TEAM_ID IN (v_team_a_id, v_team_b_id);
    ELSE
        -- 3 points for win, 0 for loss
        DECLARE
            v_loser_id NUMBER;
        BEGIN
            IF v_winner_id = v_team_a_id THEN v_loser_id := v_team_b_id;
            ELSE v_loser_id := v_team_a_id; END IF;
            
            UPDATE TEAM SET TOTAL_WINS = TOTAL_WINS + 1, POINTS = POINTS + 3
            WHERE TEAM_ID = v_winner_id;
            
            UPDATE TEAM SET TOTAL_LOSSES = TOTAL_LOSSES + 1
            WHERE TEAM_ID = v_loser_id;
        END;
    END IF;
END;
/