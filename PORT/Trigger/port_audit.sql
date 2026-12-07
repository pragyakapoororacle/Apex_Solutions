create or replace TRIGGER "PORT_AUDIT" 
AFTER INSERT OR UPDATE ON PORT for each row               
BEGIN
    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'COMMENTS', :OLD.COMMENTS, :NEW.COMMENTS );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'COUNTRY', :old.COUNTRY, :new.COUNTRY);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'ENTITY', :old.ENTITY, :new.ENTITY);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'CROSS_TAX_YEAR_NET_AMOUNT', :old.CROSS_TAX_YEAR_NET_AMOUNT,:new.CROSS_TAX_YEAR_NET_AMOUNT);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'CURRENCY', :old.CURRENCY, :new.CURRENCY);
	  
	 PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'EMPLOYEE_AGREEMENT_DATE', to_char(:OLD.EMPLOYEE_AGREEMENT_DATE,'MM/DD/YYYY'), to_char(:NEW.EMPLOYEE_AGREEMENT_DATE,'MM/DD/YYYY') );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'EMPLOYEE_EMAIL_ADDRESS', :old.EMPLOYEE_EMAIL_ADDRESS, :new.EMPLOYEE_EMAIL_ADDRESS);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'EMPLOYEE_ID', :old.EMPLOYEE_ID, :new.EMPLOYEE_ID);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'EMPLOYEE_NAME', :old.EMPLOYEE_NAME, :new.EMPLOYEE_NAME);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'EMPLOYEE_STATUS', :OLD.EMPLOYEE_STATUS, :NEW.EMPLOYEE_STATUS );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'FY_YEAR', :old.FY_YEAR, :new.FY_YEAR);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'HIRE_DATE', to_char(:old.HIRE_DATE,'MM/DD/YYYY'), to_char(:new.HIRE_DATE,'MM/DD/YYYY'));

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'HR_LETTER_SENT_FLAG', :old.HR_LETTER_SENT_FLAG, :new.HR_LETTER_SENT_FLAG);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'INFORMED_LEGAL_FLAG', :OLD.INFORMED_LEGAL_FLAG, :NEW.INFORMED_LEGAL_FLAG );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'IS_401K', :old.IS_401K, :new.IS_401K);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'IS_VOID_COMMENTS', :old.IS_VOID_COMMENTS, :new.IS_VOID_COMMENTS);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'IS_VOID_FLAG', :old.IS_VOID_FLAG, :new.IS_VOID_FLAG);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'OVERPAYMENT_DATE', to_char(:OLD.OVERPAYMENT_DATE,'MM/DD/YYYY'), to_char(:NEW.OVERPAYMENT_DATE,'MM/DD/YYYY') );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'OVERPAYMENT_TYPE', :old.OVERPAYMENT_TYPE, :new.OVERPAYMENT_TYPE);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'PAYROLL_STATUS', :old.PAYROLL_STATUS,:new.PAYROLL_STATUS);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'PERSONAL_EMAIL_ADDRESS', :old.PERSONAL_EMAIL_ADDRESS, :new.PERSONAL_EMAIL_ADDRESS);
	  
	 PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'REGION', :OLD.REGION, :NEW.REGION );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'REPORT_REFERENCE', :old.REPORT_REFERENCE, :new.REPORT_REFERENCE);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'SOURCE', :old.SOURCE, :new.SOURCE);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'TERMINATION_DATE', to_Char(:old.TERMINATION_DATE, 'MM/DD/YYYY'), to_char(:new.TERMINATION_DATE,'MM/DD/YYYY'));
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'INITIAL_GROSS_AMOUNT_LC', :old.INITIAL_GROSS_AMOUNT_LC, :new.INITIAL_GROSS_AMOUNT_LC);
	  
	PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'COMPENSATION_ANALYST_EMAIL', :OLD.COMPENSATION_ANALYST_EMAIL, :NEW.COMPENSATION_ANALYST_EMAIL );

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'CURRENCY_CODE', :old.CURRENCY_CODE, :new.CURRENCY_CODE);

    PORT_PKG.check_difference(
      :new.port_id, :new.PORT_id, 'PORT',
      'EX_RATE', :old.EX_RATE, :new.EX_RATE);

end;
/