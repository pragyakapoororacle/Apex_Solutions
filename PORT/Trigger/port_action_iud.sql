create or replace TRIGGER "PORT_ACTION_IUD" 
BEFORE INSERT OR UPDATE OR DELETE ON PORT_ACTION for each row               
    DECLARE 
        v_user  PORT_ACTION.created_by%TYPE := UPPER(wwv_flow.g_user);                    
    BEGIN     
      IF DELETING THEN
          RAISE_APPLICATION_ERROR(-20001, 'PORT action cannot be deleted. Please void the action using comments.');             
      ELSIF inserting THEN 
          :new.PORT_ACTION_ID := PORT_ACTION_SEQ.nextval; 
          :new.created_by := v_user; 
          :new.created_ON := systimestamp; 
          :new.updated_by := v_user; 
          :new.updated_on := systimestamp; 
      ELSIF updating then 
          :new.updated_by := v_user; 
          :new.updated_on := systimestamp; 
      end if; 
END;
/