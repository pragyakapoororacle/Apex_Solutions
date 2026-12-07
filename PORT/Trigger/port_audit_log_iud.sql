create or replace TRIGGER "PORT_AUDIT_LOG_IUD" 
BEFORE INSERT OR UPDATE OR DELETE ON PORT_AUDIT_LOG for each row               
    DECLARE 
        v_user  PORT_AUDIT_LOG.changed_by%TYPE := UPPER(wwv_flow.g_user);                    
    BEGIN     
      IF DELETING THEN
          RAISE_APPLICATION_ERROR(-20001, 'PORT Audit Logs cannot be deleted.');             
      ELSIF inserting THEN 
          :new.AUDIT_ID := PORT_AUDIT_LOG_SEQ.nextval; 
          :new.changed_by := v_user; 
          :new.changed_ON := systimestamp;  
      ELSIF updating then 
         RAISE_APPLICATION_ERROR(-20001, 'PORT Audit Logs cannot be updated.');             

      end if; 
END;
/