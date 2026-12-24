create or replace PACKAGE  "HC_APEX_PCK" IS
/*
   --------------------------------------------------------------------------------------------------------------------
   -- Add Exception Handling


   --------------------------------------------------------------------------------------------------------------------
*/

  ---------------------------------------------------------------------------------------------------------------------

  RequestDetailCollection    CONSTANT VARCHAR2(100):= 'HC_REQUEST_DAYS';
  QueriedRecord              CONSTANT VARCHAR2(2):= 'Q';
  NewRecord                  CONSTANT VARCHAR2(2):= 'N';
  UpdatedRecord              CONSTANT VARCHAR2(2):= 'U';

  RequestMessageCollection   CONSTANT VARCHAR2(100):= 'HC_REQUEST_MSG';

  RequestOvertimeCollection  CONSTANT VARCHAR2(100):= 'HC_REQUEST_OVT_DAYS';
  RecupType                  CONSTANT VARCHAR2(100):= 'A';
  DraftStatus                CONSTANT VARCHAR2(100):= 'D';
  PendingStatus              CONSTANT VARCHAR2(100):= 'P';
  DateFormatWithHr           CONSTANT VARCHAR2(25):= 'dd-mm-yyyy hh24:mi';
  DateFormatWithoutHr        CONSTANT VARCHAR2(25):= 'dd-mm-yyyy';



  ---------------------------------------------------------------------------------------------------------------------

  CURSOR GetDates IS
    SELECT Seq_Id,                                                        -- f02
         D001 Requested_Day,                                            -- f03
         N001 AM_Hours,
         N002 AM_Mins,
         N003 PM_Hours,
         N004 PM_Mins,
         N005 Nr_Hrs,
         C001 Pct_Recup   -- Can not use a number, only n001->n005 available in apex !
    FROM Apex_Collections
    WHERE Collection_Name = RequestOvertimeCollection AND
          (N001 != 0 OR N002 != 0 OR N003 != 0 OR N004 != 0 ); -- If start time is 00:00 and end time is 00:00 then no extra hrs

  ---------------------------------------------------------------------------------------------------------------------

  TYPE DateInterval IS RECORD (StartDate DATE,
                               EndDate   DATE);

  ---------------------------------------------------------------------------------------------------------------------

  TYPE DetailList IS TABLE OF GetDates%ROWTYPE INDEX BY BINARY_INTEGER;

  ---------------------------------------------------------------------------------------------------------------------

  TYPE Overtime IS RECORD (StartDate DATE,
                           EndDate   DATE,
                           NrHours   NUMBER,
                           PctRecup  NUMBER);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE GenerateRequestDetails(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                                   EmployeeId Hc_Booked_Days.User_Id%TYPE,
                                   StartDate  DATE,
                                   EndDate    DATE,
                                   TypeCode   Hc_Booked_Days.Type_Code%TYPE,
                                   PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                                   UnitCode   Hc_Company_Holiday_Types.Unit_Code%TYPE,
                                   AM_Hours   Hc_Booked_Days.Nr_Hours%TYPE,
                                   PM_Hours   Hc_Booked_Days.Nr_Hours%TYPE);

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
                                   ReplaceDay Hc_Employee_Public_Hol_Recup.Closed_Day%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetDetailCollectionName RETURN VARCHAR2 deterministic;

  FUNCTION GetRequestMsgCollectionName RETURN VARCHAR2 deterministic;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE DeleteCollection(DeletedList WWV_Flow_Global.Vc_Arr2,
                             SeqIdList   WWV_Flow_Global.Vc_Arr2);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE  UpdateDetailCollection(DeletedList      WWV_Flow_Global.Vc_Arr2,
                                    SeqIdList        WWV_Flow_Global.Vc_Arr2,
                                    DayList          WWV_Flow_Global.Vc_Arr2,
                                    ReqTypeList      WWV_Flow_Global.Vc_Arr2,
                                    PeriodList       WWV_Flow_Global.Vc_Arr2,
                                    AllowedPerList   WWV_Flow_Global.Vc_Arr2
                                   );
  ---------------------------------------------------------------------------------------------------------------------


  PROCEDURE CreateRequestFromCollection(CompanyId   Hc_Request_Detail.Company_Id%TYPE,
                                        UserId      Hc_Request_Detail.User_Id%TYPE,
                                        RequestType Hc_Requests.Req_Type%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetMsgFromCollection(Separator VARCHAR2) RETURN VARCHAR2;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE PostApproval(ReqId     Hc_Requests.Id%TYPE,
                         OldStatus Hc_Request_Detail.Status_Code%TYPE,
                         NewStatus Hc_Request_Detail.Status_Code%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE PostOvtApproval(ReqId     Hc_Overtime_Request.Id%TYPE,
                            OldStatus Hc_Overtime_Request_Detail.Status_Code%TYPE,
                            NewStatus Hc_Overtime_Request_Detail.Status_Code%TYPE);
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetOvertimeCollectionName RETURN VARCHAR2;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE GenerateOvtDetails(StartDate  DATE,
                               EndDate    DATE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE UpdateOvtCollection(SeqId       NUMBER,
                                theDay      DATE,
                                Am_Hr       NUMBER,
                                Am_Min      NUMBER,
                                Pm_Hr       NUMBER,
                                Pm_Min      NUMBER,
                                NrHr        NUMBER,
                                PctRecup    NUMBER
                                );

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE DeleteOvtCollection(SeqId NUMBER);

  ---------------------------------------------------------------------------------------------------------------------
  PROCEDURE AddToOvtCollection(theDay      DATE,
                               Am_Hr       NUMBER,
                               Am_Min      NUMBER,
                               Pm_Hr       NUMBER,
                               Pm_Min      NUMBER,
                               NrHr        NUMBER,
                               PctRecup    NUMBER
                                );
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateOvertimeRequest(CompanyId   Hc_Overtime_Request.Company_Id%TYPE,
                                  UserId      Hc_Overtime_Request.User_Id%TYPE,
                                  Description Hc_Overtime_Request.Description%TYPE);
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetDetailsFromCollection RETURN DetailList;

  ---------------------------------------------------------------------------------------------------------------------

END;
/