create or replace PACKAGE BODY  "HC_APEX_PCK" IS

-- Changes:
-- 2018-04-20 - András - APEX_UPGRADE
-- 2019-03-06 - András - adding Special Day for recup type requests.
-- 2026-12-16 - Pragya - SR 188338: illness emails should be sent to HR (CreateRequestFromCollection, PostApproval)
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ProcessMsg(theMsgList Hc_Requests_Pck.MsgList)IS
          --  x number;
  BEGIN
--    x:= theMsgList.COUNT;
--    insert into test values(x); commit;
    IF(theMsgList.COUNT >0)THEN
      FOR i IN theMsgList.FIRST .. theMsgList.LAST LOOP
        Apex_Collection.Add_Member(P_Collection_Name => RequestMessageCollection,
                                   P_D001 => theMsgList(i).theDay,
                                   P_C001 => theMsgList(i).PeriodCode,
                                   P_C002 => theMsgList(i).theMsg,
                                   P_Generate_Md5 => 'YES'
                                  );

      END LOOP;
    END IF;
  END;

    ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE GenerateRequestDetails(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                                   EmployeeId Hc_Booked_Days.User_Id%TYPE,
                                   StartDate  DATE,
                                   EndDate    DATE,
                                   TypeCode   Hc_Booked_Days.Type_Code%TYPE,
                                   PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                                   UnitCode   Hc_Company_Holiday_Types.Unit_Code%TYPE,
                                   AM_Hours   Hc_Booked_Days.Nr_Hours%TYPE,
                                   PM_Hours   Hc_Booked_Days.Nr_Hours%TYPE) IS


  BEGIN
    GenerateRequestDetails(CompanyId,
                           EmployeeId,
                           StartDate,
                           EndDate,
                           TypeCode,
                           PeriodCode,
                           UnitCode,
                           AM_Hours,
                           PM_Hours,
                           NULL);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE GenerateRequestDetails(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                                   EmployeeId Hc_Booked_Days.User_Id%TYPE,
                                   StartDate  DATE,
                                   EndDate    DATE,
                                   TypeCode   Hc_Booked_Days.Type_Code%TYPE,
                                   PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                                   UnitCode   Hc_Company_Holiday_Types.Unit_Code%TYPE,
                                   AM_Hours   Hc_Booked_Days.Nr_Hours%TYPE,
                                   PM_Hours   Hc_Booked_Days.Nr_Hours%TYPE,
                                   ReplaceDay Hc_Employee_Public_Hol_Recup.Closed_Day%TYPE) IS

    theList     Hc_Requests_Pck.Daylist;
    theDetails  Hc_Requests_Pck.RequestDetails;

  BEGIN
  --insert into test values (to_char(ReplaceDay,'dd-mm-yyyy'));
  bhu_logs(1,'first','clob1');
    Apex_Collection.Create_Or_Truncate_Collection(P_Collection_Name => RequestDetailCollection);
  bhu_logs(2,'second','clob2');
    Apex_Collection.Create_Or_Truncate_Collection(P_Collection_Name => RequestMessageCollection);
  bhu_logs(3,'third','clob3');
    IF(EmployeeId IS NOT NULL AND StartDate IS NOT NULL AND EndDate IS NOT NULL)THEN
  bhu_logs(4,'Infirst IF','clob4');
        IF(UnitCode = Hc_Requests_Pck.DayUnit)THEN -- Unit is
  bhu_logs(5,'InSecond IF','clob5');
  bhu_logs(6,'InSecond IF StartDate '||StartDate,'clob11');
  bhu_logs(7,'InSecond IF EndDate '||EndDate,'clob12');
  bhu_logs(8,'InSecond IF TypeCOde '||TypeCode,'clob13');
  bhu_logs(9,'InSecond IF PeriodCode '||PeriodCode,'clob14');

          theDetails := Hc_Requests_Pck.GenerateRequestDetails(CompanyId, EmployeeId, StartDate, EndDate, TypeCode, PeriodCode, ReplaceDay/*2019-03-06*/);
        ELSIF(UnitCode = Hc_Requests_Pck.HourUnit)THEN
  bhu_logs(6,'In ELSEIF','clob6');
          theDetails := Hc_Requests_Pck.GenerateRequestDetailsHours(CompanyId, EmployeeId, StartDate, EndDate, TypeCode, AM_Hours, PM_Hours);
      END IF;
      theList := theDetails.theDayList;
      IF(theList.COUNT >0)THEN
  bhu_logs(7,'In Coleection IF','clob7');
        FOR i IN theList.FIRST .. theList.LAST LOOP
          Apex_Collection.Add_Member(P_Collection_Name => RequestDetailCollection,
                                     P_C001 => theList(i).RequestType,
                                     P_C002 => theList(i).PeriodCode,
                                     P_C003 => theList(i).AllowedPeriods,
                                     P_D001 => theList(i).theDay,
                                     P_D002 => ReplaceDay,
                                     P_N001 => theList(i).NrHoursAM, -- AM Hr
                                     P_N002 => theList(i).NrHoursPM, -- PM Hr
                                     P_Generate_Md5 => 'YES'
                                    );
        END LOOP;
        ProcessMsg(theDetails.theMsgList);
        END IF;
    END IF;
  EXCEPTION WHEN OTHERS THEN BHU_LOGS(10,'IN EXCEPTION SQLCODE '||SQLERRM,'clob10');
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetDetailCollectionName RETURN VARCHAR2 deterministic IS
  -- András APEX_UPGRADE; function changed to deterministic.
  BEGIN
    Return(RequestDetailCollection);
  END;

  FUNCTION GetRequestMsgCollectionName RETURN VARCHAR2 deterministic is
  -- András APEX_UPGRADE; function added
  begin
    return RequestMessageCollection;
  end;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE DeleteCollection(DeletedList WWV_Flow_Global.Vc_Arr2,
                             SeqIdList   WWV_Flow_Global.Vc_Arr2)IS

  BEGIN
    IF(DeletedList.COUNT>0)THEN
      FOR i IN DeletedList.FIRST..DeletedList.LAST LOOP
        Apex_Collection.Delete_Member(P_Collection_Name => RequestDetailCollection,
                                      P_Seq => SeqIdList(DeletedList(i)));
      END LOOP;
    END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetMd5(SeqNr NUMBER) RETURN VARCHAR2 IS

    CURSOR GetMd5(CollectionName VARCHAR2, SeqNr NUMBER) IS
      SELECT Wwv_Flow_Item.Md5(C001, C002, C003, D001)
        FROM Apex_Collections
        WHERE Collection_Name = CollectionName AND
              Seq_Id = SeqNr;

    Result VARCHAR2(10000);

  BEGIN
    OPEN GetMd5(GetDetailCollectionName, SeqNr);
    FETCH GetMd5 INTO Result;
    CLOSE GetMd5;
    RETURN Result;
  END;

  ---------------------------------------------------------------------------------------------------------------------
  PROCEDURE UpdateDetailMember(SeqNr            NUMBER,
                               Deleted          BOOLEAN,
                               RequestType      Hc_Booked_Days.Type_Code%TYPE,
                               PeriodCode       Hc_Booked_Days.Pediod_Code%TYPE,      --> pass allowed List
                               AllowedPeriods   VARCHAR2,
                               theDay           Hc_Request_Detail.Day_Req%TYPE
                              ) IS


  BEGIN

    IF(Deleted)THEN
      Apex_Collection.Delete_Member(P_Collection_Name => RequestDetailCollection,
                                    P_Seq => SeqNr);
    ELSIF(SeqNr IS NULL)THEN
      Apex_Collection.Add_Member(P_Collection_Name => RequestDetailCollection,
                                 P_C001 => RequestType,
                                 P_C002 => PeriodCode,
                                 P_C003 => AllowedPeriods,
                                 P_D001 => theDay,
                                 P_Generate_Md5 => 'YES'
                                );
    ELSIF(GetMd5(SeqNr) != Wwv_Flow_Item.Md5(RequestType, PeriodCode, AllowedPeriods, theDay))THEN
      Apex_Collection.Update_Member(P_Collection_Name => RequestDetailCollection,
                                    P_Seq => SeqNr,
                                    P_C001 => RequestType,
                                    P_C002 => PeriodCode,
                                    P_C003 => AllowedPeriods,
                                    P_D001 => theDay
                                   );

    END IF;
  END;


  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION TransformDeletedList(DeletedList WWV_Flow_Global.Vc_Arr2) RETURN WWV_Flow_Global.Vc_Arr2 IS

    Result WWV_Flow_Global.Vc_Arr2;

  BEGIN
    IF(DeletedList.COUNT>0)THEN
      FOR i IN DeletedList.FIRST..DeletedList.LAST LOOP
        Result(DeletedList(i)) := 'D';
      END LOOP;
    END IF;
    Return(Result);
  END;


  ---------------------------------------------------------------------------------------------------------------------
  --
  -- To get values back from the tabular report on submit use the Varchar2 arrays Apex_Application.G_F01 ==> Apex_Application.G_F50
  -- To determine what array corresponds at what data look at the source code of the page :
  --
  --  Ex: report layout is as follows:
  --
  --     Delete (checkbox) |SeqId | Requested Day | Request Type | Period Code | Status Code | Allowed Periods
  --         G_F01          |G_F02 | G_F03         | G_F03        | G_F04       | G_F05       | G_F06
  --
  --
  -- <input type="checkbox" name="f01" value="1" class="row-selector" id="f01_0001" />     ==> Name=f01 ---> Apex_Application.G_F01
  -- <input type="hidden" name="f02" value="1"  id="f02_0001" />                           ==> Name=f02 ---> Apex_Application.G_F02
  --
  --

  PROCEDURE UpdateDetailCollection(DeletedList      WWV_Flow_Global.Vc_Arr2,
                                   SeqIdList        WWV_Flow_Global.Vc_Arr2,
                                   DayList          WWV_Flow_Global.Vc_Arr2,
                                   ReqTypeList      WWV_Flow_Global.Vc_Arr2,
                                   PeriodList       WWV_Flow_Global.Vc_Arr2,        --> Modify Header, pass the allowed List as it is used to build MD5
                                   AllowedPerList   WWV_Flow_Global.Vc_Arr2
                                  ) IS

    NewDeletedList WWV_Flow_Global.Vc_Arr2;

  BEGIN
    IF(ReqTypeList.COUNT>0)THEN
      NewDeletedList := TransformDeletedList(DeletedList);
      FOR i IN ReqTypeList.FIRST..ReqTypeList.LAST LOOP
        UpdateDetailMember(SeqIdList(i),
                           NewDeletedList.EXISTS(i),
                           ReqTypeList(i),
                           PeriodList(i),
                           AllowedPerList(i),
                           DayList(i)
                          );
      END LOOP;
    END IF;
  END;


  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetInterval RETURN DateInterval IS

    CURSOR GetCollection(CollectionName VARCHAR2) IS
      SELECT Min(D001) Start_Day,
             Max(D001) End_Day
        FROM Apex_Collections
        WHERE Collection_Name = CollectionName;

    Result DateInterval;

  BEGIN
    OPEN GetCollection(Hc_Apex_Pck.GetDetailCollectionName);
    FETCH GetCollection INTO Result.StartDate, Result.EndDate;
    CLOSE GetCollection;
    RETURN(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateRequestFromCollection(CompanyId   Hc_Request_Detail.Company_Id%TYPE,
                                        UserId      Hc_Request_Detail.User_Id%TYPE,
                                        RequestType Hc_Requests.Req_Type%TYPE) IS

    CURSOR GetCollection(CollectionName VARCHAR2) IS
      SELECT Seq_Id,
             D001 Requested_Day,
             D002 Replace_Day,
             C001 Request_Type,
             C002 Period_Code,
             N001 Nr_Hours_AM, -- AM Hr
             N002 Nr_Hours_PM -- PM Hr
        FROM Apex_Collections
        WHERE Collection_Name = CollectionName;


    NewId       Hc_Requests.Id%TYPE;
    theInterval DateInterval;
    v_notification_email VARCHAR2(30000);
    v_request_code varchar2(10);
    l_total      number;
    l_illness    number;

  BEGIN
    IF(Apex_Collection.Collection_Member_Count(Hc_Apex_Pck.GetDetailCollectionName)>0)THEN
     if RequestType = Hc_Requests_Pck.RequestType then
        select count(*), count(case when c001 = 'I' then 1 end)
          into l_total, l_illness
          from apex_collections
         where collection_name = Hc_Apex_Pck.GetDetailCollectionName;

        if l_illness > 0 and l_illness < l_total then
            raise_application_error(-20001, 'Submit illness and other leave in separate requests.' );
        end if;
      end if;
      theInterval := GetInterval;
      NewId := Hc_Requests_Pck.CreateRequest(theInterval.StartDate, theInterval.EndDate, RequestType);
      FOR i IN GetCollection(Hc_Apex_Pck.GetDetailCollectionName) LOOP
           v_request_code := i.Request_Type;
           Hc_Requests_Pck.CreateRequestDetail(NewId, CompanyId, UserId, i.Request_Type, i.Requested_Day , i.Period_Code, i.Nr_Hours_AM, i.Nr_Hours_PM, i.Replace_Day);
      END LOOP;
      Commit;
      Apex_Collection.Truncate_Collection(Hc_Apex_Pck.GetDetailCollectionName);
      if (v_request_code = 'I') Then
        Select listagg(EMAIL_ADDRESS, ', ') INTO v_notification_email from HC_ILLNESS_APPROVAL_HR where IS_active= 'Y';
        Hc_Mail_Pck.SendMail('ILL_SUBMITTED',NewId,Hc_Mail_Pck.UserMailAddress);
        Hc_Mail_Pck.SendMail('INFORM_HR' , NewId, v_notification_email);
      else
        Hc_Mail_Pck.SendMail(Hc_Mail_Pck.ConfirmSubmitTemplate,NewId,Hc_Mail_Pck.UserMailAddress);
        Hc_Mail_Pck.SendMail(Hc_Mail_Pck.InformManagerTemplate,NewId,Hc_Mail_Pck.MgrMailAddress);
      END IF;
      Commit;
    END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetMsgFromCollection(Separator VARCHAR2) RETURN VARCHAR2 IS

    CURSOR GetCollection(CollectionName VARCHAR2) IS
      SELECT --Seq_Id,
             --D001 Requested_Day,
             --C001 Period_Code,
             Distinct(C002) theMsg
        FROM Apex_Collections
        WHERE Collection_Name = CollectionName;

    Result VARCHAR2(32000);

  BEGIN
--    IF(Apex_Collection.Collection_Member_Count(Hc_Apex_Pck.RequestMessageCollection)>0)THEN
    FOR i IN GetCollection(Hc_Apex_Pck.RequestMessageCollection) LOOP
      IF(Result IS NULL)THEN
        Result := i.theMsg;
      ELSE
        Result := Result||Separator||i.theMsg;
      END IF;
    END LOOP;
    Apex_Collection.Truncate_Collection(Hc_Apex_Pck.RequestMessageCollection);
--    END IF;
--    Result := Apex_Collection.Collection_Member_Count(Hc_Apex_Pck.RequestMessageCollection);
    Return(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE PostApproval(ReqId     Hc_Requests.Id%TYPE,
                         OldStatus Hc_Request_Detail.Status_Code%TYPE,
                         NewStatus Hc_Request_Detail.Status_Code%TYPE)IS
  -- Variables
     l_cnt       INTEGER;
     v_type_Code varchar2(100);
  BEGIN
  select CASE
           WHEN MIN(CASE WHEN d.type_code = 'I' THEN 1 ELSE 0
                    END) = 1 THEN 'I' ELSE 'els' END into v_type_Code
      from hc_request_detail d join hc_requests r on r.id = d.req_id
        where d.req_id = ReqId;
    IF(OldStatus = Hc_Requests_Pck.DayPendingStatus)THEN
      IF(NewStatus = Hc_Requests_Pck.DayApprovedStatus)THEN
            IF v_type_code = 'I' THEN
                Hc_Mail_Pck.SendMail('ILLNESS_CONFIRM_ACCEPT', ReqId, Hc_Mail_Pck.UserMailAddress);
            ELSE
                Hc_Mail_Pck.SendMail(Hc_Mail_Pck.ConfirmAcceptTemplate, ReqId, Hc_Mail_Pck.UserMailAddress);
            END IF;
        -- add a check so only relevant mails are sent to allocation desk (consulting)
        -- check if the user is from the Cost Allocation Desk Group
        SELECT COUNT(1)
          INTO l_cnt
          FROM HC_REQUESTS r,
               HC_REQUEST_DETAIL d,
               HC_MONITORED_USER_LIST m,
               HC_EMPLOYEES e
         WHERE r.id      = ReqId
           AND d.REQ_ID  = r.ID
           AND e.USER_ID = d.USER_ID
           AND m.user_id = e.user_id
           AND ROWNUM    = 1;

        -- send the email only if needed
        IF l_cnt <> 0
        THEN
            IF v_type_code = 'I' THEN
                Hc_Mail_Pck.SendMail('ILLNESS_INFORM_ALLOC', ReqId, Hc_Mail_Pck.AllocDeskMailAddress);
            ELSE
                Hc_Mail_Pck.SendMail(Hc_Mail_Pck.InformAllocTemplate, ReqId, Hc_Mail_Pck.AllocDeskMailAddress);
            END IF;
        END IF;
      ELSIF(NewStatus = Hc_Requests_Pck.DayRejectedStatus)THEN
           IF v_type_code = 'I' THEN
                Hc_Mail_Pck.SendMail('ILLNESS_CONFIRM_REJECT', ReqId ,Hc_Mail_Pck.UserMailAddress);
           ELSE
                Hc_Mail_Pck.SendMail(Hc_Mail_Pck.ConfirmRejectTemplate, ReqId ,Hc_Mail_Pck.UserMailAddress);
           END IF;
      END IF;
    END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE PostOvtApproval(ReqId     Hc_Overtime_Request.Id%TYPE,
                            OldStatus Hc_Overtime_Request_Detail.Status_Code%TYPE,
                            NewStatus Hc_Overtime_Request_Detail.Status_Code%TYPE)
  IS
  BEGIN
    IF (OldStatus = HC_OVT_REQUESTS_PCK.DayPendingStatus)
    THEN
      IF (NewStatus = HC_OVT_REQUESTS_PCK.DayApprovedStatus)
      THEN
        Hc_Mail_Pck.SendOvtMail(Hc_Mail_Pck.OvtConfirmAcceptTemplate, ReqId, Hc_Mail_Pck.UserMailAddress);
          -- add a check so only relevant mails are sent to allocation desk (consulting)
        Hc_Mail_Pck.SendOvtMail(Hc_Mail_Pck.OvtInformAllocTemplate, ReqId, Hc_Mail_Pck.AllocDeskMailAddress);
      ELSIF (NewStatus = HC_OVT_REQUESTS_PCK.DayRejectedStatus)
      THEN
        Hc_Mail_Pck.SendOvtMail(Hc_Mail_Pck.OvtConfirmRejectTemplate, ReqId ,Hc_Mail_Pck.UserMailAddress);
      END IF;
    END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetOvertimeCollectionName RETURN VARCHAR2 IS

  BEGIN
    Return(RequestOvertimeCollection);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE GenerateOvtDetails(StartDate  DATE,
                               EndDate    DATE) IS

  BEGIN
    Apex_Collection.Create_Or_Truncate_Collection(P_Collection_Name => RequestOvertimeCollection);
    IF(StartDate IS NOT NULL AND EndDate IS NOT NULL)THEN
      FOR i IN 0 .. (EndDate-StartDate) LOOP
        Apex_Collection.Add_Member(P_Collection_Name => RequestOvertimeCollection,
                                   P_D001 => StartDate+i,
                                   P_N001 => 0, -- AM Hr
                                   P_N002 => 0, -- AM Min
                                   P_N003 => 0, -- PM Hr
                                   P_N004 => 0, -- PM Min
                                   P_N005 => 0, -- Nr Hrs
                                   P_C001 => 100, -- Dflt Pct, Place this in a parameter
                                   P_Generate_Md5 => 'YES'
                                  );
      END LOOP;
    END IF;
  END;
  ---------------------------------------------------------------------------------------------------------------------
  PROCEDURE UpdateOvtCollection(SeqId       NUMBER,
                                theDay      DATE,
                                Am_Hr       NUMBER,
                                Am_Min      NUMBER,
                                Pm_Hr       NUMBER,
                                Pm_Min      NUMBER,
                                NrHr        NUMBER,
                                PctRecup    NUMBER
                                ) IS


  BEGIN
    Apex_Collection.Update_Member(P_Collection_Name => RequestOvertimeCollection,
                                    P_Seq => SeqId,
                                    P_D001 => theDay,
                                    P_N001 => Am_Hr,
                                    P_N002 => Am_Min,
                                    P_N003 => Pm_Hr,
                                    P_N004 => Pm_Min,
                                    P_N005 => NrHr,
                                    P_C001 => PctRecup
                                   );
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE DeleteOvtCollection(SeqId NUMBER)IS

  BEGIN
    Apex_Collection.Delete_Member(P_Collection_Name => RequestOvertimeCollection,
                                  P_Seq => SeqId);
  END;
  ---------------------------------------------------------------------------------------------------------------------
  PROCEDURE AddToOvtCollection(theDay      DATE,
                               Am_Hr       NUMBER,
                               Am_Min      NUMBER,
                               Pm_Hr       NUMBER,
                               Pm_Min      NUMBER,
                               NrHr        NUMBER,
                               PctRecup    NUMBER
                                ) IS


  BEGIN
    Apex_Collection.Add_Member(P_Collection_Name => RequestOvertimeCollection,
                               P_D001 => theDay,
                               P_N001 => Am_Hr,
                               P_N002 => Am_Min,
                               P_N003 => Pm_Hr,
                               P_N004 => Pm_Min,
                               P_N005 => NrHr,
                               P_C001 => PctRecup
                                   );
  END;


  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetDetailsFromCollection RETURN DetailList IS

    Result DetailList;

  BEGIN
    OPEN GetDates;
    FETCH GetDates BULK COLLECT INTO Result;
    CLOSE GetDates;
    RETURN(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION CreateOvtRequest(CompanyId       IN Hc_Overtime_Request.Company_Id%TYPE,
                            UserId          IN Hc_Overtime_Request.User_Id%TYPE,
                            theDescription  IN OUT Hc_Overtime_Request.Description%TYPE) RETURN Hc_Overtime_Request.Id%TYPE IS

    Result Hc_Overtime_Request.Id%TYPE;

  BEGIN
    INSERT
      INTO Hc_Overtime_Request(Id, Company_Id, User_Id, Date_Created, Description)
        VALUES(Ovt_Req_seq.NEXTVAL, CompanyId, UserId, SYSDATE, theDescription) RETURNING Id INTO Result;
    Return(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateOvtRequestDetail(ReqId      Hc_Overtime_Request.Id%TYPE,
                                   StatusCode Hc_Overtime_Request_Detail.Status_Code%TYPE,
                                   StartDate  Hc_Overtime_Request_Detail.Start_Date%TYPE,
                                   EndDate    Hc_Overtime_Request_Detail.End_Date%TYPE,
                                   NrHours    Hc_Overtime_Request_Detail.Nr_Hours%TYPE,
                                   PayedRecup Hc_Overtime_Request_Detail.Payed_Recup%TYPE,
                                   PctRecup   Hc_Overtime_Request_Detail.Pct_Recup%TYPE)IS
  -- András - APEX Upgrade - 2018-04 - round the nr_hours value

  BEGIN
    INSERT
      INTO Hc_Overtime_Request_Detail(Id, Req_Id, Status_Code, Start_Date, End_Date, Nr_Hours, Payed_Recup, Pct_Recup)
      VALUES(Ovt_Req_detail_seq.NEXTVAL, ReqId, StatusCode, StartDate, EndDate, round(NrHours,2), PayedRecup, PctRecup);
  END;

  ---------------------------------------------------------------------------------------------------------------------
  -- We receive date, hrs and min as separated values
  -- we rebuild full dates
  -- when built, If start date is bigger than end date we assume it is night shift
  -- so increase end date of one day
  -- ex:
  -- we receive 05/02/2012, 23:00 for start hrs and min,  01:15 for end hrs and min
  -- interval is therefore 05/02/2012 23:00 until 06/02/2012 01:15
  --
  FUNCTION CalculateHours (theDay   DATE,
                           StartHrs NUMBER,
                           StartMin NUMBER,
                           EndHrs   NUMBER,
                           EndMin   NUMBER,
                           PctRecup NUMBER)RETURN Overtime IS

    Result Overtime;

  BEGIN
    Result.StartDate := To_Date(To_Char(theDay, DateFormatWithoutHr)||' '||StartHrs||':'||StartMin, DateFormatWithHr);
    Result.EndDate := To_Date(To_Char(theDay, DateFormatWithoutHr)||' '||EndHrs||':'||EndMin, DateFormatWithHr);
    IF(Result.StartDate>Result.EndDate)THEN
      Result.EndDate:=Result.EndDate+1;
    END IF;
    Result.NrHours := (Result.EndDate-Result.StartDate)*24;
    Result.PctRecup := PctRecup;
    Return(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateOvertimeRequest(CompanyId   Hc_Overtime_Request.Company_Id%TYPE,
                                  UserId      Hc_Overtime_Request.User_Id%TYPE,
                                  Description Hc_Overtime_Request.Description%TYPE) IS

    TheList        DetailList;
    TheReqId       Hc_Overtime_Request.Id%TYPE;
    theDescription Hc_Overtime_Request.Description%TYPE;
    OvertimeInfo   Overtime;
  BEGIN
    TheList := GetDetailsFromCollection;
    IF(TheList.COUNT>0)THEN
      theDescription := Nvl(Description, 'Request for Overtime '||To_Char(Sysdate, DateFormatWithoutHr));
      TheReqId := CreateOvtRequest(CompanyId, UserId, theDescription);
      FOR i IN TheList.FIRST..TheList.LAST LOOP
       OvertimeInfo := CalculateHours(TheList(i).Requested_Day, TheList(i).AM_Hours, TheList(i).AM_Mins, TheList(i).PM_Hours, TheList(i).PM_Mins, TheList(i).Pct_Recup );
       CreateOvtRequestDetail(TheReqId, PendingStatus, OvertimeInfo.StartDate , OvertimeInfo.EndDate, OvertimeInfo.NrHours, RecupType, OvertimeInfo.PctRecup);
      END LOOP;
    END IF;
    Apex_Collection.Create_Or_Truncate_Collection(P_Collection_Name => RequestOvertimeCollection);
    --
    COMMIT;
    -- Add Mail Confirmation Here
    -- Add Mail info for Manager here ...
    -- Ida - 2016.09.21 - Added email confirmation
    Hc_Mail_Pck.SendOVTMail(Hc_Mail_Pck.OvtConfirmSubmitTemplate,TheReqId,Hc_Mail_Pck.UserMailAddress);
    COMMIT;
    --
    Hc_Mail_Pck.SendOVTMail(Hc_Mail_Pck.OvtInformManagerTemplate,TheReqId,Hc_Mail_Pck.MgrMailAddress);
    --
    COMMIT;
  END;
  ---------------------------------------------------------------------------------------------------------------------

  --PROCEDURE CheckAndCreateOvertimeCounter()

END;
/