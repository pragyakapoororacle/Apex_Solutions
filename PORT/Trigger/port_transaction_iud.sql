create or replace TRIGGER "PORT_TRANSACTION_IUD" 
BEFORE INSERT OR UPDATE OR DELETE ON PORT_TRANSACTION for each row               
    DECLARE 
        v_user  PORT_TRANSACTION.created_by%TYPE := UPPER(wwv_flow.g_user);                    
    BEGIN     
      IF DELETING THEN
          RAISE_APPLICATION_ERROR(-20001, 'PORT transactions records cannot be deleted. Please void the transaction instead.');             
      ELSIF inserting THEN 
          :new.PORT_TRANSACTION_ID := PORT_TRANSACTION_SEQ.nextval; 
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