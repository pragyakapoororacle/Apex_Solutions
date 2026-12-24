create or replace PACKAGE  "HC_REQUESTS_PCK" IS

/*
   --------------------------------------------------------------------------------------------------------------------
   -- Add Exception Handling


   --------------------------------------------------------------------------------------------------------------------
*/
  ---------------------------------------------------------------------------------------------------------------------

  TYPE DayInfo IS RECORD ( EmployeeId        Hc_Employees.User_Id%TYPE,
                           TheDay            DATE,
                           RequestType       Hc_Request_Detail.Type_Code%TYPE,
                           PeriodCode        Hc_Request_Detail.Pediod_Code%TYPE,
                           StatusCode        Hc_Request_Detail.Status_Code%TYPE,
                           NrHoursAM         Hc_Request_Detail.Nr_Hours_AM%TYPE,
                           NrHoursPM         Hc_Request_Detail.Nr_Hours_PM%TYPE,
                           AllowedPeriods    VARCHAR2(1000)
                          );
  TYPE Daylist IS TABLE OF DayInfo INDEX BY BINARY_INTEGER;

  TYPE DayInfoLookup IS RECORD ( EmployeeId        Hc_Employees.User_Id%TYPE,
                                 TheDay            DATE,
                                 RequestType       Hc_Request_Detail.Type_Code%TYPE,
                                 RequestTypeDesc   Hc_Holiday_Types.Description%TYPE,
                                 StatusCode        Hc_Request_Detail.Status_Code%TYPE,
                                 PeriodCode        Hc_Request_Detail.Pediod_Code%TYPE,
                                 PeriodDescription Hc_Day_Periods.Description%TYPE/*,
                                 CounterUnit       Hc_Company_Holiday_Types.Unit_Code%TYPE,
                                 NrHoursAM         Hc_Request_Detail.Nr_Hours_AM%TYPE,
                                 NrHoursPM         Hc_Request_Detail.Nr_Hours_PM%TYPE*/
                                 );
  TYPE DaylistLookup IS TABLE OF DayInfoLookup INDEX BY BINARY_INTEGER;

  TYPE RequestMsg IS RECORD (TheDay         DATE,
                             PeriodCode     Hc_Request_Detail.Pediod_Code%TYPE,
                             theMsg         VARCHAR2(250));

  TYPE MsgList IS TABLE OF RequestMsg INDEX BY BINARY_INTEGER;

  TYPE RequestDetails IS RECORD(theDayList  Daylist,
                                theMsgList  MsgList);

  TYPE SchemeDetails IS TABLE OF Hc_Emp_Working_Scheme_Detail%ROWTYPE INDEX BY BINARY_INTEGER;

  ---------------------------------------------------------------------------------------------------------------------

  NewRequest              CONSTANT VARCHAR2(100):= 'P';
  DayPendingStatus        CONSTANT VARCHAR2(2):= 'P';
  DayApprovedStatus       CONSTANT VARCHAR2(2):= 'A';
  DayCancelledStatus      CONSTANT VARCHAR2(2):= 'C';
  DayRejectedStatus       CONSTANT VARCHAR2(2):= 'R';
  RequestType             CONSTANT VARCHAR2(2):= 'R';
  CancelType              CONSTANT VARCHAR2(2):= 'C';
  ClosedDay               CONSTANT VARCHAR2(2):= 'C';
  LegalCounter            CONSTANT VARCHAR2(2):= 'L';
  InService               CONSTANT VARCHAR2(2):= 'Y';
  ClosedDayType           CONSTANT VARCHAR2(2):= 'C';
  DateFormat              CONSTANT VARCHAR2(20) := 'DD-MM-YYYY';

  HourUnit                CONSTANT VARCHAR2(2):= 'H';
  DayUnit                 CONSTANT VARCHAR2(2):= 'D';

  HalfDayNrHours          CONSTANT NUMBER:= 4;
  ReqApprovedStatus       CONSTANT VARCHAR2(2):= 'A';

  ---------------------------------------------------------------------------------------------------------------------
   -- Gererate Request Details for counters in Day
  FUNCTION GenerateRequestDetails(CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                  EmployeeId Hc_Request_Detail.User_Id%TYPE,
                                  StartDate  DATE,
                                  EndDate    DATE,
                                  TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                  PeriodCode Hc_Request_Detail.Pediod_Code%TYPE,
                                  requestedSPECday in date default null
                                  ) RETURN RequestDetails;

  ---------------------------------------------------------------------------------------------------------------------
   -- Gererate Request Details for counters in Hours
  FUNCTION GenerateRequestDetailsHours(CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                       EmployeeId Hc_Request_Detail.User_Id%TYPE,
                                       StartDate  DATE,
                                       EndDate    DATE,
                                       TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                       NrHoursAm  Hc_Request_Detail.Nr_Hours_AM%TYPE,
                                       NrHoursPm  Hc_Request_Detail.Nr_Hours_PM%TYPE) RETURN RequestDetails;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION CreateRequest(theStartDate Hc_Requests.Start_Date%TYPE,
                         theEndDate   Hc_Requests.End_Date%TYPE,
                         ReqType      Hc_Requests.Req_Type%TYPE DEFAULT RequestType) RETURN Hc_Requests.Id%TYPE;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateRequestDetail(ReqId      Hc_Request_Detail.Req_Id%TYPE,
                                CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                UserId     Hc_Request_Detail.User_Id%TYPE,
                                TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                DayReq     Hc_Request_Detail.Day_Req%TYPE,
                                PeriodCode Hc_Request_Detail.Pediod_Code%TYPE,
                                ReplaceDay  Hc_Employee_Public_Hol_Recup.Closed_Day%TYPE DEFAULT NULL
                               );

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateRequestDetail(ReqId      Hc_Request_Detail.Req_Id%TYPE,
                                CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                UserId     Hc_Request_Detail.User_Id%TYPE,
                                TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                DayReq     Hc_Request_Detail.Day_Req%TYPE,
                                PeriodCode Hc_Request_Detail.Pediod_Code%TYPE,
                                NrHoursAM  Hc_Request_Detail.Nr_Hours_AM%TYPE,
                                NrHoursPM  Hc_Request_Detail.Nr_Hours_PM%TYPE,
                                ReplaceDay  Hc_Employee_Public_Hol_Recup.Closed_Day%TYPE DEFAULT NULL
                               );

  ---------------------------------------------------------------------------------------------------------------------


  PROCEDURE AddBookedDays(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                          UserId     Hc_Booked_Days.User_Id%TYPE,
                          DayReq     Hc_Booked_Days.Day_Req%TYPE,
                          PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                          TypeCode   Hc_Booked_Days.type_Code%TYPE,
                          StatusCode Hc_Booked_Days.Status_Code%TYPE,
                          NrHours    Hc_Booked_Days.Nr_Hours%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE SetBookedDayStatus(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                               UserId     Hc_Booked_Days.User_Id%TYPE,
                               DayReq     Hc_Booked_Days.Day_Req%TYPE,
                               PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                               NewStatus  Hc_Booked_Days.Status_Code%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE RemoveBookedDay(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                            UserId     Hc_Booked_Days.User_Id%TYPE,
                            DayReq     Hc_Booked_Days.Day_Req%TYPE,
                            PeriodCode Hc_Booked_Days.Pediod_Code%TYPE);
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION BookDayExists(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                         UserId     Hc_Booked_Days.User_Id%TYPE,
                         DayReq     Hc_Booked_Days.Day_Req%TYPE,
                         PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                         TypeCode   Hc_Booked_Days.Type_Code%TYPE)RETURN BOOLEAN;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetRequestType(ReqId  Hc_Requests.Id%TYPE) RETURN Hc_Requests.Req_Type%TYPE;
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE SetRequestStatus(ReqId  Hc_Requests.Id%TYPE, NewStatus Hc_Request_Detail.Status_Code%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ApplyClosedDays(theYear   NUMBER,
                            CompanyId Hc_Companies.Id%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE InsertBookedDay (CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                             UserId     Hc_Booked_Days.User_Id%TYPE,
                             DayReq     Hc_Booked_Days.Day_Req%TYPE,
                             PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                             TypeCode   Hc_Booked_Days.type_Code%TYPE,
                             StatusCode Hc_Booked_Days.Status_Code%TYPE,
                             NrHoursAM  Hc_Booked_Days.Nr_Hours%TYPE,
                             NrHoursPM  Hc_Booked_Days.Nr_Hours%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ChangeBookedDayStatus(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                                  UserId     Hc_Booked_Days.User_Id%TYPE,
                                  DayReq     Hc_Booked_Days.Day_Req%TYPE,
                                  PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                                  NewStatus  Hc_Booked_Days.Status_Code%TYPE);
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE DeleteBookedDay(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                            UserId     Hc_Booked_Days.User_Id%TYPE,
                            DayReq     Hc_Booked_Days.Day_Req%TYPE,
                            PeriodCode Hc_Booked_Days.Pediod_Code%TYPE);
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE SetRequestDates(ReqId  Hc_Requests.Id%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION DeltaCredit (CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                        TypeCode   Hc_Booked_Days.type_Code%TYPE,
                        PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                        BaseCredit NUMBER,
                        NrHoursAM  Hc_Booked_Days.Nr_Hours%TYPE,
                        NrHoursPM  Hc_Booked_Days.Nr_Hours%TYPE) RETURN NUMBER;


  --------------------------------------------------------------------------------------------------

  FUNCTION GetCompanyCounter(CompanyId Hc_Company_Holiday_Types.Company_Id%TYPE,
                             TypeCode  Hc_Company_Holiday_Types.Type_Code%TYPE
                              )RETURN Hc_Company_Holiday_Types%ROWTYPE;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetRequestDetails(ReqId Hc_Request_Detail.Req_Id%TYPE) RETURN DaylistLookup;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION ApplyClosedDayToUser(theYear   NUMBER,
                                CompanyId Hc_Companies.Id%TYPE,
                                UserId    Hc_Employees.User_Id%TYPE) RETURN NUMBER;
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetCompanyTypesUnit(CompanyId    Hc_Company_Holiday_Types.Company_Id%TYPE,
                               CounterType  Hc_Company_Holiday_Types.Type_Code%TYPE) RETURN Hc_Company_Holiday_Types.Unit_Code%TYPE;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetWorkingSchemeDetails(WsId Hc_Employee_Working_Scheme.Id%TYPE)RETURN SchemeDetails;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION thereIsOverlap(OldStartDate DATE,
                          OldEndDate   DATE,
                           NewStartDate DATE,
                           NewEndDate   DATE ) RETURN BOOLEAN;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE RemoveIntervalDays(WsId       Hc_Emp_Working_Scheme_Detail.Ws_Id%TYPE,
                               DayCode    Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                               PeriodCode Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                               TypeCode   Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE);
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE AddIntervalDays(WsId       Hc_Emp_Working_Scheme_Detail.Ws_Id%TYPE,
                            DayCode    Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                            PeriodCode Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                            TypeCode   Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE);

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ModifyInterval(WsId         Hc_Employee_Working_Scheme.Id%TYPE,
                           CompanyId    Hc_Employee_Working_Scheme.Company_Id%TYPE,
                           UserId       Hc_Employee_Working_Scheme.User_Id%TYPE,
                           OldStartDate DATE,
                           OldEndDate   DATE,
                            NewStartDate DATE,
                            NewEndDate   DATE );
  ---------------------------------------------------------------------------------------------------------------------


   Tmp_Id  Hc_Requests.Id%TYPE; -- Used from trigger on HC_CANCEL_BOOKED_DAYS_VW to cancel requests.

  ---------------------------------------------------------------------------------------------------------------------


END;
/