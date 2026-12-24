create or replace PACKAGE BODY  "HC_MAIL_PCK" IS

 MailParameters UtlParameters.ParameterGroup;

 c_pkg_version constant varchar2(5 char) := '2.0';
 c_pkg_name constant varchar2(30 char) := 'hc_mail_pck';

 /*-------------------------------------------------------------------------------------------------------------*/

 FUNCTION GetParamValue(ParamName System_Parameter.Name%TYPE)RETURN System_Parameter.Current_Value%TYPE IS

   Result System_Parameter.Current_Value%TYPE;

 BEGIN
   IF(MailParameters.EXISTS(ParamName))THEN
     Result := MailParameters(ParamName).Current_Value;
   END IF;
   Return(Result);
 END;

/*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION GetRedirectAddress RETURN System_Parameter.Current_Value%TYPE IS

  BEGIN
    Return(GetParamValue(RedirectAddressParam));
  END;

/*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION GetExportAddress RETURN System_Parameter.Current_Value%TYPE IS

  BEGIN
    Return(GetParamValue(ExportAddressParam));
  END;

/*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION DoSendMail RETURN BOOLEAN IS

  BEGIN
    Return(Nvl(GetParamValue(SendMailParam), NoValue) = YesValue);
  END;

/*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION DoRedirect RETURN BOOLEAN IS

  BEGIN
    Return(Nvl(GetParamValue(RedirectMailParam), NoValue) = YesValue);
  END;

/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE ReplaceMailTag(theLob          IN OUT CLOB,
                           theTag          VARCHAR2,
                           ReplaceValue    VARCHAR2) IS

  BEGIN
    IF(theTag IS NOT NULL AND Nvl(Dbms_Lob.Instr(theLob, theTag),0)>0)THEN
      theLob := Replace(theLob, theTag, ReplaceValue);
    END IF;
  END;

  /*-------------------------------------------------------------------------------------------------------------*/

    -- Assume row template is in column Element_Template1 and
    -- field template is in column Element_Template2

  FUNCTION FormatHtmlRow(MailTemplate Hc_Mail_Texts%ROWTYPE,
                         RequestRow   Hc_Requests_Pck.DayInfoLookup) RETURN VARCHAR2 IS


  BEGIN
    Return(Replace(MailTemplate.Element_Template2, RequestFieldTag, To_Char(RequestRow.TheDay, DayFormat))||
           Replace(MailTemplate.Element_Template2, RequestFieldTag, RequestRow.PeriodDescription)||
           Replace(MailTemplate.Element_Template2, RequestFieldTag,RequestRow.RequestTypeDesc));
  END;

  /*-------------------------------------------------------------------------------------------------------------*/

    -- Assume row template is in column Element_Template1 and
    -- field template is in column Element_Template2

  FUNCTION FormatOvtHtmlRow(MailTemplate    Hc_Mail_Texts%ROWTYPE,
                            OvtRequestRow   Hc_Ovt_Requests_Pck.DayInfoLookup
                           ) RETURN VARCHAR2
  IS


  BEGIN
    Return(Replace(MailTemplate.Element_Template2, OvtRequestFieldTag, To_Char(OvtRequestRow.Start_Date, OvtDayFormat))||
           Replace(MailTemplate.Element_Template2, OvtRequestFieldTag, To_Char(OvtRequestRow.End_Date,   OvtDayFormat))||
           Replace(MailTemplate.Element_Template2, OvtRequestFieldTag, OvtRequestRow.Nr_Hours)                         ||
           Replace(MailTemplate.Element_Template2, OvtRequestFieldTag, OvtRequestRow.RequestTypeDesc));
  END;


  /*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION FormatRequestHeader(MailTemplate Hc_Mail_Texts%ROWTYPE)RETURN VARCHAR2 IS

  BEGIN
    Return(Replace(MailTemplate.Element_Template3, RequestHeaderTag, DayHeaderText)||
           Replace(MailTemplate.Element_Template3, RequestHeaderTag, PeriodHeaderText)||
           Replace(MailTemplate.Element_Template3, RequestHeaderTag, TypeHeaderText));
  END;

  /*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION FormatOvtRequestHeader(MailTemplate Hc_Mail_Texts%ROWTYPE) RETURN VARCHAR2
  IS

  BEGIN
    Return(Replace(MailTemplate.Element_Template3, OvtRequestHeaderTag, StartDateHeaderText)||
           Replace(MailTemplate.Element_Template3, OvtRequestHeaderTag, EndDateHeaderText)  ||
           Replace(MailTemplate.Element_Template3, OvtRequestHeaderTag, OvtNrHoursText   )  ||
           Replace(MailTemplate.Element_Template3, OvtRequestHeaderTag, OvtTypeHeaderText));
  END;

  /*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION FormatOvtRequestDetailsHtml(theLob          IN OUT CLOB,
                                       MailTemplate           Hc_Mail_Texts%ROWTYPE,
                                       OvtRequestDetails      Hc_Ovt_Requests_Pck.DaylistLookup
                                      ) RETURN VARCHAR2
  IS
    Result      VARCHAR2(32000);
    currentRow  VARCHAR2(32000);

  BEGIN
    IF (OvtRequestDetails.COUNT>0)
    THEN
      Result:= Replace(MailTemplate.Element_Template1, OvtRequestRowTag, FormatOvtRequestHeader(MailTemplate))||NewLine;

      FOR i IN OvtRequestDetails.FIRST.. OvtRequestDetails.LAST
      LOOP
        IF (Result IS NULL)
        THEN
          Result:= Replace(MailTemplate.Element_Template1, OvtRequestRowTag, FormatOvtHtmlRow(MailTemplate, OvtRequestDetails(i)))||NewLine;
        ELSE
          Result:= Result||Replace(MailTemplate.Element_Template1, OvtRequestRowTag, FormatOvtHtmlRow(MailTemplate, OvtRequestDetails(i)))||NewLine;
        END IF;
      END LOOP;
    END IF;
    Return(Result);
  END;

  /*-------------------------------------------------------------------------------------------------------------*/

  FUNCTION FormatRequestDetailsHtml(theLob          IN OUT CLOB,
                                    MailTemplate    Hc_Mail_Texts%ROWTYPE,
                                    RequestDetails  Hc_Requests_Pck.DaylistLookup) RETURN VARCHAR2 IS
    Result      VARCHAR2(32000);
    currentRow  VARCHAR2(32000);

  BEGIN
    IF(RequestDetails.COUNT>0)THEN
      Result := Replace(MailTemplate.Element_Template1, RequestRowTag, FormatRequestHeader(MailTemplate))||NewLine;
      FOR i IN RequestDetails.FIRST.. RequestDetails.LAST LOOP
        IF(Result IS NULL)THEN
          Result := Replace(MailTemplate.Element_Template1, RequestRowTag, FormatHtmlRow(MailTemplate, RequestDetails(i)))||NewLine;
        ELSE
          Result := Result||Replace(MailTemplate.Element_Template1, RequestRowTag, FormatHtmlRow(MailTemplate, RequestDetails(i)))||NewLine;
        END IF;
      END LOOP;
    END IF;
    Return(Result);
  END;

/*-------------------------------------------------------------------------------------------------------------*/


  FUNCTION FormatRequestDetails(theLob          IN OUT CLOB,
                                MailTemplate    Hc_Mail_Texts%ROWTYPE,
                                RequestDetails  Hc_Requests_Pck.DaylistLookup) RETURN VARCHAR2 IS
    Result VARCHAR2(32000);

  BEGIN
    IF(RequestDetails.COUNT>0)THEN
      FOR i IN RequestDetails.FIRST.. RequestDetails.LAST LOOP
        IF(Result IS NULL)THEN
          Result := Indent||To_Char(RequestDetails(i).TheDay, DayFormat)||'   '||
                    RequestDetails(i).PeriodCode||'   '||
                    RequestDetails(i).RequestTypeDesc||NewLine;
        ELSE
          Result := Result||Indent||To_Char(RequestDetails(i).TheDay, DayFormat)||'   '||
                                 RequestDetails(i).PeriodCode||'   '||
                                 RequestDetails(i).RequestTypeDesc||NewLine;
        END IF;
      END LOOP;
    END IF;
    Return(Result);
  END;

/*-------------------------------------------------------------------------------------------------------------*/


  FUNCTION FormatOvtRequestDetails(theLob          IN OUT CLOB,
                                   MailTemplate           Hc_Mail_Texts%ROWTYPE,
                                   OvtRequestDetails      Hc_Ovt_Requests_Pck.DaylistLookup) RETURN VARCHAR2 IS
    Result VARCHAR2(32000);

  BEGIN
    IF (OvtRequestDetails.COUNT>0)
    THEN
      FOR i IN OvtRequestDetails.FIRST.. OvtRequestDetails.LAST
      LOOP
        IF (Result IS NULL)
        THEN
          Result := Indent||To_Char(OvtRequestDetails(i).Start_Date, OvtDayFormat)||'   '||
                    To_Char(OvtRequestDetails(i).End_Date, OvtDayFormat)          ||'   '||
                    OvtRequestDetails(i).Nr_Hours                                 ||'   '||
                    OvtRequestDetails(i).RequestTypeDesc||NewLine;
        ELSE
          Result := Result||Indent||To_Char(OvtRequestDetails(i).Start_Date, OvtDayFormat)||'   '||
                                    To_Char(OvtRequestDetails(i).End_Date, OvtDayFormat)  ||'   '||
                                    OvtRequestDetails(i).Nr_Hours                         ||'   '||
                                    OvtRequestDetails(i).RequestTypeDesc||NewLine;
        END IF;
      END LOOP;
    END IF;
    Return(Result);
  END;

/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE ProcessOVTMailTemplate(theLob          IN OUT CLOB,
                                   MailTemplate           Hc_Mail_Texts%ROWTYPE,
                                   OvTRequestDetails      HC_Ovt_Requests_Pck.DaylistLookup,
                                   UserInfo               Hc_Users_Pck.UserMgrInfo,
                                   HtmlText               BOOLEAN
                                  )
  IS

  BEGIN
    IF (HtmlText)
    THEN
      Dbms_Lob.Copy(theLob, MailTemplate.Mail_Html_Text, Dbms_Lob.GetLength(MailTemplate.Mail_Html_Text));
    ELSE
      Dbms_Lob.Copy(theLob, MailTemplate.Mail_Text, Dbms_Lob.GetLength(MailTemplate.Mail_Text));
    END IF;

    ReplaceMailTag(theLob, UserFirstNameTag, UserInfo.First_Name);
    ReplaceMailTag(theLob, UserFullNameTag, UserInfo.First_Name||' '||UserInfo.Last_Name);
    ReplaceMailTag(theLob, MgrFirstNameTag, UserInfo.Mg_First_Name);
    ReplaceMailTag(theLob, MgrFullNameTag, UserInfo.Mg_First_Name||' '||UserInfo.Mg_Last_Name);
    ReplaceMailTag(theLob, UserMailAddressTag, UserInfo.Mail_Address);
    ReplaceMailTag(theLob, MgrMailAddressTag, UserInfo.Mg_Mail_Address);
    IF (HtmlText)
    THEN
      ReplaceMailTag(theLob, OvtRequestDetailTag, FormatOvtRequestDetailsHtml(theLob, MailTemplate,OvtRequestDetails));
    ELSE
      ReplaceMailTag(theLob, OvtRequestDetailTag, FormatOvtRequestDetails(theLob, MailTemplate, OvtRequestDetails));
    END IF;
    --dbms_Output.Put_Line(theLob);
  END;

/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE ProcessMailTemplate(theLob          IN OUT CLOB,
                                MailTemplate    Hc_Mail_Texts%ROWTYPE,
                                RequestDetails  Hc_Requests_Pck.DaylistLookup,
                                UserInfo        Hc_Users_Pck.UserMgrInfo,
                                HtmlText        BOOLEAN) IS


  BEGIN
    IF(HtmlText)THEN
      Dbms_Lob.Copy(theLob, MailTemplate.Mail_Html_Text, Dbms_Lob.GetLength(MailTemplate.Mail_Html_Text));
    ELSE
      Dbms_Lob.Copy(theLob, MailTemplate.Mail_Text, Dbms_Lob.GetLength(MailTemplate.Mail_Text));
    END IF;
    ReplaceMailTag(theLob, UserFirstNameTag, UserInfo.First_Name);
    ReplaceMailTag(theLob, UserFullNameTag, UserInfo.First_Name||' '||UserInfo.Last_Name);
    ReplaceMailTag(theLob, MgrFirstNameTag, UserInfo.Mg_First_Name);
    ReplaceMailTag(theLob, MgrFullNameTag, UserInfo.Mg_First_Name||' '||UserInfo.Mg_Last_Name);
    ReplaceMailTag(theLob, UserMailAddressTag, UserInfo.Mail_Address);
    ReplaceMailTag(theLob, MgrMailAddressTag, UserInfo.Mg_Mail_Address);
    IF(HtmlText)THEN
      ReplaceMailTag(theLob, RequestDetailTag, FormatRequestDetailsHtml(theLob, MailTemplate, RequestDetails));
    ELSE
      ReplaceMailTag(theLob, RequestDetailTag, FormatRequestDetails(theLob, MailTemplate, RequestDetails));
    END IF;
    --dbms_Output.Put_Line(theLob);
  END;


/*-------------------------------------------------------------------------------------------------------------*/

    -- Replace Mail Address Indicator by real addresses

  FUNCTION GetMailAddress(MailAddress Hc_Employees.Mail_Address%TYPE,
                          UserInfo    Hc_Users_Pck.UserMgrInfo) RETURN VARCHAR2 IS

    Result Hc_Employees.Mail_Address%TYPE;

  BEGIN
      -- Replace by requester mail address
    IF(MailAddress = UserMailAddress)THEN
      Result := UserInfo.Mail_Address;
       -- Replace by manager mail address
    ELSIF(MailAddress = MgrMailAddress)THEN
      Result := UserInfo.Mg_Mail_Address;
       -- Replace by allocation Desk mail address
    ELSIF(MailAddress = AllocDeskMailAddress)THEN
       -- Get this from system_parameter ..
       ----> Send mail to alloc desk only for specific users ...
      -- Result := GetParamValue(AllocDeskMailAddress);
      Result := Hc_Users_Pck.UserMonitoringAddresses(UserInfo.User_Id);
    ELSE
      Result := MailAddress;
    END IF;
    RETURN(Result);
  END;

/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE SendMail(MailFrom       VARCHAR2,
                     MailTo         VARCHAR2,
                     BccTo          VARCHAR2,
                     MailSubject    VARCHAR2,
                     MailText       CLOB,
                     MailHtml       CLOB) IS


    WorkspaceId VARCHAR2(250);

  BEGIN
    WorkspaceId := Apex_Util.Find_Security_Group_Id (p_Workspace =>HolidayCardWorkspace);
    IF(WorkspaceId>0)THEN
      Apex_Util.Set_Security_Group_Id (p_Security_Group_Id => WorkspaceId);
      bhu_logs(101,MailTo,MailFrom ||'-'||SYSDATE);
      apex_mail__send(p_To =>MailTo,
                     p_From=>MailFrom,
                     p_Body => MailText,
                     p_Body_Html =>MailHtml,
                     p_Subj  => MailSubject,
                     p_Bcc=>BccTo);
      Wwv_Flow_Mail.Push_Queue;
    END IF;
  END;

  /*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE SendMail(MailFrom       VARCHAR2,
                     MailTo         VARCHAR2,
                     BccTo          VARCHAR2,
                     MailSubject    VARCHAR2,
                     MailText       CLOB,
                     MailHtml       CLOB,
                     theList        DocList) IS


    WorkspaceId VARCHAR2(250);
    MailId      NUMBER;

  BEGIN
    WorkspaceId := Apex_Util.Find_Security_Group_Id (p_Workspace =>HolidayCardWorkspace);
    IF(WorkspaceId>0)THEN
      Apex_Util.Set_Security_Group_Id (p_Security_Group_Id => WorkspaceId);
      bhu_logs(102,MailTo,MailFrom ||'-'||SYSDATE);
      MailId := apex_mail__send(p_To =>MailTo,
                               p_From=>MailFrom,
                               p_Body => MailText,
                               p_Body_Html =>MailHtml,
                               p_Subj  => MailSubject,
                               p_Bcc=>BccTo);
      IF(theList.COUNT>0)THEN
         FOR i IN theList.FIRST..theList.LAST LOOP
           Apex_Mail.Add_Attachment(P_Mail_Id  => MailId,
                                    P_Attachment => theList(i).Content,
                                    P_Filename   => theList(i).FileName,
                                    P_Mime_Type  => theList(i).MimeType);
         END LOOP;
      END IF;
      Wwv_Flow_Mail.Push_Queue;
    END IF;
  END;
/*-------------------------------------------------------------------------------------------------------------*/
/*
set serveroutput on
BEGIN
  Hc_Mail_Pck.SendMail(Hc_Mail_Pck.ConfirmSubmitTemplate,1117,Hc_Mail_Pck.UserMailAddress);
END;

*/

  PROCEDURE SendOVTMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                        ReqId           Hc_Overtime_Request.Id%TYPE,
                        MailTo          Hc_Employees.Mail_Address%TYPE)IS

    PRAGMA AUTONOMOUS_TRANSACTION;

    MailDestinator    VARCHAR2(4000);
    OVTRequestDetails HC_OVT_REQUESTS_PCK.DaylistLookup;
    UserInfo          Hc_Users_Pck.UserMgrInfo;
    MailTemplate      Hc_Mail_Texts%ROWTYPE;
    MailText          CLOB;
    MailHtml          CLOB;

  BEGIN
    MailParameters := UtlParameters.GetGroupIndByName(MailParamGroup);
    IF(DoSendMail)THEN
      OVTRequestDetails := Hc_OVT_Requests_Pck.GetOVTRequestDetails(ReqId);
      IF (OVTRequestDetails.COUNT>0)
      THEN
        UserInfo:= Hc_Users_Pck.GetUserMgrInfo(OVTRequestDetails(OVTRequestDetails.FIRST).EmployeeId);

        IF(DoRedirect)
        THEN
            -- Redirect all mails to one single address
          MailDestinator := GetRedirectAddress;
        ELSE
            -- Replace Mail Address Indicator by real addresses if needed
          MailDestinator := GetMailAddress(MailTo, UserInfo);
        END IF;

        IF (MailDestinator IS NOT NULL)
        THEN
          Dbms_Lob.CreateTemporary(MailText, TRUE, Dbms_Lob.SESSION);
          Dbms_Lob.CreateTemporary(MailHtml, TRUE, Dbms_Lob.SESSION);
          MailTemplate := GetMailTemplate(TemplateName, English);
            -- Process Text
          ProcessOvtMailTemplate(MailText, MailTemplate, OVTRequestDetails, UserInfo, FALSE);
            -- Process Html
          ProcessOvtMailTemplate(MailHtml, MailTemplate, OVTRequestDetails, UserInfo, TRUE);
            -- Send Mail
          SendMail(GetParamValue(FromAddressParam),
                   MailDestinator,
                   GetParamValue(BccAddressParam),
                   MailTemplate.Mail_Title,
                   MailText,
                   MailHtml);
          Dbms_Lob.FreeTemporary(MailText);
          Dbms_Lob.FreeTemporary(MailHtml);
        END IF;
      END IF;
    END IF;
  EXCEPTION
    WHEN Others THEN
      -- Store Exception in Tracing table, do not propagate exception to calling procedure,
      -- Transaction must not be compromised by problem sending mail
      UtlErr.HandleNoRaise;
  END;
                                                                        -- get type description, period description in get request detail
    PROCEDURE SendMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                     ReqId           Hc_Requests.Id%TYPE,
                     MailTo          Hc_Employees.Mail_Address%TYPE) IS

    PRAGMA AUTONOMOUS_TRANSACTION;

    MailDestinator VARCHAR2(4000);
    RequestDetails Hc_Requests_Pck.DaylistLookup;
    UserInfo       Hc_Users_Pck.UserMgrInfo;
    MailTemplate   Hc_Mail_Texts%ROWTYPE;
    MailText       CLOB;
    MailHtml       CLOB;
    l_count        NUMBER;
    l_reqid_cnt    NUMBER;

  BEGIN
    --INSERT INTO TEST VALUES ('SendMail: parameters - TemplateName: '||TemplateName||', ReqId:'||ReqId||', MailTo: '||MailTo);
    --COMMIT;
    SELECT COUNT(1)
      INTO l_reqid_cnt
      FROM Hc_Request_Detail
     WHERE req_id = ReqId;
    --
    MailParameters := UtlParameters.GetGroupIndByName(MailParamGroup);
    IF(DoSendMail)THEN
      RequestDetails := Hc_Requests_Pck.GetRequestDetails(ReqId);
      l_count:= RequestDetails.COUNT;
      --INSERT INTO TEST VALUES ('SendMail: parameters - TemplateName: '||TemplateName||', ReqId:'||ReqId||', MailTo: '||MailTo||', RequestDetails.COUNT:'||l_count||'l_reqid_cnt:'||l_reqid_cnt);
      --
      --COMMIT;
      IF(RequestDetails.COUNT>0)THEN
        UserInfo := Hc_Users_Pck.GetUserMgrInfo(RequestDetails(RequestDetails.FIRST).EmployeeId);
        IF(DoRedirect)THEN
            -- Redirect all mails to one single address
          MailDestinator := GetRedirectAddress;
        ELSE
            -- Replace Mail Address Indicator by real addresses if needed
          MailDestinator := GetMailAddress(MailTo, UserInfo);
        END IF;
        --INSERT INTO TEST VALUES ('SendMail: parameters - TemplateName: '||TemplateName||', ReqId:'||ReqId||', MailTo: '||MailTo||', MailDestinator:'||MailDestinator);
        --
        --COMMIT;
        IF(MailDestinator IS NOT NULL)THEN
          Dbms_Lob.CreateTemporary(MailText, TRUE, Dbms_Lob.SESSION);
          Dbms_Lob.CreateTemporary(MailHtml, TRUE, Dbms_Lob.SESSION);
          MailTemplate := GetMailTemplate(TemplateName, English);
            -- Process Text
          ProcessMailTemplate(MailText, MailTemplate, RequestDetails, UserInfo, FALSE);
            -- Process Html
          ProcessMailTemplate(MailHtml, MailTemplate, RequestDetails, UserInfo, TRUE);
            -- Send Mail
             
          SendMail(GetParamValue(FromAddressParam),
                   MailDestinator,
                   GetParamValue(BccAddressParam),
                   MailTemplate.Mail_Title,
                   MailText,
                   MailHtml);
          Dbms_Lob.FreeTemporary(MailText);
          Dbms_Lob.FreeTemporary(MailHtml);
        END IF;
      END IF;
    END IF;
    COMMIT;
  EXCEPTION
    WHEN Others THEN
      -- Store Exception in Tracing table, do not propagate exception to calling procedure,
      -- Transaction must not be compromised by problem sending mail
      UtlErr.HandleNoRaise;
  END;
/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE SendMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                     ReqId           Hc_Requests.Id%TYPE,
                     RequestDetails  Hc_Requests_Pck.DaylistLookup,
                     MailTo          Hc_Employees.Mail_Address%TYPE)IS

    PRAGMA AUTONOMOUS_TRANSACTION;

    MailDestinator VARCHAR2(4000);
    UserInfo       Hc_Users_Pck.UserMgrInfo;
    MailTemplate   Hc_Mail_Texts%ROWTYPE;
    MailText       CLOB;
    MailHtml       CLOB;


  BEGIN
    MailParameters := UtlParameters.GetGroupIndByName(MailParamGroup);
    IF(DoSendMail)THEN
      IF(RequestDetails.COUNT>0)THEN
        UserInfo := Hc_Users_Pck.GetUserMgrInfo(RequestDetails(RequestDetails.FIRST).EmployeeId);
        IF(DoRedirect)THEN
            -- Redirect all mails to one single address
          MailDestinator := GetRedirectAddress;
        ELSE
            -- Replace Mail Address Indicator by real addresses if needed
          MailDestinator := GetMailAddress(MailTo, UserInfo);
        END IF;
        IF(MailDestinator IS NOT NULL)THEN
          Dbms_Lob.CreateTemporary(MailText, TRUE, Dbms_Lob.SESSION);
          Dbms_Lob.CreateTemporary(MailHtml, TRUE, Dbms_Lob.SESSION);
          MailTemplate := GetMailTemplate(TemplateName, English);
            -- Process Text
          ProcessMailTemplate(MailText, MailTemplate, RequestDetails, UserInfo, FALSE);
            -- Process Html
          ProcessMailTemplate(MailHtml, MailTemplate, RequestDetails, UserInfo, TRUE);
            -- Send Mail
          SendMail(GetParamValue(FromAddressParam),
                   MailDestinator,
                   GetParamValue(BccAddressParam),
                   MailTemplate.Mail_Title,
                   MailText,
                   MailHtml);
          Dbms_Lob.FreeTemporary(MailText);
          Dbms_Lob.FreeTemporary(MailHtml);
        END IF;
      END IF;
    END IF;
  EXCEPTION
    WHEN Others THEN
      -- Store Exception in Tracing table, do not propagate exception to calling procedure,
      -- Transaction must not be compromised by problem sending mail
      UtlErr.HandleNoRaise;
  END;

/*-------------------------------------------------------------------------------------------------------------*/


  FUNCTION GetMailTemplate(TemplateName Hc_Mail_Texts.Mail_Code%TYPE,
                           Lng          Hc_Mail_Texts.Lng_Code%TYPE DEFAULT English)RETURN Hc_Mail_Texts%ROWTYPE IS

    CURSOR GetTemplate(TemplateName Hc_Mail_Texts.Mail_Code%TYPE,
                       Lng          Hc_Mail_Texts.Lng_Code%TYPE) IS
      SELECT *
        FROM Hc_Mail_Texts
        WHERE Mail_Code = TemplateName AND
              Lng_Code = Lng;

    Result      Hc_Mail_Texts%ROWTYPE;

  BEGIN
    OPEN GetTemplate(TemplateName, Lng);
    FETCH GetTemplate INTO Result;
    CLOSE GetTemplate;
    Return(Result);
  EXCEPTION
    WHEN Others THEN
      IF(GetTemplate%ISOPEN)THEN
        CLOSE GetTemplate;
      END IF;
      Raise;
  END;


/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE ProcessMailTemplate(theLob          IN OUT CLOB,
                                MailTemplate    Hc_Mail_Texts%ROWTYPE,
                                NewPassword     VARCHAR2,
                                UserInfo        Hc_Users_Pck.UserMgrInfo,
                                HtmlText        BOOLEAN) IS


  BEGIN
    IF(HtmlText)THEN
      Dbms_Lob.Copy(theLob, MailTemplate.Mail_Html_Text, Dbms_Lob.GetLength(MailTemplate.Mail_Html_Text));
    ELSE
      Dbms_Lob.Copy(theLob, MailTemplate.Mail_Text, Dbms_Lob.GetLength(MailTemplate.Mail_Text));
    END IF;
    ReplaceMailTag(theLob, UserFirstNameTag, UserInfo.First_Name);
    ReplaceMailTag(theLob, PasswordFieldTag, NewPassword);
    ReplaceMailTag(theLob, UserFieldTag, UserInfo.User_Id);

    --dbms_Output.Put_Line(theLob);
  END;



/*-------------------------------------------------------------------------------------------------------------*/


  PROCEDURE SendPwdMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                        NewPwd          VARCHAR2,
                        UserInfo        Hc_Users_Pck.UserMgrInfo) IS

    PRAGMA AUTONOMOUS_TRANSACTION;

    MailDestinator VARCHAR2(250);

    MailTemplate   Hc_Mail_Texts%ROWTYPE;
    MailText       CLOB;
    MailHtml       CLOB;

  BEGIN
    IF(DoRedirect)THEN
        -- Redirect all mails to one single address
      MailDestinator := GetRedirectAddress;
    ELSE
        -- Replace Mail Address Indicator by real addresses if needed
      MailDestinator := UserInfo.Mail_Address;
    END IF;
    IF(MailDestinator IS NOT NULL)THEN
      Dbms_Lob.CreateTemporary(MailText, TRUE, Dbms_Lob.SESSION);
      Dbms_Lob.CreateTemporary(MailHtml, TRUE, Dbms_Lob.SESSION);
      MailTemplate := GetMailTemplate(TemplateName, English);
        -- Process Text
      ProcessMailTemplate(MailText, MailTemplate, NewPwd, UserInfo, FALSE);
        -- Process Html
      ProcessMailTemplate(MailHtml, MailTemplate, NewPwd, UserInfo, TRUE);
        -- Send Mail
      SendMail(GetParamValue(FromAddressParam),
               MailDestinator,
               GetParamValue(BccAddressParam),
               MailTemplate.Mail_Title,
               MailText,
               MailHtml);
      Dbms_Lob.FreeTemporary(MailText);
      Dbms_Lob.FreeTemporary(MailHtml);
    END IF;
  EXCEPTION
    WHEN Others THEN
      -- Store Exception in Tracing table, do not propagate exception to calling procedure,
      -- Transaction must not be compromised by problem sending mail
      UtlErr.HandleNoRaise;
  END;
/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE SendPwdMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                        NewPwd          VARCHAR2,
                        EmployeeId      Hc_Employees.User_Id%TYPE) IS

    UserInfo       Hc_Users_Pck.UserMgrInfo;
  BEGIN
    MailParameters := UtlParameters.GetGroupIndByName(MailParamGroup);
    IF(DoSendMail)THEN
      UserInfo := Hc_Users_Pck.GetUserMgrInfo(EmployeeId);
      SendPwdMail(TemplateName, NewPwd, UserInfo);
    END IF;
  EXCEPTION
    WHEN Others THEN
      -- Store Exception in Tracing table, do not propagate exception to calling procedure,
      -- Transaction must not be compromised by problem sending mail
      UtlErr.HandleNoRaise;
  END;

/*-------------------------------------------------------------------------------------------------------------*/

  PROCEDURE SendMail(TemplateName    Hc_Mail_Texts.Mail_Code%TYPE,
                     MailTo          Hc_Employees.Mail_Address%TYPE,
                     theList         DocList) IS

    PRAGMA AUTONOMOUS_TRANSACTION;

    MailDestinator VARCHAR2(250);

    MailTemplate   Hc_Mail_Texts%ROWTYPE;
    MailText       CLOB;
    MailHtml       CLOB;

  BEGIN
    IF(DoRedirect)THEN
        -- Redirect all mails to one single address
      MailDestinator := GetRedirectAddress;
    ELSE
        -- Replace Mail Address Indicator by real addresses if needed
      MailDestinator := MailTo;
    END IF;
    IF(MailDestinator IS NOT NULL)THEN
      MailParameters := UtlParameters.GetGroupIndByName(MailParamGroup);
      MailTemplate := GetMailTemplate(TemplateName, English);
      SendMail(GetParamValue(FromAddressParam),
               MailDestinator,
               GetParamValue(BccAddressParam),
               MailTemplate.Mail_Title,
               --MailText,
               MailTemplate.Mail_Text,
               --MailHtml
               MailTemplate.Mail_Html_Text,
               theList);
    END IF;
    Commit;
  EXCEPTION
    WHEN Others THEN
      -- Store Exception in Tracing table, do not propagate exception to calling procedure,
      -- Transaction must not be compromised by problem sending mail
      UtlErr.HandleNoRaise;
      Rollback;
  END;


procedure apex_mail__send(
  p_to                        IN    VARCHAR2,
  p_from                      IN    VARCHAR2,
  p_body                      IN    CLOB,
  p_body_html                 IN    CLOB DEFAULT NULL,
  p_subj                      IN    VARCHAR2 DEFAULT NULL,
  p_cc                        IN    VARCHAR2 DEFAULT NULL,
  p_bcc                       IN    VARCHAR2 DEFAULT NULL,
  p_replyto                   IN    VARCHAR2 default 'MZ/X'
) is
  v_ret number;
begin
  v_ret := apex_mail__send(
    p_to,
    p_from,
    p_body,
    p_body_html,
    p_subj,
    p_cc,
    p_bcc,
    p_replyto
  );
end apex_mail__send;

function apex_mail__send(
  p_to                        IN    VARCHAR2,
  p_from                      IN    VARCHAR2,
  p_body                      IN    CLOB,
  p_body_html                 IN    CLOB DEFAULT NULL,
  p_subj                      IN    VARCHAR2 DEFAULT NULL,
  p_cc                        IN    VARCHAR2 DEFAULT NULL,
  p_bcc                       IN    VARCHAR2 DEFAULT NULL,
  p_replyto                   IN    VARCHAR2 default 'MZ/X'
) return number is
/*
  sending email and adding audit logs.
  2018-05-23 - András Tóth - creating procedure wiht audit log.
  2019-04-01 - András Tóth - removing log as it kills the storage
*/
  c_proc_version constant varchar2(5 char) := '2.1';
  c_proc_name constant varchar2(30 char) := 'apex_mail__send';
  v_ln varchar2(4000 char);
  v_ret number;
  v_replyto varchar2(4000 char);
begin
  -- checking parameters
  if p_replyto = 'MZ/X' then
    v_replyto := p_from;
  elsif p_replyto is null then
    v_replyto := null;
  else
    v_replyto := p_replyto;
  end if;


  -- Sending the mail
  v_ln := 1;
  v_ret := apex_mail.send(
    p_to,
    p_from,
    p_body,
    p_body_html,
    p_subj,
    p_cc,
    p_bcc,
    v_replyto
  );
  -- Saving the audit log:
  v_ln := 2;
  /*pcg.log(c_pkg_name||'.'||c_proc_name,c_pkg_version,c_proc_version,
  '  p_to='||p_to||
  ', p_from='||p_from||
  ', p_subj='||p_subj||
  ', p_cc='||p_cc||
  ', p_bcc='||p_bcc||
  ', p_replyto='||v_replyto||
  ', p_body='||p_body||
  ', p_body_html='||p_body_html,
  null);*/
  -- Ending
  v_ln := 3;
  commit;
  return v_ret;
EXCEPTION
  WHEN Others THEN
  pcg.log(c_pkg_name||'.'||c_proc_name,c_pkg_version,c_proc_version,
  '  p_to='||p_to||
  ', p_from='||p_from||
  ', p_subj='||p_subj||
  ', p_cc='||p_cc||
  ', p_bcc='||p_bcc||
  ', p_replyto='||p_replyto||
  ', v_ln='||v_ln||
  ', SQLERRM='||sqlerrm,
  sqlcode);
  if v_ln = '1' /* Stop processing only if the error is raised during the send procedure, and not for the audit log. */
  then raise;
  else return v_ret;
  end if;
end apex_mail__send;


/*-------------------------------------------------------------------------------------------------------------*/
BEGIN
  MailParameters := UtlParameters.GetGroupIndByName(MailParamGroup);
END;
/