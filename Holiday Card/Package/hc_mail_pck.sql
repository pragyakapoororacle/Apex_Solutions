create or replace PACKAGE  "HC_MAIL_PCK" IS

/*-------------------------------------------------------------------------------------------------------------*/

  English                 CONSTANT Hc_Languages.Code%TYPE := 'E';

  ConfirmSubmitTemplate   CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'CONFIRM_SUBMIT';
  InformManagerTemplate   CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'INFORM_MANAGER';
  ConfirmRejectTemplate   CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'CONFIRM_REJECT';
  ConfirmAcceptTemplate   CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'CONFIRM_ACCEPT';
  InformAllocTemplate     CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'INFORM_ALLOC';
  NewPwdTemplate          CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'SEND_NEW_PWD';
  ChangePwdTemplate       CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'CHANGE_PASSWORD';
  NewUserTemplate         CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'NEW_USER_INFO';
  ExportTemplate          CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'SEND_PARTENA';
  MailParamGroup          CONSTANT System_Parameter_Group.Name%TYPE := 'MAIL';
  SendMailParam           CONSTANT System_Parameter.Name%TYPE := 'SEND_MAIL';
  RedirectMailParam       CONSTANT System_Parameter.Name%TYPE := 'REDIRECT';
  RedirectAddressParam    CONSTANT System_Parameter.Name%TYPE := 'REDIRECT_ADDRESS';
  BccAddressParam         CONSTANT System_Parameter.Name%TYPE := 'BCC_ADDRESS';
  FromAddressParam        CONSTANT System_Parameter.Name%TYPE := 'FROM_ADDRESS';
  ExportAddressParam      CONSTANT System_Parameter.Name%TYPE := 'EXPORT_ADDRESS';
  YesValue                CONSTANT System_Parameter.Current_Value%TYPE := 'Y';
  NoValue                 CONSTANT System_Parameter.Current_Value%TYPE := 'N';
  -- Ida Bereczky - 2016.09.22 - Begin
  OvtConfirmSubmitTemplate CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'OVT_CONFIRM_SUBMIT';
  OvtInformManagerTemplate CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'OVT_INFORM_MANAGER';
  --
  OvtConfirmAcceptTemplate CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'OVT_CONFIRM_ACCEPT';
  OvtInformAllocTemplate   CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'OVT_INFORM_ALLOC';
  OvtConfirmRejectTemplate CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'OVT_CONFIRM_REJECT';
  -- Ida Bereczky - 2016.09.22 - END
  -- Ida Bereczky - 2016.10.11 - Begin
  CancConfirmSubmitTemplate CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'CANC_CONFIRM_SUBMIT';
  CancInformManagerTemplate CONSTANT Hc_Mail_Texts.Mail_Code%TYPE := 'CANC_INFORM_MANAGER';
  -- Ida Bereczky - 2016.10.11 - END

    -- Mail Address Indicator
  UserMailAddress         CONSTANT VARCHAR2(250) :='USER_MAIL';
  MgrMailAddress          CONSTANT VARCHAR2(250) :='MGR_MAIL';
  AllocDeskMailAddress    CONSTANT VARCHAR2(250) :='ALLOC_DESK_MAIL';


    -- Substitution tags in mail templates
  UserFirstNameTag        CONSTANT VARCHAR2(250) :='${USER_FIRST_NAME}';
  UserFullNameTag         CONSTANT VARCHAR2(250) :='${USER_FULL_NAME}';
  MgrFirstNameTag         CONSTANT VARCHAR2(250) :='${MGR_FIRST_NAME}';
  MgrFullNameTag          CONSTANT VARCHAR2(250) :='${MGR_FULL_NAME}';
  RequestDetailTag        CONSTANT VARCHAR2(250) :='${REQUEST_DETAIL}';
  RequestRowTag           CONSTANT VARCHAR2(250) :='${REQUEST_ROW}';
  RequestHeaderTag        CONSTANT VARCHAR2(250) :='${REQUEST_HEADER}';
  RequestFieldTag         CONSTANT VARCHAR2(250) :='${REQUEST_FIELD}';
  -- Ida Bereczky - 2016.09.22 - Begin
  OvtRequestDetailTag     CONSTANT VARCHAR2(250) :='${OVT_REQUEST_DETAIL}';
  OvtRequestRowTag        CONSTANT VARCHAR2(250) :='${OVT_REQUEST_ROW}';
  OvtRequestHeaderTag     CONSTANT VARCHAR2(250) :='${OVT_REQUEST_HEADER}';
  OvtRequestFieldTag      CONSTANT VARCHAR2(250) :='${OVT_REQUEST_FIELD}';
  -- Ida Bereczky - 2016.09.22 - End
  PasswordFieldTag        CONSTANT VARCHAR2(250) :='${NEW_PASSWORD}';
  UserFieldTag            CONSTANT VARCHAR2(250) :='${USER_ID}';

  UserMailAddressTag      CONSTANT VARCHAR2(250) :='${USER_MAIL}';
  MgrMailAddressTag       CONSTANT VARCHAR2(250) :='${MGR_MAIL}';

  NewLine                 CONSTANT VARCHAR2(2)  := Chr(10);
  DayFormat               CONSTANT VARCHAR2(20) := 'DD-MM-YYYY';
  Indent                  CONSTANT VARCHAR2(20) :=  '   ';
  --
  OvtDayFormat            CONSTANT VARCHAR2(25) := 'DD-MM-YYYY HH24:MI:SS';

  HolidayCardWorkspace    CONSTANT VARCHAR2(20) := 'HOLIDAY_CARD';

  DayHeaderText           CONSTANT VARCHAR2(20) := 'Date:';
  PeriodHeaderText        CONSTANT VARCHAR2(20) := 'Period:';
  TypeHeaderText          CONSTANT VARCHAR2(20) := 'Type:';

  -- Ida Bereczky - 2016.09.22 - Begin
  StartDateHeaderText     CONSTANT VARCHAR2(20) := 'Start Date:';
  EndDateHeaderText       CONSTANT VARCHAR2(20) := 'End Date:';
  OvtNrHoursText          CONSTANT VARCHAR2(20) := 'Nr Hours:';
  OvtTypeHeaderText       CONSTANT VARCHAR2(20) := 'Type:';
  -- Ida Bereczky - 2016.09.22 - End

/*-------------------------------------------------------------------------------------------------------------*/
  TYPE Document IS RECORD (Filename Hc_Document.Name%TYPE,
                           MimeType Hc_Document.Mime_Type%TYPE,
                           Content  Hc_Document.Blob_Content%TYPE);

  TYPE DocList IS TABLE OF Document INDEX BY BINARY_INTEGER;

/*-------------------------------------------------------------------------------------------------------------*/

    -- Replace Mail Address Indicator by real addresses

  FUNCTION GetMailAddress(MailAddress Hc_Employees.Mail_Address%TYPE,
                          UserInfo    Hc_Users_Pck.UserMgrInfo) RETURN VARCHAR2;

/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE SendOVTMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                        ReqId           Hc_Overtime_Request.Id%TYPE,
                        MailTo          Hc_Employees.Mail_Address%TYPE);

/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE SendMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                     ReqId           Hc_Requests.Id%TYPE,
                     MailTo          Hc_Employees.Mail_Address%TYPE);

/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE SendMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                     ReqId           Hc_Requests.Id%TYPE,
                     RequestDetails  Hc_Requests_Pck.DaylistLookup,
                     MailTo          Hc_Employees.Mail_Address%TYPE);

/*-------------------------------------------------------------------------------------------------------------*/


  FUNCTION GetMailTemplate(TemplateName Hc_Mail_Texts.Mail_Code%TYPE,
                           Lng          Hc_Mail_Texts.Lng_Code%TYPE DEFAULT English)RETURN Hc_Mail_Texts%ROWTYPE;

/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE SendPwdMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                        NewPwd          VARCHAR2,
                        EmployeeId      Hc_Employees.User_Id%TYPE);
/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE SendMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                     MailTo          Hc_Employees.Mail_Address%TYPE,
                     theList         DocList);
/*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION GetExportAddress RETURN System_Parameter.Current_Value%TYPE;

/*-------------------------------------------------------------------------------------------------------------*/

procedure apex_mail__send(
  p_to                        IN    VARCHAR2,
  p_from                      IN    VARCHAR2,
  p_body                      IN    CLOB,
  p_body_html                 IN    CLOB DEFAULT NULL,
  p_subj                      IN    VARCHAR2 DEFAULT NULL,
  p_cc                        IN    VARCHAR2 DEFAULT NULL,
  p_bcc                       IN    VARCHAR2 DEFAULT NULL,
  p_replyto                   IN    VARCHAR2 default 'MZ/X'
);

function apex_mail__send(
  p_to                        IN    VARCHAR2,
  p_from                      IN    VARCHAR2,
  p_body                      IN    CLOB,
  p_body_html                 IN    CLOB DEFAULT NULL,
  p_subj                      IN    VARCHAR2 DEFAULT NULL,
  p_cc                        IN    VARCHAR2 DEFAULT NULL,
  p_bcc                       IN    VARCHAR2 DEFAULT NULL,
  p_replyto                   IN    VARCHAR2 default 'MZ/X'
) return number;

END;
/