create or replace PACKAGE BODY "PORT_PKG" AS
/*
04-Sep-2026: Pragya Kapoor - Created the PACKAGE
*/
c_pkg_version constant varchar2(5 char) := '1.0';
 
	PROCEDURE check_difference (
	p_port_id     number,
	p_entity_id   number,
	p_entity_name varchar2,
	p_field       varchar2,
	p_old_value   varchar2,
	p_new_value   varchar2
	) AS
		v_version varchar2(5 char) := '1.0';
	BEGIN
		IF NVL(p_old_value, ' ') != NVL(p_new_value, ' ') THEN
			log_difference(p_port_id, p_entity_id, p_entity_name, p_field, p_old_value, p_new_value);
		END IF;
	END check_difference;

	
	procedure log_difference (
	p_port_id     number,
	p_entity_id   number,
	p_entity_name varchar2,
	p_field       varchar2,
	p_old_value   varchar2,
	p_new_value   varchar2
	) AS
		v_version varchar2(5 char) := '1.0';
	BEGIN
		INSERT INTO PORT_AUDIT_LOG (PORT_ID, ENTITY_ID, ENTITY_NAME, FIELD, OLD_VALUE, NEW_VALUE) VALUES
		(p_port_id, p_entity_id, p_entity_name, p_field, p_old_value, p_new_value);
	END log_difference;
   
   
	procedure port_log_error (
		p_sender          in  varchar2,
		p_error_code      in  number,
		p_error_message   in  varchar2,
		p_level           in  varchar2 ,
		p_pkg_version     in  varchar2 ,
		p_proc_version    in  varchar2
	) 
    /** Logs all kinds of errors
    2026.11.17 - 1.0 - Pragya Kapoor - create procedure
    **/
	is pragma autonomous_transaction;
	begin	
		insert into port_errors (
			error_time,
			error_sender,
			error_sender_pkg_version,
			error_sender_proc_version,
			error_code,
			error_text,
			apex_app_id,
			apex_app_page_id,
			apex_app_user,
			apex_session
		)
		values (
			systimestamp,
			substr(nvl(p_sender, 'PORT'), 1, 200),
			substr(p_pkg_version, 1, 100),
			substr(p_proc_version, 1, 100),
			p_error_code,
			p_error_message,
			v('APP_ID'),
			v('APP_PAGE_ID'),
			v('APP_USER'),
			v('APP_SESSION')
		);	
		commit;
	
	exception
		when others then
			rollback;
			raise;
	end port_log_error;

	procedure UPDATE_AGING AS
	/** updates aging and aging category for non-void open cases
    2026.12.01 - 1.0 - Pragya Kapoor - create procedure
    **/
		V_AGE NUMBER;
		V_AGING_CATEGORY VARCHAR2(50);
		v_version varchar2(5 char) := '1.0';
	BEGIN
		FOR REC IN (
			SELECT * FROM PORT WHERE IS_VOID_FLAG = 'N' AND PAYROLL_STATUS NOT LIKE 'Closed%')
		LOOP 
			select TO_DATE(SYSDATE,'MM/DD/YYYY') - to_date(REC.OVERPAYMENT_DATE, 'MM/DD/YYYY') into V_AGE from dual;
			select case
			when to_number(V_AGE) between 0 and 60 then '0-60'
			when to_number(V_AGE) between 61 and 90 then '61-90'
			when to_number(V_AGE) > 90 then '90+'
			end INTO V_AGING_CATEGORY from dual;
		
			UPDATE PORT SET
			AGING = V_AGE,
			AGING_CATEGORY = V_AGING_CATEGORY
			where port_id = rec.port_id;
		END LOOP;
	END UPDATE_AGING;

  procedure sendmail(
      p_to in varchar2,
      p_cc in varchar2,
      p_app_id in varchar2,
      p_app_name in varchar2,
      p_header in varchar2,
      p_title in varchar2,
      p_text in varchar2,
      p_attachment in blob default null,
      p_attachment_mime in varchar2 default null,
      p_attachment_filename in varchar2 default null, 
      p_status in varchar2 default null,
      p_port_id in VARCHAR2,
      p_action_id in VARCHAR2 default null,
      p_transaction_id in VARCHAR2 default null,
      p_button_text in VARCHAR2 
    ) as
    /** Sends emails to the recipients
    2026.09.21 - 1.0 - Pragya Kapoor - create procedure
    **/
      c_proc_version constant varchar2(5 char) := '1.0';
      c_proc_name constant varchar2(30 char) := 'sendmail';
      v_out_body_html varchar2(32767 char);
      v_app_url varchar2(32767 char);
      v_start_pos NUMBER;
      v_mail_id NUMBER;
      v_mail_template varchar2(32767 char);
      v_to varchar2(500);
      v_cc varchar2(500);
    begin
      wwv_flow_api.set_security_group_id;
    
      begin -- logging debug information
      pcg.log($$PLSQL_UNIT||'.'||c_proc_name,c_pkg_version,c_proc_version
        ,'Params: p_to='||p_to|| ' ,p_cc='||p_cc||', p_app_id='||p_app_id||',p_app_name='||p_app_name||', p_header='||p_header||', p_title='||p_title||', p_text='||p_text||', p_port_id='||p_port_id||', p_action_id='||p_action_id||', p_transaction_id='||p_transaction_id||', p_button_text='||p_button_text || 'WS_ID='||v('WORKSPACE_ID')
        ,null,c_Debug);
      exception when others then null;
      end;

      v_to := case when pcg.is_prod_env = pcg.c_yes  then p_to else 'pragya.kapoor@oracle.com' end;
      v_cc := case when pcg.is_prod_env = pcg.c_yes  then p_cc else 'pragya.kapoor@oracle.com' end;

      if v_to is null or p_text is null /*or p_app_id is null*/ or p_title is null or p_header is null 
    	then return; 
      end if;
    
      select text into v_mail_template from PT_TEXTS_V where TEXT_TYPE = 'PORT_INCIDENT_CREATED' and LANG = 'en';
    
      if trim(p_app_id) is null then
        v_app_url := '#';
      else
        v_app_url := pcg.app_url(p_app_id);
        v_app_url := apex_util.prepare_url(
             p_url           => v_app_url||  ':2:0::NO:2:P2_PORT_ID:'|| p_port_id,
            p_checksum_type => 'PUBLIC_BOOKMARK'
        );
      end if;

        v_out_body_html:= replace(replace(replace(replace(replace(replace(v_mail_template
            ,'#NAME#',  p_header)
            ,'#TITLE#', p_title)
            ,'#YEAR#', to_char(sysdate,'YYYY'))
            ,'#TEXT#', p_text)
            ,'#BUTTON_TEXT#',p_button_text)
            ,'#APP_URL#', v_app_url);
    	pcg.log($$PLSQL_UNIT||'.'||c_proc_name,c_pkg_version,c_proc_version, 'Link: '||v_app_url ||v_out_body_html,null,c_Debug);      
       
       v_mail_id := APEX_MAIL.SEND(
        p_to        =>         lower(v_to),
        p_from      =>         'noreply@oracle.com',
        p_body      =>         null,
        p_body_html =>         v_out_body_html, 
        p_subj      =>         p_app_name||' - '||p_title,
        p_cc        =>         v_cc);
    exception when others then
      pcg.log($$PLSQL_UNIT||'.'||c_proc_name,c_pkg_version,c_proc_version,pcg.get_sqlerrm(sqlcode),sqlcode);
      if SQLCODE between -20999 and -20000 then raise_application_error(SQLCODE,pcg.get_SQLERRM(SQLCODE)); else raise; end if;
    end sendmail;
	
	
	PROCEDURE VALIDATE_INCIDENTS (p_collection_name IN VARCHAR2) AS
	/** used for bulk upload of incidents
    2026.11.26 - 1.0 - Pragya Kapoor - create procedure
    **/
		c_proc_version constant varchar2(5 char) := '1.0';
		V_FY_YEAR VARCHAR2(5);
		V_AGING NUMBER;
		V_AGING_CATEGORY VARCHAR2(20);
		V_EXCHANGE_RATE NUMBER;
		V_CURRENCY VARCHAR2(100);
		V_CURRENCY_CODE VARCHAR2(10);
		V_REGION VARCHAR2(10);
		V_HIRE_DATE DATE;
		V_EMPLOYEE_eMAIL_ADDRESS VARCHAR2(500);
		V_EMPLOYEE_STATUS VARCHAR2(100);
		V_EMPLOYEE_NAME VARCHAR2(500);
		V_LEGAL_ENTITY_NAME VARCHAR2(1000);
		V_COMENSATION_ANALYST_EMAIL VARCHAR2(500);
		V_INITIAL_AMOUNT_USD NUMBER;
		v_status_count number;
		V_source_count number;
		V_overpayment_type_count number;
		v_country_count number;
		v_employee_id_count number;
		v_emp_match_count  number;
		v_gross_amount    NUMBER;
		v_upload_duplicate_count number;
		v_seq_id        NUMBER;
		v_error_code    NUMBER;
		v_error_message VARCHAR2(32767);
		V_PORT_ID NUMBER;
		V_TO VARCHAR2(500);
		v_created_count NUMBER := 0;
		v_threshold_writeoff_count NUMBER := 0;
	BEGIN
		--Check if duplicates within the file
		SELECT COUNT(*) INTO v_upload_duplicate_count
		FROM (
			SELECT TRIM(ac.c006), ac.c001
			FROM apex_collections ac
			WHERE ac.collection_name = 'PORT_INCIDENT' AND TRIM(ac.c006) IS NOT NULL
			GROUP BY TRIM(ac.c006), ac.c001
			HAVING COUNT(*) > 1
		);
		IF v_upload_duplicate_count > 0 THEN
			raise_application_error(-20001, 'The upload contains duplicate incidents for the same employee and overpayment date. Please remove the duplicates.');
		END IF;
		
		IF apex_collection.collection_member_count(p_collection_name => 'PORT_INCIDENT') = 0 THEN
			raise_application_error(-20001, 'There are no records in the file.');
		END IF;
		
		FOR REC IN (SELECT seq_id,
				c001 AS overpayment_date,
				c002 AS payroll_status,
				c003 AS source,
				c004 AS overpayment_type,
				c005 AS country,
				c006 AS employee_id,
				c007 AS employee_name,
				c008 AS termination_date,
				c009 AS personal_email_address,
				c010 AS employee_agreement_date,
				c011 AS initial_gross_amount_lc,
				c012 AS hr_letter_sent,
				c013 AS informed_legal,
				c014 AS is_401k,
				c015 AS cross_tax_year_net_amount,
				c016 AS report_reference,
				CLOB001 AS comments
			FROM apex_collections
			WHERE collection_name = 'PORT_INCIDENT' ORDER BY SEQ_ID
		)
		LOOP
			v_seq_id := rec.seq_id;
			
			--Check if mandatory fields are blank
			IF TRIM(REC.OVERPAYMENT_DATE) IS NULL THEN 
				raise_application_error(-20002,'Row ' || rec.seq_id || ': Overpayment Date cannot be empty'); 
			ELSIF TRIM(rec.payroll_status) IS NULL THEN
				raise_application_error(-20002,'Row ' || rec.seq_id || ': Payroll Status cannot be empty'); 
			ELSIF TRIM(rec.source) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Source cannot be empty');
			ELSIF TRIM(rec.overpayment_type) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Overpayment Type cannot be empty');
			ELSIF TRIM(rec.country) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Country cannot be empty');
			ELSIF TRIM(rec.employee_id) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Employee ID cannot be empty');
			ELSIF TRIM(rec.employee_name) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Employee Name cannot be empty');
			ELSIF TRIM(rec.initial_gross_amount_lc) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Initial Gross Amount LC cannot be empty');
			ELSIF TRIM(rec.hr_letter_sent) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': HR Letter Sent cannot be empty');
			ELSIF TRIM(rec.informed_legal) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Informed Legal cannot be empty');
			ELSIF TRIM(rec.is_401k) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Is 401K cannot be empty');
			END IF;
				
			--CHECK IF overpayment date is a valid Date
			IF VALIDATE_CONVERSION(TRIM(rec.overpayment_date) AS DATE, 'FXYYYY-MM-DD', 'NLS_DATE_LANGUAGE=English') = 0 THEN
				raise_application_error(-20003, 'Row ' || rec.seq_id || ': Invalid Overpayment Date. Expected format: DD-MM-YYYY.');
			END IF;
			
			--Overpayment Date should not be greater than SYSDATE
			IF to_date(REC.OVERPAYMENT_DATE, 'FXYYYY-MM-DD') > SYSDATE then
				raise_application_error(-20004, 'Row ' || rec.seq_id || ': The overpayment date cannot be later than today’s date.');
			END IF;
	
			--Check if valid payroll Status
			SELECT COUNT(*) INTO v_status_count FROM port_lovs WHERE lov_type = 'PAYROLL_STATUS' AND is_deleted = 'N'
				AND parameter = TRIM(REC.PAYROLL_STATUS);
			IF v_status_count = 0  THEN
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': Invalid Payroll Status!');
			END IF;
			
			--Check if valid source
			SELECT COUNT(*) INTO V_source_count FROM port_lovs WHERE lov_type = 'SOURCE' AND is_deleted = 'N'
				AND parameter = TRIM(REC.SOURCE);
			IF V_source_count = 0 THEN
				raise_application_error(-20006, 'Row ' || rec.seq_id || ': Invalid Source!');
			END IF;
			
			--Check if valid Overpayment type
			SELECT COUNT(*) INTO V_overpayment_type_count FROM port_lovs WHERE lov_type = 'OVERPAYMENT_TYPE' AND is_deleted = 'N'
				AND parameter = TRIM(REC.OVERPAYMENT_TYPE);
			IF V_overpayment_type_count = 0 THEN
				raise_application_error(-20007, 'Row ' || rec.seq_id || ': Invalid Overpayment Type!');
			END IF;
			
			--Check if valid Country
			SELECT COUNT(*) INTO v_country_count FROM md_Countries where NVL(deleted_sign,'N')  != 'Y' AND COUNTRY = TRIM(REC.COUNTRY);
			IF v_country_count = 0 THEN
				raise_application_error(-20008, 'Row ' || rec.seq_id || ': This country does not exist');
			END IF;
			
			--Check whether the employee ID exists 
			SELECT COUNT(*) INTO v_employee_id_count FROM md_employees e WHERE TRIM(e.HCM_PERSON_NUMBER ) = TRIM(rec.employee_id);
			IF v_employee_id_count = 0 THEN
				raise_application_error(-20009, 'Row ' || rec.seq_id || ': Employee ID "' || rec.employee_id || '" does not exist.');
			END IF;
			
			--Check whether the name matches the employee ID
			SELECT COUNT(*) INTO v_emp_match_count FROM md_employees e WHERE TRIM(e.HCM_PERSON_NUMBER) = TRIM(rec.employee_id)
			AND UPPER(TRIM(e.EMP_FIRST_NAME))|| ' ' ||UPPER(TRIM(e.EMP_LAST_NAME)) = UPPER(TRIM(rec.employee_name));
			IF v_emp_match_count = 0 THEN
				raise_application_error(-20010, 'Row ' || rec.seq_id || ': Employee Name does not match Employee ID "' || rec.employee_id || '".');
			END IF;
	
			--Validate Termination Date when provided
			IF TRIM(rec.termination_date) IS NOT NULL AND VALIDATE_CONVERSION(TRIM(rec.termination_date) AS DATE,'FXYYYY-MM-DD') = 0 THEN
				raise_application_error(-20011, 'Row ' || rec.seq_id || ': Invalid Termination Date. Expected format: DD-MM-YYYY.');
			END IF;
			
			--Validate Employee Agreement Date when provided
			IF TRIM(rec.employee_agreement_date) IS NOT NULL AND VALIDATE_CONVERSION(TRIM(rec.employee_agreement_date) AS DATE,'FXYYYY-MM-DD' ) = 0 THEN
				raise_application_error(-20012, 'Row ' || rec.seq_id || ': Invalid Employee Agreement Date. Expected format: DD-MM-YYYY.');
			END IF;
			
			--HR_letter_sent must be either Y or N
			IF TRIM(rec.hr_letter_sent) IS NULL OR TRIM(rec.hr_letter_sent) NOT IN ('Y', 'N') THEN
				raise_application_error(-20013, 'Row ' || rec.seq_id || ': HR Letter Sent must be Y or N.');
			END IF;
			
			--INFORMED_LEGAL must be either Y or N
			IF TRIM(rec.informed_legal) IS NULL OR TRIM(rec.informed_legal) NOT IN ('Y', 'N') THEN
				raise_application_error(-20014, 'Row ' || rec.seq_id || ': Informed Legal must be Y or N.');
			END IF;
			
			--is_401k must be either Y or N
			IF TRIM(rec.is_401k) IS NULL OR TRIM(rec.is_401k) NOT IN ('Y', 'N') THEN
				raise_application_error(-20015, 'Row ' || rec.seq_id || ': Is 401K must be Y or N.');
			END IF;
			
			--initial_gross_amount_lc must be numeric and greater than zero
			IF VALIDATE_CONVERSION(TRIM(rec.initial_gross_amount_lc) AS NUMBER ) = 0 THEN
				raise_application_error(-20016, 'Row ' || rec.seq_id || ': Initial Gross Amount LC must be a valid number.');
			ELSE
				v_gross_amount := TO_NUMBER(TRIM(rec.initial_gross_amount_lc));
				IF v_gross_amount <= 0 THEN
				raise_application_error(-20017, 'Row ' || rec.seq_id || ': Initial Gross Amount LC must be greater than zero.');
				END IF;
			END IF;
			
			--cross_tax_year_net_amount must be numeric
			IF TRIM(rec.cross_tax_year_net_amount) IS NOT NULL AND VALIDATE_CONVERSION(TRIM(rec.cross_tax_year_net_amount) AS NUMBER ) = 0 THEN
				raise_application_error(-20018, 'Row ' || rec.seq_id || ': Cross Tax Year Net Amount must be a valid number.');
			END IF;
			
			--Length of report refrence should be less than 1000
			IF Length(REC.report_reference) > 1000 THEN
				raise_application_error(-20019, 'Row ' || rec.seq_id || ': Length of Report Reference should not exceed 1000 characters.');
			END IF;
			
			--Check if Personal Email address is valid
			IF NOT regexp_like(REC.PERSONAL_EMAIL_ADDRESS, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' ) THEN
				raise_application_error(-20020, 'Row ' || rec.seq_id || ': Please enter a valid personal email address.');
			END IF;
			
			--Status of incident should not be closed.
			IF UPPER(TRIM(REC.PAYROLL_STATUS)) LIKE 'CLOSED%' THEN
				raise_application_error(-20021, 'Row ' || rec.seq_id || ': A new incident cannot be uploaded with a Closed status. Closure must follow recovery or an approved write-off process.');
			END IF;
			
			SELECT  distinct region, currency_name, CURRENCY_CODE3 INTO V_REGION, V_CURRENCY, V_CURRENCY_CODE 
			FROM MD_COUNTRIES where country = REC.COUNTRY and NVL(deleted_sign,'N')  != 'Y' ;
			BEGIN
				SELECT EX_RATE INTO V_EXCHANGE_RATE FROM MD_EXCHANGE_RATES WHERE CURRENCY_CODE3 = V_CURRENCY_CODE AND 
				TO_DATE(TRIM(rec.overpayment_date), 'FXYYYY-MM-DD') BETWEEN DATE_START AND DATE_STOP;
			EXCEPTION when NO_DATA_FOUND THEN
				raise_application_error(-20022, 'Row ' || rec.seq_id || ': Exchange rate is not available for this country!');
			when too_many_rows then
				raise_application_error(-20022, 'Multiple exchange rates match the selected currency and date. Please contact support.');
			END;
			
			IF v_exchange_rate IS NULL OR v_exchange_rate <= 0 THEN
				raise_application_error(-20023, 'Row ' || rec.seq_id || ': A valid positive exchange rate is not available.');
			END IF;
			--Get compensation analyst
			V_COMENSATION_ANALYST_EMAIL := UPPER(TRIM(v('APP_USER')));
			IF V_COMENSATION_ANALYST_EMAIL IS NULL THEN
				raise_application_error(-20024, 'Row ' || rec.seq_id || ': Unable to determine the compensation analyst from the APEX session.');
			END IF;
			
			--Cross tax yera net amount should exist only for US country
			IF REC.COUNTRY!= 'US' AND TRIM(rec.cross_tax_year_net_amount) IS NOT NULL THEN
				raise_application_error(-20025, 'Row ' || rec.seq_id || ': Cross Tax Year Net Amount is applicable only to US incidents.');
			END IF;
			
			--If employee status is active, do  not allow to enter termination date
			select distinct CASE WHEN IS_ACTIVE = 'Y' THEN 'Active' else 'Terminated' end AS EMP_STATUS
			INTO V_EMPLOYEE_STATUS
			from md_Employees WHERE trim(HCM_PERSON_NUMBER) = trim(REC.EMPLOYEE_ID);
			
			IF (V_EMPLOYEE_STATUS = 'Active' and REC.termination_date IS NOT NULL) then
				raise_application_error(-20026, 'Row ' || rec.seq_id || ': This employee is active. A termination date cannot be entered for an active employee.');
			END IF;
			
			-- Check whether the employee belongs to the selected country.
			SELECT COUNT(*)	INTO v_emp_match_count FROM md_employees e 
			JOIN md_countries c ON c.country_code2 = e.country 
			WHERE TRIM(e.hcm_person_number) = TRIM(rec.employee_id) 
			AND UPPER(TRIM(c.country)) = UPPER(TRIM(rec.country))
			AND NVL(c.deleted_sign, 'N') != 'Y';
			
			IF v_emp_match_count = 0 THEN
				raise_application_error(-20027, 'Row ' || rec.seq_id || ': Employee ID "' || TRIM(rec.employee_id) || '" does not belong to country "' || TRIM(rec.country) || '".');
			END IF;
		END LOOP;
		
		v_seq_id :=0;
		--Now loop again to insert the records
		FOR REC IN (SELECT seq_id,
				c001 AS overpayment_date,
				c002 AS payroll_status,
				c003 AS source,
				c004 AS overpayment_type,
				c005 AS country,
				c006 AS employee_id,
				c007 AS employee_name,
				c008 AS termination_date,
				c009 AS personal_email_address,
				c010 AS employee_agreement_date,
				c011 AS initial_gross_amount_lc,
				c012 AS hr_letter_sent,
				c013 AS informed_legal,
				c014 AS is_401k,
				c015 AS cross_tax_year_net_amount,
				c016 AS report_reference,
				CLOB001 AS comments
			FROM apex_collections
			WHERE collection_name = 'PORT_INCIDENT' ORDER BY SEQ_ID
		)
		LOOP
			v_seq_id := rec.seq_id;
		
			--Compute the year, Aging
			V_FY_YEAR := 'FY' || to_char(to_date(REC.OVERPAYMENT_DATE, 'FXYYYY-MM-DD'), 'YY');
			V_AGING := TRUNC(SYSDATE) - to_date(REC.OVERPAYMENT_DATE, 'FXYYYY-MM-DD'); 
	
			--Set Aging category
			select case
			when to_number(V_AGING) between 0 and 60 then '0-60'
			when to_number(V_AGING) between 61 and 90 then '61-90'
			when to_number(V_AGING) > 90 then '90+'
			end INTO V_AGING_CATEGORY from dual;
	
			--Set Region, Currency code
			SELECT  distinct region, currency_name, CURRENCY_CODE3 INTO V_REGION, V_CURRENCY, V_CURRENCY_CODE 
			FROM MD_COUNTRIES where country = REC.COUNTRY and NVL(deleted_sign,'N')  != 'Y' ;
			
			--Set Employee name, status, hire Date
			select distinct EMP_FIRST_NAME|| ' ' ||EMP_LAST_NAME AS EMP_NAME,
			CASE WHEN IS_ACTIVE = 'Y' THEN 'Active' else 'Terminated' end AS EMP_STATUS,
			to_char(hire_date, 'MM-DD-YYYY') AS HIRE_DATE,
			EMP_EMAIL_ADDRESS , LEGAL_ENTITY_NAME
			INTO V_EMPLOYEE_NAME, V_EMPLOYEE_STATUS, V_HIRE_DATE, V_EMPLOYEE_eMAIL_ADDRESS, V_LEGAL_ENTITY_NAME
			from md_Employees 
			WHERE trim(HCM_PERSON_NUMBER) = trim(REC.EMPLOYEE_ID);
					
			--Get exchange rate
			SELECT EX_RATE INTO V_EXCHANGE_RATE FROM MD_EXCHANGE_RATES WHERE CURRENCY_CODE3 = V_CURRENCY_CODE AND 
			TO_DATE(TRIM(rec.overpayment_date), 'FXYYYY-MM-DD') BETWEEN DATE_START AND DATE_STOP;
			
			--Compute Initial amount in USD
			V_INITIAL_AMOUNT_USD:=  nvl(REC.INITIAL_GROSS_AMOUNT_LC,0) / V_EXCHANGE_RATE;
			
			--Get compensation analyst
			V_COMENSATION_ANALYST_EMAIL := UPPER(TRIM(v('APP_USER')));
			
			--Get Manager email address (TO)
			select MANAGER_EMAIL_ADDRESS into V_TO from md_Employees where lower(EMP_EMAIL_ADDRESS) = TRIM(lower(V_COMENSATION_ANALYST_EMAIL));
			
			--Insert the RECORD
			insert into port (
				aging,
				aging_category,
				comments,
				country,
				cross_tax_year_net_amount,
				currency,
				employee_agreement_date,
				employee_email_address,
				employee_id,
				employee_name,
				employee_status,
				fy_year,
				hire_date,
				hr_letter_sent_flag,
				informed_legal_flag,
				is_401k,
				is_void_flag,
				overpayment_date,
				overpayment_type,
				payroll_status,
				personal_email_address,
				region,
				report_reference,
				source,
				termination_date,
				initial_gross_amount_lc,
				created_by,
				created_on,
				compensation_analyst_email,
				initial_gross_amount_usd,
				CURRENCY_CODE,
				EX_RATE,
				ENTITY,
				UPDATED_by,
				UPDATED_on
			)
			values (
				V_AGING,
				V_AGING_CATEGORY,
				REC.COMMENTS,
				TRIM(REC.COUNTRY),
				REC.CROSS_TAX_YEAR_NET_AMOUNT,
				V_CURRENCY,
				TO_DATE(TRIM(rec.employee_agreement_date), 'FXYYYY-MM-DD'),
				V_EMPLOYEE_EMAIL_ADDRESS,
				REC.EMPLOYEE_ID,
				V_EMPLOYEE_NAME,
				V_EMPLOYEE_STATUS,
				V_FY_YEAR,
				V_HIRE_DATE,
				nvl(REC.HR_LETTER_SENT, 'N'),
				nvl(REC.INFORMED_LEGAL, 'N'),
				nvl(REC.IS_401K, 'N'),
				'N',
				TO_DATE(TRIM(rec.overpayment_date), 'FXYYYY-MM-DD'),
				TRIM(REC.OVERPAYMENT_TYPE),
				TRIM(REC.PAYROLL_STATUS),
				REC.personal_email_address,
				V_REGION,
				REC.REPORT_REFERENCE,
				TRIM(REC.SOURCE),
				TO_DATE(TRIM(rec.TERMINATION_DATE), 'FXYYYY-MM-DD'),
				REC.INITIAL_GROSS_AMOUNT_LC,
				V_COMENSATION_ANALYST_EMAIL,
				systimestamp,
				V_COMENSATION_ANALYST_EMAIL,
				V_INITIAL_AMOUNT_USD,
				V_CURRENCY_CODE,
				V_EXCHANGE_RATE,
				V_LEGAL_ENTITY_NAME,
				V_COMENSATION_ANALYST_EMAIL,
				systimestamp
			)
			returning port_id into V_PORT_ID;
			v_created_count := v_created_count + 1;
			
			port_pkg.sendmail(
				p_to => V_TO,
				p_cc => TRIM(V_COMENSATION_ANALYST_EMAIL),
				p_app_id => UPPER(TRIM(v('APP_ID'))),
				p_app_name => 'PORT', 
				p_header => 'PORT Incident Created',
				p_title => 'PORT Incident Created', 
				p_text =>'A new PORT incident <b>' || V_PORT_ID || '</b> has been created.',
				p_port_id => V_PORT_ID,
				p_button_text => 'View Incident');
		
			--If Source is GCA and amount is under threshold, close the case
			IF  (V_INITIAL_AMOUNT_USD < 1000 AND TRIM(REC.SOURCE) = 'GCA') THEN
				insert into port_transaction (
					port_id,
					currency,
					is_void,
					lc_to_usd_ex_rate,
					recovery_method,
					transaction_amount_lc,
					transaction_amount_usd,
					transaction_comments,
					transaction_date,
					transaction_type)
				values (
					v_PORT_ID,
					V_CURRENCY,
					'N',
					V_EXCHANGE_RATE,
					'Write-Off',
					REC.INITIAL_GROSS_AMOUNT_LC,
					V_INITIAL_AMOUNT_USD,
					'System write-off as initial gross amount USD is less than 1000',
					SYSDATE,
					'Payroll write off'
				);
				
				UPDATE PORT SET PAYROLL_STATUS = 'Closed - Under threshold' WHERE PORT_ID = V_PORT_ID;
				--Increase the counter of incidents written-off
				v_threshold_writeoff_count := v_threshold_writeoff_count + 1;
			END IF;
		END LOOP;
		
		apex_application.g_print_success_message := v_created_count || ' incident(s) created successfully.';
		
		IF v_threshold_writeoff_count > 0 THEN
			apex_application.g_print_success_message := apex_application.g_print_success_message 
				|| ' Automatic write-off and closure applied to ' || v_threshold_writeoff_count || ' GCA incident(s) with an initial USD amount below 1,000.';
		END IF;
	
		EXCEPTION
		WHEN OTHERS THEN
			v_error_code := SQLCODE;
			v_error_message :=
				'Original error: ' || SQLERRM ||
				CHR(10) || 'Collection: ' || p_collection_name ||
				CHR(10) || 'Collection sequence: ' || NVL(TO_CHAR(v_seq_id), 'N/A') ||
				CHR(10) || 'Error stack:' ||
				CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||
				CHR(10) || 'Error backtrace:' ||
				CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
	
			BEGIN
				port_pkg.port_log_error(
					p_sender        => 'VALIDATE_INCIDENTS: Incident Bulk Upload',
					p_error_code    => v_error_code,
					p_error_message => v_error_message,
					p_level         => 'ERROR',
					p_pkg_version   =>  c_pkg_version,
					p_proc_version  =>  c_proc_version
				);
			EXCEPTION
				WHEN OTHERS THEN
					NULL; 
			END;
			RAISE; -- Return the original error to the caller.
	
	END VALIDATE_INCIDENTS;
	
	
	PROCEDURE VALIDATE_ACTIONS (p_collection_name IN VARCHAR2) AS
	/** used for bulk upload of actions
    2026.11.26 - 1.0 - Pragya Kapoor - create procedure
    **/
		c_proc_version constant varchar2(5 char) := '1.0';
		v_upload_duplicate_count number;
		v_seq_id        NUMBER;
		v_error_code    NUMBER;
		v_error_message VARCHAR2(32767);
		v_created_count NUMBER := 0;
		v_port_id_count number;
		V_PORT_VOID_COUNT NUMBER;
		V_PORT_CLOSED_COUNT NUMBER;
		V_ACTION_TYPE NUMBER;
		V_ACTION_CHANNEL NUMBER;
	BEGIN
		--Check if duplicates within the file
		SELECT COUNT(*) INTO v_upload_duplicate_count
		FROM (
			SELECT  ac.c001, ac.c002, ac.c003
			FROM apex_collections ac
			WHERE ac.collection_name = 'PORT_ACTIONS' 
			GROUP BY ac.c001, ac.c002, ac.c003
			HAVING COUNT(*) > 1
		);
		IF v_upload_duplicate_count > 0 THEN
			raise_application_error(-20001, 'The upload contains duplicate action type and date for the same PORT ID. Please remove the duplicates.');
		END IF;
		
		IF apex_collection.collection_member_count(p_collection_name => 'PORT_ACTIONS') = 0 THEN
			raise_application_error(-20001, 'There are no records in the file.');
		END IF;
		
		FOR REC IN (SELECT seq_id,
				c001 AS PORT_ID,
				c002 AS ACTION_TYPE,
				c003 AS ACTION_DATE,
				c004 AS ACTION_CHANNEL,
				CLOB001 AS ACTION_COMMENTS
			FROM apex_collections
			WHERE collection_name = 'PORT_ACTIONS' ORDER BY SEQ_ID
		)
		LOOP
			v_seq_id := rec.seq_id;
			
			--Check if mandatory fields are blank
			IF TRIM(REC.PORT_ID) IS NULL THEN 
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': PORT ID cannot be empty'); 
			ELSIF TRIM(rec.ACTION_TYPE) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Action Type cannot be empty'); 
			ELSIF TRIM(rec.ACTION_DATE) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Action Date cannot be empty');
			ELSIF TRIM(rec.ACTION_CHANNEL) IS NULL THEN
				raise_application_error(-20002, 'Row ' || rec.seq_id || ': Action Channel cannot be empty');
			END IF;
	
			--Check if valid action type
			SELECT COUNT(*) INTO V_ACTION_TYPE FROM port_lovs WHERE lov_type = 'ACTION_TYPE' AND is_deleted = 'N' AND parameter = TRIM(REC.ACTION_TYPE);
			IF V_ACTION_TYPE = 0  THEN
				raise_application_error(-20003, 'Row ' || rec.seq_id || ': Invalid Action Type!');
			END IF;
			
			--CHECK IF action date is a valid Date
			IF VALIDATE_CONVERSION(TRIM(rec.ACTION_DATE) AS DATE, 'FXYYYY-MM-DD', 'NLS_DATE_LANGUAGE=English') = 0 THEN
				raise_application_error(-20004, 'Row ' || rec.seq_id || ': Invalid Action Date. Expected format: DD-MM-YYYY.');
			END IF;
			
			--Action Date should not be greater than SYSDATE
			IF to_date(REC.ACTION_DATE, 'FXYYYY-MM-DD') > SYSDATE then
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': The action date cannot be later than today’s date.');
			END IF;
			
			--Check if valid action Channel
			SELECT COUNT(*) INTO V_ACTION_CHANNEL FROM port_lovs WHERE lov_type = 'ACTION_CHANNEL' AND is_deleted = 'N' AND parameter = TRIM(REC.ACTION_CHANNEL);
			IF V_ACTION_CHANNEL = 0 THEN
				raise_application_error(-20006, 'Row ' || rec.seq_id || ': Invalid Action Channel!');
			END IF;
			
			--Check if PORT_ID is a number
			IF VALIDATE_CONVERSION(TRIM(rec.PORT_ID) AS NUMBER) = 0 THEN
				raise_application_error(-20007, 'Row ' || rec.seq_id || ': PORT ID must be numeric.');
			END IF;
			
			--PORT ID should be whole number
			IF NOT REGEXP_LIKE(TRIM(rec.port_id), '^[0-9]+$') THEN
				raise_application_error(-20008, 'Row ' || rec.seq_id || ': PORT ID must be a positive whole number.');
			END IF;
			
			--Check if PORT ID exists 
			SELECT COUNT(*) INTO v_port_id_count FROM PORT P WHERE TRIM(P.PORT_ID ) = TRIM(rec.PORT_ID);
			IF v_port_id_count = 0 THEN
				raise_application_error(-20009, 'Row ' || rec.seq_id || ': PORT ID "' || rec.PORT_ID || '" does not exist.');
			END IF;
	
			--Check if port id is marked as void
			SELECT COUNT(*) INTO V_PORT_VOID_COUNT FROM PORT P WHERE TRIM(P.PORT_ID ) = TRIM(rec.PORT_ID) AND is_void_flag = 'Y';
			IF V_PORT_VOID_COUNT > 0 THEN
				raise_application_error(-20010, 'Row ' || rec.seq_id || ': PORT ID "' || rec.PORT_ID || '" has been marked as void. Cannot add actions against this incident!');
			END IF;
			
			--Check if the status of port id is closed
			SELECT COUNT(*) INTO V_PORT_CLOSED_COUNT FROM PORT P WHERE TRIM(P.PORT_ID ) = TRIM(rec.PORT_ID) and UPPER(PAYROLL_STATUS) LIKE UPPER('CLOSED%');
			IF V_PORT_CLOSED_COUNT > 0 THEN
				raise_application_error(-20011, 'Row ' || rec.seq_id || ': PORT ID "' || rec.PORT_ID || '" has been marked as Closed. Cannot add actions against this incident!');
			END IF;
		
		END LOOP;
		
		v_seq_id := 0;
		--Now loop again to insert the records
		FOR REC IN (SELECT seq_id,
				c001 AS PORT_ID,
				c002 AS ACTION_TYPE,
				c003 AS ACTION_DATE,
				c004 AS ACTION_CHANNEL,
				CLOB001 AS ACTION_COMMENTS
			FROM apex_collections
			WHERE collection_name = 'PORT_ACTIONS' ORDER BY SEQ_ID
		)
		LOOP
			v_seq_id := rec.seq_id;
		
			--Insert the Action
			insert into port_action (
				port_id,
				action_channel,
				action_comments,
				action_date,
				action_type
			)
			values (
				REC.PORT_ID,
				TRIM(REC.ACTION_CHANNEL),
				REC.ACTION_COMMENTS,
				TO_DATE(TRIM(rec.ACTION_DATE), 'FXYYYY-MM-DD'),
				TRIM(REC.ACTION_TYPE)
			);
			v_created_count := v_created_count + 1;
		
		END LOOP;
		
		apex_application.g_print_success_message := v_created_count || ' action(s) created successfully.';
	
		EXCEPTION
		WHEN OTHERS THEN
			v_error_code := SQLCODE;
			v_error_message :=
				'Original error: ' || SQLERRM ||
				CHR(10) || 'Collection: ' || p_collection_name ||
				CHR(10) || 'Collection sequence: ' || NVL(TO_CHAR(v_seq_id), 'N/A') ||
				CHR(10) || 'Error stack:' ||
				CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||
				CHR(10) || 'Error backtrace:' ||
				CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
	
			BEGIN
				port_pkg.port_log_error(
					p_sender        => 'VALIDATE_ACTIONS: Actions Bulk Upload',
					p_error_code    => v_error_code,
					p_error_message => v_error_message,
					p_level         => 'ERROR',
					p_pkg_version   => c_pkg_version,
					p_proc_version  => c_proc_version
				);
			EXCEPTION
				WHEN OTHERS THEN
					NULL; 
			END;
			RAISE; -- Return the original error to the caller.
	
	END VALIDATE_ACTIONS;
    
	
	PROCEDURE VALIDATE_TRANSACTIONS (p_collection_name IN VARCHAR2) AS
	/** used for bulk upload of transactions
    2026.11.26 - 1.0 - Pragya Kapoor - create procedure
    **/
		c_proc_version constant varchar2(5 char) := '1.0';
		v_upload_duplicate_count number;
		v_seq_id        NUMBER;
		v_error_code    NUMBER;
		v_error_message VARCHAR2(32767);
		v_created_count NUMBER := 0;
		V_TRANSACTION_TYPE NUMBER;
		V_RECOVERY_METHOD number;
		v_port_id_count NUMBER;
		V_PORT_VOID_COUNT number;
		V_PORT_CLOSED_COUNT number;
		V_EXCHANGE_RATE NUMBER;
		V_NOT_RECOVERABLE_LC NUMBER;
		V_PAYROLL_CUMULATIVE_RECOVERY_LC NUMBER;
		V_PAYROLL_CORRECTIONS_LC NUMBER;
		V_INITIAL_GROSS_AMOUNT_LC NUMBER;
		V_REMAINING_GROSS_AMOUNT_LC number;
		V_NEW_NOT_RECOVERABLE_LC NUMBER;
		V_NEW_PAYROLL_CUMULATIVE_RECOVERY_LC NUMBER;
		V_NEW_PAYROLL_CORRECTIONS_LC NUMBER;
		V_NEW_REMAINING_GROSS_AMOUNT_LC number;
		V_OVERPAYMENT_DATE DATE;
		V_CURRENCY VARCHAR2(200);
		V_CURRENCY_CODE VARCHAR2(100);
		V_LOB_WRITEOFF NUMBER;
		V_PAYROLL_WRITEOFF NUMBER;
		V_TO varchar2(500);
		V_CC varchar2(500);
		V_COMPENSATION_ANALYST VARCHAR2(500);
		V_TEXT VARCHAR2(500);
		v_transaction_AMOUNT_usd NUMBER;
		
		-- Running balances for incidents included in this upload.
		TYPE t_balance_map IS TABLE OF NUMBER INDEX BY VARCHAR2(100);
		v_upload_balance t_balance_map;
		v_port_key       VARCHAR2(100);
	
	BEGIN
		SAVEPOINT port_transaction_upload;
		IF NOT apex_collection.collection_exists(p_collection_name => 'PORT_TRANSACTIONS') THEN
			raise_application_error(-20001, 'Some error occured! Please upload the file again.');
		END IF;
		--Check if duplicates within the file
		SELECT COUNT(*) INTO v_upload_duplicate_count
		FROM (
			SELECT  ac.c001, ac.c002, ac.c003, ac.c004, TO_CHAR(TO_NUMBER(TRIM(ac.c005)), 'TM9')
			FROM apex_collections ac
			WHERE ac.collection_name = 'PORT_TRANSACTIONS' 
			GROUP BY ac.c001, ac.c002, ac.c003, ac.c004, TO_CHAR(TO_NUMBER(TRIM(ac.c005)), 'TM9') 
			HAVING COUNT(*) > 1
		);
		IF v_upload_duplicate_count > 0 THEN
			raise_application_error(-20002, 'The upload contains duplicate transaction type, transaction date, recovery method and transaction amount LC for the same PORT ID. Please remove the duplicates.');
		END IF;
	
		--Check if duplicates within the file: PORT ID, Write-off
		SELECT COUNT(*) INTO v_upload_duplicate_count
		FROM (
			SELECT  ac.c001, ac.c002
			FROM apex_collections ac
			WHERE ac.collection_name = 'PORT_TRANSACTIONS'  and ac.c002 IN ('LOB write off', 'Payroll write off')
			GROUP BY ac.c001, ac.c002
			HAVING COUNT(*) > 1
		);
		IF v_upload_duplicate_count > 0 THEN
			raise_application_error(-20003, 'The upload contains multiple write-offs of the same type for a single PORT ID. Please remove the duplicates.');
		END IF;
			
		IF apex_collection.collection_member_count(p_collection_name => 'PORT_TRANSACTIONS') = 0 THEN
			raise_application_error(-20004, 'There are no records in the file.');
		END IF;
		
		FOR REC IN (SELECT seq_id,
				c001 AS PORT_ID,
				c002 AS TRANSACTION_TYPE,
				c003 AS TRANSACTION_DATE,
				c004 AS RECOVERY_METHOD,
				C005 as TRANSACTION_AMOUNT_LC,
				CLOB001 AS TRANSACTION_COMMENTS
			FROM apex_collections
			WHERE collection_name = 'PORT_TRANSACTIONS' ORDER BY SEQ_ID
		)
		LOOP
			v_seq_id := rec.seq_id;
			
			--Check if mandatory fields are blank
			IF TRIM(REC.PORT_ID) IS NULL THEN 
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': PORT ID cannot be empty'); 
			ELSIF TRIM(rec.TRANSACTION_TYPE) IS NULL THEN
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': Transaction Type cannot be empty'); 
			ELSIF TRIM(rec.TRANSACTION_DATE) IS NULL THEN
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': Transaction Date cannot be empty');
			ELSIF TRIM(rec.RECOVERY_METHOD) IS NULL THEN
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': Recovery Method cannot be empty');
			ELSIF TRIM(REC.TRANSACTION_AMOUNT_LC) IS NULL THEN
				raise_application_error(-20005, 'Row ' || rec.seq_id || ': Transaction Amount LC cannot be empty');		
			END IF;
	
			--Check if valid Transaction type
			SELECT COUNT(*) INTO V_TRANSACTION_TYPE FROM port_lovs WHERE lov_type = 'TRANSACTION_TYPE' AND is_deleted = 'N' AND parameter = REC.TRANSACTION_TYPE;
			IF V_TRANSACTION_TYPE = 0  THEN
				raise_application_error(-20006, 'Row ' || rec.seq_id || ': Invalid Transaction Type!');
			END IF;
			
			--CHECK IF Transaction date is a valid Date
			IF VALIDATE_CONVERSION(TRIM(rec.TRANSACTION_DATE) AS DATE, 'FXYYYY-MM-DD', 'NLS_DATE_LANGUAGE=English') = 0 THEN
				raise_application_error(-20007, 'Row ' || rec.seq_id || ': Invalid Transaction Date. Expected format: DD-MM-YYYY.');
			END IF;
			
			--Transaction Date should not be greater than SYSDATE
			IF to_date(REC.TRANSACTION_DATE, 'FXYYYY-MM-DD') > SYSDATE then
				raise_application_error(-20008, 'Row ' || rec.seq_id || ': The transaction date cannot be later than today’s date.');
			END IF;
			
			--Check if valid recovery method
			SELECT COUNT(*) INTO V_RECOVERY_METHOD FROM port_lovs WHERE lov_type = 'RECOVERY_METHOD' AND is_deleted = 'N' AND parameter = REC.RECOVERY_METHOD;
			IF V_RECOVERY_METHOD = 0 THEN
				raise_application_error(-20009, 'Row ' || rec.seq_id || ': Invalid Recovery Method!');
			END IF;
			
			--Check if TRANSACTION_AMOUNT_LC is a number
			IF VALIDATE_CONVERSION(TRIM(rec.TRANSACTION_AMOUNT_LC) AS NUMBER) = 0 THEN
				raise_application_error(-20010, 'Row ' || rec.seq_id || ': Transaction Amount LC must be numeric.');
			END IF;
			
			--Check if PORT_ID is a number
			IF VALIDATE_CONVERSION(TRIM(rec.PORT_ID) AS NUMBER) = 0 THEN
				raise_application_error(-20011, 'Row ' || rec.seq_id || ': PORT ID must be numeric.');
			END IF;
			
			--PORT ID should be whole number
			IF NOT REGEXP_LIKE(TRIM(rec.port_id), '^[0-9]+$') THEN
				raise_application_error(-20012, 'Row ' || rec.seq_id || ': PORT ID must be a positive whole number.');
			END IF;
			
			--Check if PORT ID exists 
			SELECT COUNT(*) INTO v_port_id_count FROM PORT P WHERE TRIM(P.PORT_ID ) = TRIM(rec.PORT_ID);
			IF v_port_id_count = 0 THEN
				raise_application_error(-20013, 'Row ' || rec.seq_id || ': PORT ID "' || rec.PORT_ID || '" does not exist.');
			END IF;
	
			--Check if port id is marked as void
			SELECT COUNT(*) INTO V_PORT_VOID_COUNT FROM PORT P WHERE TRIM(P.PORT_ID ) = TRIM(rec.PORT_ID) AND is_void_flag = 'Y';
			IF V_PORT_VOID_COUNT > 0 THEN
				raise_application_error(-20014, 'Row ' || rec.seq_id || ': PORT ID "' || rec.PORT_ID || '" has been marked as void. Cannot add transactions against this incident!');
			END IF;
			
			--Check if the status of port id is closed
			SELECT COUNT(*) INTO V_PORT_CLOSED_COUNT FROM PORT P WHERE TRIM(P.PORT_ID ) = TRIM(rec.PORT_ID) and trim(UPPER(PAYROLL_STATUS)) LIKE UPPER('CLOSED%');
			IF V_PORT_CLOSED_COUNT > 0 THEN
				raise_application_error(-20015, 'Row ' || rec.seq_id || ': PORT ID "' || rec.PORT_ID || '" has been marked as Closed. Cannot add transactions against this incident!');
			END IF;
			
			--Transaction amount must be greater than 0 for write-off and recovery
			if REC.TRANSACTION_TYPE in ('Payroll Gross Recovered', 'LOB write off', 'Payroll write off')  and to_number(REC.TRANSACTION_AMOUNT_LC) <= 0 then
				raise_application_error(-20016,  'Row ' || rec.seq_id || ': Transaction amount  must be greater than zero.');
			end if;
			
			-- Zero is not allowed for any transaction type.
			IF TO_NUMBER(TRIM(rec.transaction_amount_lc)) = 0 THEN
				raise_application_error(-20017, 'Row ' || rec.seq_id || ': Transaction Amount LC cannot be zero.');
			END IF;
			
			--Check if transaction of type payroll write-off already exists
			SELECT COUNT(*) INTO V_PAYROLL_WRITEOFF FROM PORT_TRANSACTION WHERE PORT_ID = REC.PORT_ID AND TRANSACTION_TYPE = 'Payroll write off' AND NVL(IS_VOID, 'N') != 'Y';
			IF REC.TRANSACTION_TYPE = 'Payroll write off' and V_PAYROLL_WRITEOFF > 0 THEN	
				raise_application_error(-20018, 'Row ' || rec.seq_id || ': There is already a transaction of type "Payroll write off" against this incident (PORT ID: .' || REC.PORT_ID||'). If there is more amount which is to be wriiten-off under this category, Please edit the previous transaction.');
			END IF;
		
			--Check if transaction of type LOB write-off already exists
			SELECT COUNT(*) INTO V_LOB_WRITEOFF FROM PORT_TRANSACTION WHERE PORT_ID = REC.PORT_ID AND TRANSACTION_TYPE = 'LOB write off' AND NVL(IS_VOID, 'N') != 'Y';
			IF REC.TRANSACTION_TYPE = 'LOB write off' and V_LOB_WRITEOFF > 0 THEN	
				raise_application_error(-20019, 'Row ' || rec.seq_id || ': There is already a transaction of type "LOB write off" against this incident (PORT ID: .' || REC.PORT_ID||'). If there is more amount which is to be wriiten-off under this category, Please edit the previous transaction.');
			END IF;
			
			--Fetch initial amount
			SELECT INITIAL_GROSS_AMOUNT_LC INTO V_INITIAL_GROSS_AMOUNT_LC FROM PORT WHERE PORT_ID = REC.PORT_ID;   
			
			--compute remaining amount for the incident
			select 
				SUM(CASE WHEN TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off')  AND 
				(TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = 'Approved')) THEN TRANSACTION_AMOUNT_LC END ) AS V_NOT_RECOVERABLE_LC,
				SUM(CASE WHEN TRANSACTION_TYPE IN ('Payroll Gross Recovered') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,
				SUM(CASE WHEN TRANSACTION_TYPE IN ('Payroll Correction') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CORRECTIONS_LC
				INTO V_NOT_RECOVERABLE_LC, V_PAYROLL_CUMULATIVE_RECOVERY_LC, V_PAYROLL_CORRECTIONS_LC
				FROM PORT_TRANSACTION
			WHERE PORT_ID = REC.PORT_ID AND  NVL(IS_VOID, 'N') ! ='Y';
			V_REMAINING_GROSS_AMOUNT_LC := V_INITIAL_GROSS_AMOUNT_LC - NVL(V_NOT_RECOVERABLE_LC,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + NVL(V_PAYROLL_CORRECTIONS_LC,0);
	
			v_port_key := TO_CHAR(TO_NUMBER(TRIM(rec.PORT_ID)), 'TM9');
			
			--Check if this PORT_ID exists in this uploaded file.
			IF v_upload_balance.EXISTS (v_port_key) then
				V_REMAINING_GROSS_AMOUNT_LC := v_upload_balance(v_port_key);
				--Amount should not exceed remaining balance
				if REC.TRANSACTION_TYPE in ('Payroll Gross Recovered', 'LOB write off', 'Payroll write off')  and to_number(REC.TRANSACTION_AMOUNT_LC) > to_number(V_REMAINING_GROSS_AMOUNT_LC) then
					raise_application_error(-20020, 'Row ' || rec.seq_id || ': Transaction amount exceeds the remaining balance for PORT ID ' || REC.PORT_ID || ', after considering earlier rows in this upload.');
				end if;	
				
				--IF this PORT ID did not exist in the file before , Amount should not exceed remaining balance
			ELSIF REC.TRANSACTION_TYPE in ('Payroll Gross Recovered', 'LOB write off', 'Payroll write off')  and to_number(REC.TRANSACTION_AMOUNT_LC) > to_number(V_REMAINING_GROSS_AMOUNT_LC) then
					raise_application_error(-20021, 'Row ' || rec.seq_id || ': Transaction amount exceeds the remaining balance.');
			end if;	
	
			select 
			CASE WHEN REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off') THEN REC.TRANSACTION_AMOUNT_LC END AS V_NOT_RECOVERABLE_LC,
			CASE WHEN REC.TRANSACTION_TYPE IN ('Payroll Gross Recovered') THEN REC.TRANSACTION_AMOUNT_LC END AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,
			CASE WHEN REC.TRANSACTION_TYPE IN ('Payroll Correction') THEN REC.TRANSACTION_AMOUNT_LC END AS V_PAYROLL_CORRECTIONS_LC
			INTO V_NEW_NOT_RECOVERABLE_LC, V_NEW_PAYROLL_CUMULATIVE_RECOVERY_LC, V_NEW_PAYROLL_CORRECTIONS_LC
			FROM DUAL;		
			
			--Check if this transaction results in a negative balance.
			V_NEW_REMAINING_GROSS_AMOUNT_LC := NVL(V_REMAINING_GROSS_AMOUNT_LC,0) - NVL(V_NEW_NOT_RECOVERABLE_LC,0) - NVL(V_NEW_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + nvl(V_NEW_PAYROLL_CORRECTIONS_LC,0);
			if V_NEW_REMAINING_GROSS_AMOUNT_LC < 0 then
				raise_application_error(-20022, 'Row ' || rec.seq_id || ': Transaction results in a negative remaining balance for port id: '||REC.PORT_ID);
			END IF;
			
			--Save the validated balance for later rows
			v_upload_balance(v_port_key) := v_new_remaining_gross_amount_lc;	
		END LOOP;
		
		v_seq_id := 0;
		
		--Insert the transaction
			FOR REC IN (SELECT seq_id,
				c001 AS PORT_ID,
				c002 AS TRANSACTION_TYPE,
				c003 AS TRANSACTION_DATE,
				c004 AS RECOVERY_METHOD,
				C005 as TRANSACTION_AMOUNT_LC,
				CLOB001 AS TRANSACTION_COMMENTS
			FROM apex_collections
			WHERE collection_name = 'PORT_TRANSACTIONS' ORDER BY SEQ_ID
		)
		LOOP
			v_seq_id := rec.seq_id;
			
			--Fetch initial amount amd compensation analyst
			SELECT INITIAL_GROSS_AMOUNT_LC, COMPENSATION_ANALYST_EMAIL 
			INTO V_INITIAL_GROSS_AMOUNT_LC, V_COMPENSATION_ANALYST
			FROM PORT WHERE PORT_ID = REC.PORT_ID;   
			
			--compute remaining amount for the incident
			select 
				SUM(CASE WHEN TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off')  AND 
				(TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = 'Approved')) THEN TRANSACTION_AMOUNT_LC END ) AS V_NOT_RECOVERABLE_LC,
				SUM(CASE WHEN TRANSACTION_TYPE IN ('Payroll Gross Recovered') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,
				SUM(CASE WHEN TRANSACTION_TYPE IN ('Payroll Correction') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CORRECTIONS_LC
				INTO V_NOT_RECOVERABLE_LC, V_PAYROLL_CUMULATIVE_RECOVERY_LC, V_PAYROLL_CORRECTIONS_LC
				FROM PORT_TRANSACTION
			WHERE PORT_ID = REC.PORT_ID AND  NVL(IS_VOID, 'N') ! ='Y';
			V_REMAINING_GROSS_AMOUNT_LC := V_INITIAL_GROSS_AMOUNT_LC - NVL(V_NOT_RECOVERABLE_LC,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + NVL(V_PAYROLL_CORRECTIONS_LC,0);
	
			v_port_key := TO_CHAR(TO_NUMBER(TRIM(rec.PORT_ID)), 'TM9');
			
			-- Amount should not exceed remaining balance
			IF REC.TRANSACTION_TYPE in ('Payroll Gross Recovered', 'LOB write off', 'Payroll write off')  and to_number(REC.TRANSACTION_AMOUNT_LC) > to_number(V_REMAINING_GROSS_AMOUNT_LC) then
				raise_application_error(-20023, 'Row ' || rec.seq_id || ': Transaction amount exceeds the remaining balance.');
			end if;	
	
			select 
			CASE WHEN REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off') THEN REC.TRANSACTION_AMOUNT_LC END AS V_NOT_RECOVERABLE_LC,
			CASE WHEN REC.TRANSACTION_TYPE IN ('Payroll Gross Recovered') THEN REC.TRANSACTION_AMOUNT_LC END AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,
			CASE WHEN REC.TRANSACTION_TYPE IN ('Payroll Correction') THEN REC.TRANSACTION_AMOUNT_LC END AS V_PAYROLL_CORRECTIONS_LC
			INTO V_NEW_NOT_RECOVERABLE_LC, V_NEW_PAYROLL_CUMULATIVE_RECOVERY_LC, V_NEW_PAYROLL_CORRECTIONS_LC
			FROM DUAL;		
			
			--Check if this transaction results in a negative balance.
			V_NEW_REMAINING_GROSS_AMOUNT_LC := NVL(V_REMAINING_GROSS_AMOUNT_LC,0) - NVL(V_NEW_NOT_RECOVERABLE_LC,0) - NVL(V_NEW_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + nvl(V_NEW_PAYROLL_CORRECTIONS_LC,0);
			if V_NEW_REMAINING_GROSS_AMOUNT_LC < 0 then
				raise_application_error(-20024, 'Row ' || rec.seq_id || ': Transaction results in a negative remaining balance.');
			END IF;
			
			--Fetch currency code, exchange rate
			SELECT DISTINCT currency, OVERPAYMENT_DATE, CURRENCY_CODE INTO V_CURRENCY, V_OVERPAYMENT_DATE, V_CURRENCY_CODE FROM port WHERE PORT_ID = REC.PORT_ID;
			
			SELECT EX_RATE INTO V_EXCHANGE_RATE FROM MD_EXCHANGE_RATES EX WHERE CURRENCY_CODE3= V_CURRENCY_CODE AND V_OVERPAYMENT_DATE BETWEEN DATE_START AND DATE_STOP;
	
			--compute amount in USD
			v_transaction_AMOUNT_usd := NVL(REC.TRANSACTION_AMOUNT_LC,0) / V_EXCHANGE_RATE;
			
			--Fetch V_TO
            IF REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off') and v_transaction_AMOUNT_usd <= 1000 THEN
                V_TO := V_COMPENSATION_ANALYST;
            ELSIF REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off') AND v_transaction_AMOUNT_usd > 1000 and v_transaction_AMOUNT_usd <= 10000 THEN 
                select MANAGER_EMAIL_ADDRESS into V_TO from md_Employees where lower(EMP_EMAIL_ADDRESS) = lower(V_COMPENSATION_ANALYST);
            ELSIF REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off') AND v_transaction_AMOUNT_usd > 10000 THEN 
                V_TO := 'adrian.apostoleanu@oracle.com' ;
            END IF;

            --Set cc
			V_CC := V_COMPENSATION_ANALYST;
            IF LOWER(TRIM(V_TO)) = LOWER(TRIM(V_CC)) THEN 
                V_CC:= NULL;
            ELSE 
                V_CC:= LOWER(TRIM(V_COMPENSATION_ANALYST));
            END IF;			 
	
			insert into port_transaction (
					port_id,
					currency,
					is_void,
					lc_to_usd_ex_rate,
					recovery_method,
					transaction_amount_lc,
					transaction_amount_usd,
					transaction_comments,
					transaction_date,
					transaction_type,
					MANAGER_APPROVAL_STATUS
				)
				values (
					REC.PORT_ID,
					V_CURRENCY,
					'N',
					V_EXCHANGE_RATE,
					REC.RECOVERY_METHOD,
					REC.TRANSACTION_AMOUNT_LC,
					v_transaction_AMOUNT_usd,
					REC.TRANSACTION_COMMENTS,
					TO_DATE(TRIM(rec.TRANSACTION_DATE), 'FXYYYY-MM-DD'),
					REC.TRANSACTION_TYPE,
					CASE WHEN REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off')  AND v_transaction_AMOUNT_usd > 1000  THEN 'Awaiting Approval' ELSE NULL end
				);
				
				IF REC.TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off')  then
					V_TEXT := CASE WHEN v_transaction_AMOUNT_usd <= 1000 THEN
								'A <b>'|| REC.TRANSACTION_TYPE ||'</b> of USD ' ||  v_transaction_AMOUNT_usd ||' has been added to the PORT incident <b>' || REC.PORT_ID || '</b>.'
							WHEN v_transaction_AMOUNT_usd > 1000 THEN
								'A <b>'|| REC.TRANSACTION_TYPE ||'</b> of USD ' ||  v_transaction_AMOUNT_usd ||' has been added to the PORT incident <b>' || REC.PORT_ID || '</b>. Kindly review and approve/reject it.'
							end;
					port_pkg.sendmail(
					p_to => V_TO,
					p_cc => V_CC,
					p_app_id => TRIM(v('APP_ID')),
					p_app_name => 'PORT', 
					p_header => 'PORT: Write-Off Created',
					p_title => 'PORT: Write-Off Created', 
					p_text => V_TEXT,
					p_port_id => REC.PORT_ID,
					p_button_text => 'View Write-Off');
				END IF;
			
			v_created_count := v_created_count + 1;
	
		END LOOP;
		-- All uploaded transactions have now been inserted. Recalculate balance for uploaded incidents
		FOR incident IN (
			SELECT p.PORT_ID, p.INITIAL_GROSS_AMOUNT_LC FROM PORT p
			WHERE EXISTS (
				SELECT 1 FROM apex_collections ac
				WHERE ac.collection_name = 'PORT_TRANSACTIONS' AND p.PORT_ID = TO_NUMBER(TRIM(ac.c001)))
		)
		LOOP
			SELECT incident.INITIAL_GROSS_AMOUNT_LC 
				- NVL(SUM(CASE WHEN TRANSACTION_TYPE IN ('LOB write off', 'Payroll write off')  
						AND (TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = 'Approved')) THEN TRANSACTION_AMOUNT_LC END),0) --V_NOT_RECOVERABLE_LC
				- NVL(SUM(CASE WHEN TRANSACTION_TYPE IN ('Payroll Gross Recovered') THEN TRANSACTION_AMOUNT_LC END),0) --PAYROLL_CUMULATIVE_RECOVERY_LC
				+ nvl(SUM(CASE WHEN TRANSACTION_TYPE IN ('Payroll Correction') THEN TRANSACTION_AMOUNT_LC END),0) --PAYroll Correction
			INTO V_REMAINING_GROSS_AMOUNT_LC FROM PORT_TRANSACTION
			WHERE PORT_ID = incident.PORT_ID AND NVL(IS_VOID, 'N') != 'Y';
		
			IF V_REMAINING_GROSS_AMOUNT_LC < 0 THEN
				raise_application_error(-20025, 'The final balance is negative for PORT ID ' || incident.PORT_ID || '.' );
			END IF;
		
			IF V_REMAINING_GROSS_AMOUNT_LC = 0 THEN
				UPDATE PORT SET PAYROLL_STATUS = 'Closed - Full recovery'
				WHERE PORT_ID = incident.PORT_ID AND NVL(IS_VOID_FLAG, 'N') != 'Y' AND UPPER(TRIM(NVL(PAYROLL_STATUS, 'Open')))  NOT LIKE 'CLOSED%';
			END IF;
		END LOOP;
		apex_application.g_print_success_message := v_created_count || ' transaction(s) created successfully.';
	
		EXCEPTION
		WHEN OTHERS THEN
			v_error_code := SQLCODE;
			v_error_message :=
				'Original error: ' || SQLERRM ||
				CHR(10) || 'Collection: ' || p_collection_name ||
				CHR(10) || 'Collection sequence: ' || NVL(TO_CHAR(v_seq_id), 'N/A') ||
				CHR(10) || 'Error stack:' ||
				CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||
				CHR(10) || 'Error backtrace:' ||
				CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
			ROLLBACK TO port_transaction_upload;
	
			BEGIN
				port_pkg.port_log_error(
					p_sender        => 'VALIDATE_TRANSACTIONS: Transactions Bulk Upload',
					p_error_code    => v_error_code,
					p_error_message => v_error_message,
					p_level         => 'ERROR',
					p_pkg_version   => c_pkg_version,
					p_proc_version  => c_proc_version
				);
			EXCEPTION
				WHEN OTHERS THEN
					NULL; 
			END;
			RAISE; -- Return the original error to the caller.
	
	END VALIDATE_TRANSACTIONS;
    
END PORT_PKG;
/