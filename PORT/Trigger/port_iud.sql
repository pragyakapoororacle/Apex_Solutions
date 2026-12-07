create or replace TRIGGER "PORT_IUD" 
BEFORE INSERT OR UPDATE OR DELETE ON PORT for each row               
    DECLARE 
        v_user  PORT.created_by%TYPE := UPPER(wwv_flow.g_user);   
        v_other_updated BOOLEAN := FALSE;                 
    BEGIN     
      IF DELETING THEN
          RAISE_APPLICATION_ERROR(-20001, 'PORT records cannot be deleted. Please void the record instead.');             
      ELSIF inserting THEN 
          :new.PORT_ID := PORT_SEQ.nextval; 
          :new.created_by := v_user; 
          :new.created_ON := systimestamp; 
          :new.updated_by := v_user; 
          :new.updated_on := systimestamp; 
      ELSIF UPDATING THEN
        -- Check whether any column other than the aging fields is included in the UPDATE 
        FOR rec IN (
            SELECT column_name
            FROM user_tab_columns
            WHERE table_name = 'PORT'
              AND column_name NOT IN ('AGING', 'AGING_CATEGORY')
        ) LOOP
            IF UPDATING(rec.column_name) THEN
                v_other_updated := TRUE;
                EXIT;
            END IF;
        END LOOP;

        IF v_other_updated THEN
            :NEW.updated_by := v_user;
            :NEW.updated_on := SYSTIMESTAMP;
        ELSE
            :NEW.updated_by := :OLD.updated_by;
            :NEW.updated_on := :OLD.updated_on;
        END IF;
    END IF;
END;
/