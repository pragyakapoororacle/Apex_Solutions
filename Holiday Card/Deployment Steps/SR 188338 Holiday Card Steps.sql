1. Create table HC_ILLNESS_APPROVAL_HR
  CREATE TABLE "HC_ILLNESS_APPROVAL_HR" 
   (	"EMAIL_ADDRESS" VARCHAR2(600 CHAR) NOT NULL ENABLE, 
	"IS_ACTIVE" VARCHAR2(5 CHAR), 
	 CONSTRAINT "HC_ILLNESS_APPROVAL_HR_PK" PRIMARY KEY ("EMAIL_ADDRESS")
  USING INDEX  ENABLE
   ) ;
   
2. Insert records in table HC_ILLNESS_APPROVAL_HR
	INSERT ALL
    INTO HC_ILLNESS_APPROVAL_HR 
        VALUES ('daniela.chirana@oracle.com', 'Y')
    INTO HC_ILLNESS_APPROVAL_HR 
        VALUES ('raluca.onoleata@oracle.com', 'Y')
    INTO HC_ILLNESS_APPROVAL_HR
        VALUES ('anca.mendea@oracle.com', 'Y')
    INTO HC_ILLNESS_APPROVAL_HR 
        VALUES ('roxana.tarus@oracle.com', 'Y')
 SELECT 1 FROM dual;

3. Add entry in HC_MAILS
insert into HC_MAILS VALUES('ILL_SUBMITTED', 'Confirm illness submission to User', 'Y', 19);
insert into HC_MAILS VALUES('INFORM_HR', 'Inform HR about new request', 'Y', 20);
insert into HC_MAILS VALUES('ILLNESS_CANC_CONFIRM_SUBMIT', 'Confirm Illness Cancel submission to User', 'Y', 21);
insert into HC_MAILS VALUES('ILLNESS_CANC_INFORM_HR', 'Inform HR about new Illness Cancel request', 'Y', 22);
insert into HC_MAILS VALUES('ILLNESS_CONFIRM_ACCEPT', 'Confirm to User his/her illness request is Accepted', 'Y', 23);
insert into HC_MAILS VALUES('ILLNESS_CONFIRM_REJECT', 'Confirm to User his/her illness request is Rejected', 'Y', 24);
insert into HC_MAILS VALUES('ILLNESS_INFORM_ALLOC', 'Inform Allocation Desk a illness request has been accpeted', 'Y', 25);

4. Insert 7 template for illness in HC_MAIL_TEXTS TABLE FOR ILL_SUBMITTED
 
5. insert into HC_MENU_ENTRIES VALUES ('HC_MANAGEMENT', 'HR_ILLNESS_PENDING_REQUESTS', 'Pending Illness Requests','AP', 'Y', 14, 42)

6. INSERT INTO HC_MENU_ACCESS VALUES('HR', 'HC_MANAGEMENT', 'HR_ILLNESS_PENDING_REQUESTS')

7. View: HC_MENU_ENTRIES_HCMNGT_VW.sql

8. HC_APEX_PCK.SQL (Modified CreateRequestFromCollection line 273, PostApproval line 347)
9. HC_REQUESTS_PCK (Procedure AddIntervalDays)
10. alter table "HOLIDAY_V2"."HC_REQUEST_DETAIL" add ("COMMENTS" VARCHAR2(500));

Pages:
1600
120
42
123
119
43
305

Approvable_HR auth scheme
is_EMP+MGR + HR auth scheme



