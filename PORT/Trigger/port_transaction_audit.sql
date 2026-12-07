create or replace TRIGGER "PORT_TRANSACTION_AUDIT" 
AFTER INSERT OR UPDATE ON PORT_TRANSACTION for each row               
BEGIN
    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'CURRENCY', :OLD.CURRENCY, :NEW.CURRENCY );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'IS_VOID', :old.IS_VOID, :new.IS_VOID);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'IS_VOID_COMMENTS', :old.IS_VOID_COMMENTS,:new.IS_VOID_COMMENTS);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'LC_TO_USD_EX_RATE', :old.LC_TO_USD_EX_RATE, :new.LC_TO_USD_EX_RATE);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'TRANSACTION_DATE', to_char(:OLD.TRANSACTION_DATE,'MM/DD/YYYY'), to_char(:NEW.TRANSACTION_DATE,'MM/DD/YYYY') );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'RECOVERY_METHOD', :old.RECOVERY_METHOD, :new.RECOVERY_METHOD);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'TRANSACTION_AMOUNT_LC', :old.TRANSACTION_AMOUNT_LC, :new.TRANSACTION_AMOUNT_LC);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'TRANSACTION_AMOUNT_USD', :old.TRANSACTION_AMOUNT_USD, :new.TRANSACTION_AMOUNT_USD);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'TRANSACTION_COMMENTS', :OLD.TRANSACTION_COMMENTS, :NEW.TRANSACTION_COMMENTS );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'TRANSACTION_TYPE', :old.TRANSACTION_TYPE, :new.TRANSACTION_TYPE);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'MANAGER_APPROVAL_STATUS', :old.MANAGER_APPROVAL_STATUS, :new.MANAGER_APPROVAL_STATUS);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'MANAGER_APPROVAL_COMMENTS', :old.MANAGER_APPROVAL_COMMENTS, :new.MANAGER_APPROVAL_COMMENTS);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_TRANSACTION_id, 'PORT_TRANSACTION',
      'APPROVED_BY', :OLD.APPROVED_BY, :NEW.APPROVED_BY );   

end;
/