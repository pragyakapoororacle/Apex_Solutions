create or replace PACKAGE BODY  "HC_REQUESTS_PCK" IS


  ---------------------------------------------------------------------------------------------------------------------
  -- Changes:
  -- TVE 13/01/2012 --> Problem booking on 29/02/2012 --> Change Logic ...
  -- András 2019-03-06 --> adding Special Day for recup type requests.


/*
  FUNCTION CheckDatesInRange(StartDate   DATE,
                             EndDate     DATE,
                             CurrentDate DATE) RETURN BOOLEAN IS
    DateToCheck DATE;
    Result BOOLEAN;

  BEGIN
    IF(StartDate IS NULL OR EndDate IS  NULL)THEN
      Result := TRUE;
    ELSE
      DateToCheck := To_Date(To_Char(CurrentDate,'dd-mm-')||To_Char(StartDate, 'YYYY'), DateFormat);
      Result := DateToCheck BETWEEN StartDate AND EndDate;
    END IF;
    Return(Result);
  END;
*/
  FUNCTION CheckDatesInRange(StartDate   DATE,
                             EndDate     DATE,
                             CurrentDate DATE) RETURN BOOLEAN IS

    Result BOOLEAN;

  BEGIN
    IF(StartDate IS NULL OR EndDate IS  NULL)THEN
      Result := TRUE;
    ELSE
      Result := CurrentDate BETWEEN To_Date(To_Char(StartDate,'dd-mm-')||To_Char(CurrentDate, 'YYYY'), DateFormat) AND
                                       To_Date(To_Char(EndDate,'dd-mm-')||To_Char(CurrentDate, 'YYYY'), DateFormat);
    END IF;
    Return(Result);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION CheckCredit(CurrentCredit NUMBER,
                       DeltaNr       NUMBER) RETURN BOOLEAN IS
    Result BOOLEAN;

  BEGIN
    IF(CurrentCredit IS NULL)THEN
      Result := TRUE;
    ELSE
      Result :=  CurrentCredit >= DeltaNr;
    END IF;
    Return(Result);
  END;


  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE AddMsg(theList      IN OUT MsgList,
                   theDay       DATE,
                   PeriodCode   Hc_Request_Detail.Pediod_Code%TYPE,
                   theMsg       VARCHAR2) IS


  BEGIN
    theList(Nvl(theList.LAST,0)+1).theDay := theDay;
    theList(theList.LAST).periodCode := PeriodCode;
    theList(theList.LAST).theMsg := theMsg;
  END;

  ---------------------------------------------------------------------------------------------------------------------
   -- Gererate Request Details for counters in Day
  FUNCTION GenerateRequestDetails(CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                  EmployeeId Hc_Request_Detail.User_Id%TYPE,
                                  StartDate  DATE,
                                  EndDate    DATE,
                                  TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                  PeriodCode Hc_Request_Detail.Pediod_Code%TYPE,
                                  requestedSPECday in date default null
                                  ) RETURN RequestDetails IS

    theList             DayList;
    NonBookableDaysList Hc_Holiday_Pck.DayList;
    BookablePeriods     Hc_Request_Detail.Pediod_Code%TYPE;
    --theYear             VARCHAR2(10) := To_Char(Sysdate, 'YYYY'); -- bug HC14 -> Initialisation must be changed.
    theYear             VARCHAR2(10) := To_Char(Startdate, 'YYYY'); -- this doesn't work if booking from end 2011
    BookablePeriodsList VARCHAR2(250);                              -- some days for 2012
    NewPeriodCode       Hc_Request_Detail.Pediod_Code%TYPE;
    CounterInfo         Hc_Employee_Counters%ROWTYPE;
    TypeInfo            Hc_Company_Holiday_Types%ROWTYPE;
    PeriodWeight        NUMBER:=1;
    theDetails          RequestDetails;
    theMsgs             MsgList;
    AMBookableHrs       NUMBER;
    PMBookableHrs       NUMBER;
    --workingScheme       Hc_Holiday_Pck.WeekSchemeList;

    theTypeCode  Hc_Request_Detail.Type_Code%TYPE;

    bookableSpecialCnt number;

    BookablePeriods_orig Hc_Request_Detail.Pediod_Code%TYPE;

  BEGIN
    -- If Reference Counter then load the referenced counter ...
    /*IF()THEN
    ELSE
    END IF;*/
    -- 2019-03-06 - check the new date instead:
    bhu_logs(20,'In HC_REQ_PCK','clob20');
    CounterInfo := Hc_Holiday_Pck.GetEmployeeCounter(To_Char(nvl(requestedSPECday, StartDate), 'yyyy'),CompanyId, EmployeeId, TypeCode);
    bhu_logs(20,'In HC_REQ_PCK CINFO ','clob21');
    -- 2019-03-06
    select nvl(count(*),0) into bookableSpecialCnt /* 0,1,2 - is it a full day */
    from HC_EMPLOYEE_SPECIAL_RECUP r
    where
      r.COMPANY_ID = CompanyId and
      r.USER_ID = EmployeeId and
      r.TYPE_CODE = TypeCode and /* TODO: is this filter needed for the types? */
      r.CLOSED_DAY = requestedSPECday /* The selected day for SPEC recup */ and
      r.REPLACE_DAY is null;

    TypeInfo := GetCompanyCounter(CompanyId, TypeCode);
    Hc_Holiday_Pck.GetPublicHolidays(NonBookableDaysList, theYear, CompanyId);
    Hc_Holiday_Pck.GetBookedDays(NonBookableDaysList, theYear, CompanyId, EmployeeId);

    --workingScheme := Hc_Holiday_Pck. GetWorkingScheme(theYear, CompanyId, EmployeeId);
    FOR i IN 0..(EndDate-StartDate) LOOP
    bhu_logs(22,'In HC_REQ_PCK LOOP ','clob22');
        -- First Check if the day period is a week-end, is already booked
      BookablePeriods := Hc_Holiday_Pck.GetBookableDayPeriods(NonBookableDaysList, CompanyId, EmployeeId, StartDate+i, TypeCode, TypeInfo.Working_Day, AMBookableHrs, PMBookableHrs);
      BookablePeriods_orig := BookablePeriods;

      -- 2019-03-06
      BookablePeriods := case
        when TypeCode = '1351-S' then
          case
            when bookableSpecialCnt = 2 then BookablePeriods
            when bookableSpecialCnt = 1 and BookablePeriods = 'D' and PeriodCode = 'AM' then 'AM'
            when bookableSpecialCnt = 1 and BookablePeriods = 'D' and PeriodCode = 'PM' then 'PM'
            when bookableSpecialCnt = 1 and BookablePeriods = 'D' and PeriodCode = 'D' then 'AM'
            when bookableSpecialCnt = 1 and BookablePeriods = 'AM' and PeriodCode = 'AM' then 'AM'
            when bookableSpecialCnt = 1 and BookablePeriods = 'AM' and PeriodCode = 'D' then 'AM'
            when bookableSpecialCnt = 1 and BookablePeriods = 'PM' and PeriodCode = 'PM' then 'PM'
            when bookableSpecialCnt = 1 and BookablePeriods = 'PM' and PeriodCode = 'D' then 'PM'
            else null
          end
        else BookablePeriods
      end;

        -- we can book the day
      IF(BookablePeriods IS NOT NULL)THEN
      bhu_logs(23,'In HC_REQ_PCK CINFO ','clob23');
      -- Set Bookable period variable (Used for LOV eventually)
        IF(BookablePeriods = Hc_Holiday_Pck.DAY_Period)THEN
        bhu_logs(24,'In HC_REQ_PCK CINFO ','clob24');
        bhu_logs(240,'In HC_REQ_PCK CINFO '||BookablePeriods,'clob240');
          BookablePeriodsList:=Hc_Holiday_Pck.AM_Period||';'||Hc_Holiday_Pck.AM_Period||','||
                               Hc_Holiday_Pck.PM_Period||';'||Hc_Holiday_Pck.PM_Period||','||
                               'Day'||';'||Hc_Holiday_Pck.DAY_Period;
          NewPeriodCode := PeriodCode;
          bhu_logs(241,'In HC_REQ_PCK CINFO '||BookablePeriodsList||'NewPeriodCode '||NewPeriodCode,'clob241');
        ELSIF(BookablePeriods != Hc_Holiday_Pck.DAY_Period AND PeriodCode=Hc_Holiday_Pck.DAY_Period)THEN
        bhu_logs(25,'In HC_REQ_PCK CINFO ','clob25');
          BookablePeriodsList := BookablePeriods||';'||BookablePeriods;
          NewPeriodCode := BookablePeriods;
        ELSIF(PeriodCode=BookablePeriods)THEN
        bhu_logs(26,'In HC_REQ_PCK CINFO ','clob26');
          BookablePeriodsList := BookablePeriods||';'||BookablePeriods;
          NewPeriodCode := BookablePeriods;
        ELSE
        bhu_logs(27,'In HC_REQ_PCK CINFO ','clob27');
          BookablePeriodsList := Null;
        END IF;


        IF(BookablePeriodsList IS NOT NULL)THEN
        bhu_logs(28,'In HC_REQ_PCK CINFO ','clob28');
          IF(NewPeriodCode = Hc_Holiday_Pck.DAY_Period)THEN
          bhu_logs(29,'In HC_REQ_PCK CINFO ','clob29');
            PeriodWeight := 1;
          ELSE
          bhu_logs(30,'In HC_REQ_PCK CINFO ','clob30');
           PeriodWeight := 0.5;
          END IF;
         
            -- Is the day in the allowable period for the counter ...
          IF(CheckDatesInRange(TypeInfo.Use_Reported_Start_Date, TypeInfo.Use_Reported_End_Date, StartDate+i))THEN
          bhu_logs(31,'In HC_REQ_PCK CINFO ','clob31');
            IF(CheckCredit(CounterInfo.Available_Booking_Credit, PeriodWeight))THEN
            bhu_logs(32,'In HC_REQ_PCK CINFO ','clob32');
              theList(Nvl(theList.LAST,0)+1).EmployeeId := EmployeeId;
              theList(theList.LAST).theDay := StartDate+i;
              theList(theList.LAST).RequestType := TypeCode;
              theList(theList.LAST).PeriodCode := NewPeriodCode;
              theList(theList.LAST).AllowedPeriods:= BookablePeriodsList;
              theList(theList.LAST).NrHoursAM := 0;
              theList(theList.LAST).NrHoursPM := 0;
              IF(CounterInfo.Available_Booking_Credit IS NOT NULL)THEN
              bhu_logs(33,'In HC_REQ_PCK CINFO ','clob33');
                CounterInfo.Available_Booking_Credit := CounterInfo.Available_Booking_Credit-PeriodWeight;
              END IF;
            ELSE -- Add Message saying day we have reach limit of the credit
               
              AddMsg(theMsgs, StartDate+i , NewPeriodCode, 'Credit Limit has been reached on this counter.');
            END IF;
          ELSE -- Add Message saying day is out of the range you can book on the counter
            
            AddMsg(theMsgs, StartDate+i , NewPeriodCode, 'You can only requested days between '||To_Char(TypeInfo.Use_Reported_Start_Date,'dd-mm')
                                                          ||' AND '||To_Char(TypeInfo.Use_Reported_End_Date,'dd-mm')||' for this counter.');
          END IF;
        END IF;
      ELSE
        AddMsg(theMsgs, StartDate+i , NewPeriodCode, 'Some days cannot be booked, either they are already booked or they correspond to a week-end.');
      END IF;

    END LOOP;
    theDetails.theDayList := theList;
    theDetails.theMsgList := theMsgs;
    Return(theDetails);
  exception when others then
  bhu_logs(34,'In HC_REQ_PCK CINFO ','clob34');
    pcg.log('HC_REQUESTS_PCK.GenerateRequestDetails','2','2',
      'TypeCode='||TypeCode||
      ', PeriodCode='||PeriodCode||
      ', BookablePeriods_orig='||BookablePeriods_orig||
      ', Bookable Period Code calculated='||BookablePeriods||
      ', bookableSpecialCnt='||to_char(bookableSpecialCnt)||
      ', CompanyId='||to_char(CompanyId)||
      ', EmployeeId='||EmployeeId||
      ', StartDate='||to_char(StartDate,'YYYY-MM-DD HH24:MI:SS')||
      ', EndDate='||to_char(EndDate,'YYYY-MM-DD HH24:MI:SS')||
      ', requestedSPECday='||to_char(requestedSPECday,'YYYY-MM-DD HH24:MI:SS')||
      ', CounterInfo.Available_Booking_Credit='||to_char(CounterInfo.Available_Booking_Credit)||
      ', CounterInfo.HC_YEAR='||to_char(CounterInfo.HC_YEAR)||
      ', CounterInfo.CURRENT_CREDIT='||to_char(CounterInfo.CURRENT_CREDIT)||
      ', err='||sqlerrm
    , sqlcode);
    raise;
  END;
  ---------------------------------------------------------------------------------------------------------------------
    -- Set the requested period code (DAY, AM, PM) based on the Requested number of hours for AM and for PM
  FUNCTION SetPeriodFromHours(NrHoursAm  Hc_Request_Detail.Nr_Hours_AM%TYPE,
                              NrHoursPm  Hc_Request_Detail.Nr_Hours_PM%TYPE) RETURN Hc_Request_Detail.Pediod_Code%TYPE IS

    PeriodCode          Hc_Request_Detail.Pediod_Code%TYPE;

  BEGIN
    IF(Nvl(NrHoursAm, 0) > 0 AND Nvl(NrHoursPm, 0) > 0)THEN -- There are hours for both AM and PM
      PeriodCode := Hc_Holiday_Pck.DAY_Period;
    ELSIF(Nvl(NrHoursAm, 0) > 0)THEN
      PeriodCode := Hc_Holiday_Pck.AM_Period; -- AM only
    ELSIF(Nvl(NrHoursPm, 0) > 0)THEN
      PeriodCode := Hc_Holiday_Pck.PM_Period; -- PM only
    ELSE
      PeriodCode := NULL;
    END IF;
    Return(PeriodCode);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION CheckHours(RequestedHours NUMBER, AvailableHours NUMBER) RETURN NUMBER IS
    Result NUMBER := 0;
  BEGIN
    IF(RequestedHours<AvailableHours)THEN
      Result := RequestedHours;
    ELSE
      Result := AvailableHours;
    END IF;
    Return(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------
   -- Gererate Request Details for counters in Hours
  FUNCTION GenerateRequestDetailsHours(CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                       EmployeeId Hc_Request_Detail.User_Id%TYPE,
                                       StartDate  DATE,
                                       EndDate    DATE,
                                       TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                       NrHoursAm  Hc_Request_Detail.Nr_Hours_AM%TYPE,
                                       NrHoursPm  Hc_Request_Detail.Nr_Hours_PM%TYPE) RETURN RequestDetails IS

    theList             DayList;
    NonBookableDaysList Hc_Holiday_Pck.DayList;
    BookablePeriods     Hc_Request_Detail.Pediod_Code%TYPE;
    --theYear             VARCHAR2(10) := To_Char(Sysdate, 'YYYY'); -- bug HC14 -> Initialisation must be changed.
    theYear             VARCHAR2(10) := To_Char(Startdate, 'YYYY'); -- this doesn't work if booking from end 2011
    BookablePeriodsList VARCHAR2(250);                              -- some days for 2012
    NewPeriodCode       Hc_Request_Detail.Pediod_Code%TYPE;
    CounterInfo         Hc_Employee_Counters%ROWTYPE;
    TypeInfo            Hc_Company_Holiday_Types%ROWTYPE;
    --PeriodWeight        NUMBER:=1;
    theDetails          RequestDetails;
    theMsgs             MsgList;
    PeriodCode          Hc_Request_Detail.Pediod_Code%TYPE;
    NewHrsAM            NUMBER :=0;
    NewHrsPM            NUMBER :=0;
    AMBookableHrs       NUMBER;
    PMBookableHrs       NUMBER;
    --workingScheme       Hc_Holiday_Pck.WeekSchemeList;

  BEGIN
    CounterInfo := Hc_Holiday_Pck.GetEmployeeCounter(To_Char(StartDate, 'yyyy'),CompanyId, EmployeeId, TypeCode);
    TypeInfo := GetCompanyCounter(CompanyId, TypeCode);
    Hc_Holiday_Pck.GetPublicHolidays(NonBookableDaysList, theYear, CompanyId);
    Hc_Holiday_Pck.GetBookedDays(NonBookableDaysList, theYear, CompanyId, EmployeeId);
    --workingScheme := Hc_Holiday_Pck. GetWorkingScheme(theYear, CompanyId, EmployeeId);
    PeriodCode := SetPeriodFromHours(NrHoursAm, NrHoursPm);
    FOR i IN 0..(EndDate-StartDate) LOOP
        -- First Check if the day period is a week-end, is already booked
      BookablePeriods := Hc_Holiday_Pck.GetBookableDayPeriods(NonBookableDaysList,CompanyId, EmployeeId, StartDate+i, TypeCode, TypeInfo.Working_Day, AMBookableHrs, PMBookableHrs);
        -- we can book that day
      IF(BookablePeriods IS NOT NULL)THEN
          -- Set Bookable period variable (Used for LOV eventually)
        IF(BookablePeriods = Hc_Holiday_Pck.DAY_Period)THEN
          BookablePeriodsList:=Hc_Holiday_Pck.AM_Period||';'||Hc_Holiday_Pck.AM_Period||','||
                               Hc_Holiday_Pck.PM_Period||';'||Hc_Holiday_Pck.PM_Period||','||
                               'Day'||';'||Hc_Holiday_Pck.DAY_Period;
          NewPeriodCode := PeriodCode;
        ELSIF(BookablePeriods != Hc_Holiday_Pck.DAY_Period AND PeriodCode=Hc_Holiday_Pck.DAY_Period)THEN
          BookablePeriodsList := BookablePeriods||';'||BookablePeriods;
          NewPeriodCode := BookablePeriods;
        ELSIF(PeriodCode=BookablePeriods)THEN
          BookablePeriodsList := BookablePeriods||';'||BookablePeriods;
          NewPeriodCode := BookablePeriods;
        ELSE
          BookablePeriodsList := Null;
        END IF;
        IF(BookablePeriodsList IS NOT NULL)THEN
          IF(NewPeriodCode = Hc_Holiday_Pck.DAY_Period)THEN
            --NewHrsAM := NrHoursAm;
            --NewHrsPM := NrHoursPm;
            NewHrsAM := CheckHours(NrHoursAm, AMBookableHrs);
            NewHrsPM := CheckHours(NrHoursPm, PMBookableHrs);
          ELSIF(NewPeriodCode = Hc_Holiday_Pck.AM_Period)THEN
            --NewHrsAM := NrHoursAm;
            NewHrsAM := CheckHours(NrHoursAm, AMBookableHrs);
            NewHrsPM := 0;
          ELSIF(NewPeriodCode = Hc_Holiday_Pck.PM_Period)THEN
            NewHrsAM := 0;
            NewHrsPM := NrHoursPm;
          ELSE
            NewHrsAM := 0;
            --NewHrsPM := 0;
            NewHrsPM := CheckHours(NrHoursPm, PMBookableHrs);
          END IF;
            -- Is the day in the allowable period for the counter ...
          IF(CheckDatesInRange(TypeInfo.Use_Reported_Start_Date, TypeInfo.Use_Reported_End_Date, StartDate+i))THEN
            --
            IF(CheckCredit(CounterInfo.Available_Booking_Credit, NewHrsAM+NewHrsPM))THEN
              theList(Nvl(theList.LAST,0)+1).EmployeeId := EmployeeId;
              theList(theList.LAST).theDay := StartDate+i;
              theList(theList.LAST).RequestType := TypeCode;
              theList(theList.LAST).PeriodCode := NewPeriodCode;
              theList(theList.LAST).AllowedPeriods:= BookablePeriodsList;
              theList(theList.LAST).NrHoursAM := NewHrsAM;
              theList(theList.LAST).NrHoursPM := NewHrsPM;
              IF(CounterInfo.Available_Booking_Credit IS NOT NULL)THEN
                CounterInfo.Available_Booking_Credit := CounterInfo.Available_Booking_Credit-NewHrsAM-NewHrsPM;
              END IF;
            ELSE -- Add Message saying day we have reach limit of the credit
              AddMsg(theMsgs, StartDate+i , NewPeriodCode, 'Credit Limit has been reached on this counter.');
            END IF;
          ELSE -- Add Message saying day is out of the range you can book on the counter
            AddMsg(theMsgs, StartDate+i , NewPeriodCode, 'You can only requested days between '||To_Char(TypeInfo.Use_Reported_Start_Date,'dd-mm')
                                                          ||' AND '||To_Char(TypeInfo.Use_Reported_End_Date,'dd-mm')||' for this counter.');
          END IF;
        END IF;
      ELSE
        AddMsg(theMsgs, StartDate+i , NewPeriodCode, 'Some days cannot be booked, either they are already booked or they correspond to a week-end.');
      END IF;
    END LOOP;
    theDetails.theDayList := theList;
    theDetails.theMsgList := theMsgs;
    Return(theDetails);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION CreateRequest(theStartDate Hc_Requests.Start_Date%TYPE,
                         theEndDate   Hc_Requests.End_Date%TYPE,
                         ReqType      Hc_Requests.Req_Type%TYPE DEFAULT RequestType) RETURN Hc_Requests.Id%TYPE IS

    newId Hc_Requests.Id%TYPE;

  BEGIN
    INSERT
      INTO Hc_Requests(Id, Start_Date, End_Date, Date_Created, Req_Type)
      VALUES(Req_Seq.NEXTVAL, theStartDate, theEndDate, Sysdate, ReqType)
      RETURNING Id INTO newId;
    RETURN(newId);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateRequestDetail(ReqId       Hc_Request_Detail.Req_Id%TYPE,
                                CompanyId   Hc_Request_Detail.Company_Id%TYPE,
                                UserId      Hc_Request_Detail.User_Id%TYPE,
                                TypeCode    Hc_Request_Detail.Type_Code%TYPE,
                                DayReq      Hc_Request_Detail.Day_Req%TYPE,
                                PeriodCode  Hc_Request_Detail.Pediod_Code%TYPE,
                                NrHoursAM   Hc_Request_Detail.Nr_Hours_AM%TYPE,
                                NrHoursPM   Hc_Request_Detail.Nr_Hours_PM%TYPE,
                                ReplaceDay  Hc_Employee_Public_Hol_Recup.Closed_Day%TYPE DEFAULT NULL
                               ) IS

  BEGIN
    INSERT
      INTO Hc_Request_Detail(Id, Req_Id, Company_Id, User_Id,
                             Type_Code, Day_Req, Pediod_Code, Status_Code,
                             Nr_Hours_AM, Nr_Hours_PM)
      VALUES(Req_Detail_Seq.NEXTVAL, ReqId, CompanyId, UserId,
             TypeCode, DayReq, PeriodCode, NewRequest,
             NrHoursAM, NrHoursPM);
      IF(ReplaceDay IS NOT NULL)THEN
              -- Perform other Actions if needed (Recup Public Holiday Lux)
         Hc_Checks_Pck.setRecupDate(CompanyId,
                                    UserId,
                                    TypeCode,
                                    ReplaceDay,
                                    DayReq,
                                    PeriodCode);

      END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE CreateRequestDetail(ReqId      Hc_Request_Detail.Req_Id%TYPE,
                                CompanyId  Hc_Request_Detail.Company_Id%TYPE,
                                UserId     Hc_Request_Detail.User_Id%TYPE,
                                TypeCode   Hc_Request_Detail.Type_Code%TYPE,
                                DayReq     Hc_Request_Detail.Day_Req%TYPE,
                                PeriodCode Hc_Request_Detail.Pediod_Code%TYPE,
                                ReplaceDay Hc_Employee_Public_Hol_Recup.Closed_Day%TYPE DEFAULT NULL
                               ) IS
  BEGIN
    CreateRequestDetail(ReqId, CompanyId, UserId, TypeCode, DayReq, PeriodCode, HalfDayNrHours, HalfDayNrHours, ReplaceDay);
  END;
  ---------------------------------------------------------------------------------------------------------------------


  PROCEDURE AddBookedDays(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                          UserId     Hc_Booked_Days.User_Id%TYPE,
                          DayReq     Hc_Booked_Days.Day_Req%TYPE,
                          PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                          TypeCode   Hc_Booked_Days.type_Code%TYPE,
                          StatusCode Hc_Booked_Days.Status_Code%TYPE,
                          NrHours    Hc_Booked_Days.Nr_Hours%TYPE) IS

  BEGIN
    INSERT
      INTO Hc_Booked_Days (Company_Id, User_Id, Day_Req, Pediod_Code, type_Code, Status_Code, Nr_Hours)
      VALUES (CompanyId, UserId, DayReq, PeriodCode, TypeCode, StatusCode, NrHours);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE SetBookedDayStatus(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                               UserId     Hc_Booked_Days.User_Id%TYPE,
                               DayReq     Hc_Booked_Days.Day_Req%TYPE,
                               PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                               NewStatus  Hc_Booked_Days.Status_Code%TYPE) IS

  BEGIN
    UPDATE Hc_Booked_Days
      SET Status_Code = NewStatus
      WHERE Company_Id = CompanyId AND
            User_Id = UserId AND
            Day_Req = DayReq AND
            Pediod_Code = PeriodCode;

  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE RemoveBookedDay(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                            UserId     Hc_Booked_Days.User_Id%TYPE,
                            DayReq     Hc_Booked_Days.Day_Req%TYPE,
                            PeriodCode Hc_Booked_Days.Pediod_Code%TYPE) IS

  BEGIN
    DELETE Hc_Booked_Days
      WHERE Company_Id = CompanyId AND
            User_Id = UserId AND
            Day_Req = DayReq AND
            Pediod_Code = PeriodCode;
  END;

  ---------------------------------------------------------------------------------------------------------------------
  FUNCTION BookDayExists(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                         UserId     Hc_Booked_Days.User_Id%TYPE,
                         DayReq     Hc_Booked_Days.Day_Req%TYPE,
                         PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                         TypeCode   Hc_Booked_Days.Type_Code%TYPE)RETURN BOOLEAN IS

    CURSOR GetDay (CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                   UserId     Hc_Booked_Days.User_Id%TYPE,
                   DayReq     Hc_Booked_Days.Day_Req%TYPE,
                   PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                   TypeCode   Hc_Booked_Days.Type_Code%TYPE)IS
      SELECT *
        FROM Hc_Booked_Days
        WHERE Company_Id = CompanyId AND
              User_Id = UserId AND
              Day_Req = DayReq AND
              Pediod_Code = PeriodCode AND
              Type_Code = TypeCode;

    Result    GetDay%ROWTYPE;
    DayExists BOOLEAN;

  BEGIN
    OPEN GetDay (CompanyId, UserId, DayReq, PeriodCode, TypeCode);
    FETCH GetDay INTO Result;
    DayExists := GetDay%FOUND;
    CLOSE GetDay;
    Return(DayExists);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetRequestType(ReqId  Hc_Requests.Id%TYPE) RETURN Hc_Requests.Req_Type%TYPE IS

    CURSOR GetType(ReqId  Hc_Requests.Id%TYPE) IS
      SELECT Req_Type
        FROM Hc_Requests
        WHERE Id = ReqId;

    Result   GetType%ROWTYPE;

  BEGIN
    OPEN GetType(ReqId);
    FETCH GetType INTO Result;
    CLOSE GetType;
    RETURN(Result.Req_Type);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE SetRequestStatus(ReqId  Hc_Requests.Id%TYPE, NewStatus Hc_Request_Detail.Status_Code%TYPE)IS

  BEGIN
    UPDATE Hc_Request_Detail
      SET Status_Code = NewStatus
      WHERE Req_Id=ReqId;
    Commit;
  END;


  ---------------------------------------------------------------------------------------------------------------------

--  FUNCTION GetCounterToRe


  ---------------------------------------------------------------------------------------------------------------------

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ApplyClosedDays(theYear   NUMBER,
                            CompanyId Hc_Companies.Id%TYPE) IS

      -- Get All closed days for a company and a year
    CURSOR GetClosedDay(theYear NUMBER, CompanyId Hc_Companies.Id%TYPE) IS
      SELECT Closed_Day
        FROM Hc_Company_Closed_Days
        WHERE To_Char(Closed_Day, 'YYYY') = theYear AND
              Company_Id = CompanyId AND
              Type_Code = ClosedDay;

       -- Get all active employees of a company having a counter legal holidays for specified year
       -- so far legal holiday is hardcoded, must be entered through the interface, a column must be
       -- added in the table Hc_Company_Holiday_Type
       -- Also check that closed has not already been applied

    CURSOR GetActiveEmployees(theYear NUMBER, CompanyId Hc_Companies.Id%TYPE, theDay Hc_Booked_Days.Day_Req%TYPE) IS
      SELECT ce.Company_Id, ce.User_Id
        FROM Hc_Employees e, Hc_Company_Employees ce
        WHERE ce.User_Id = e.User_Id AND
              ce.Company_Id = CompanyId AND
              ce.In_Service = InService AND
              EXISTS(SELECT *
                       FROM Hc_Employee_Counters Ec
                       WHERE Ec.Hc_Year = theYear AND
                             Ec.Company_Id = ce.Company_Id AND
                             Ec.User_Id = ce.User_Id AND
                             Ec.Type_Code = LegalCounter) AND
              NOT EXISTS(SELECT *
                           FROM Hc_Booked_Days Bd
                           WHERE Bd.Company_Id = ce.Company_Id AND
                                 Bd.User_Id = ce.User_Id AND
                                 Bd.Day_Req = theDay);

  BEGIN
    IF(theYear IS NOT NULL AND CompanyId IS NOT NULL)THEN
      FOR i IN GetClosedDay(theYear, CompanyId)LOOP
        FOR j IN GetActiveEmployees(theYear, CompanyId, i.Closed_Day) LOOP
          AddBookedDays(j.Company_Id, J.User_Id, i.Closed_Day, Hc_Holiday_Pck.AM_Period, ClosedDayType, DayApprovedStatus, HalfDayNrHours);
          AddBookedDays(j.Company_Id, J.User_Id, i.Closed_Day, Hc_Holiday_Pck.PM_Period, ClosedDayType, DayApprovedStatus, HalfDayNrHours);
        END LOOP;
      END LOOP;
    END IF;
    commit;
  END;


  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE InsertBookedDay (CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                             UserId     Hc_Booked_Days.User_Id%TYPE,
                             DayReq     Hc_Booked_Days.Day_Req%TYPE,
                             PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                             TypeCode   Hc_Booked_Days.type_Code%TYPE,
                             StatusCode Hc_Booked_Days.Status_Code%TYPE,
                             NrHoursAM  Hc_Booked_Days.Nr_Hours%TYPE,
                             NrHoursPM  Hc_Booked_Days.Nr_Hours%TYPE
                             ) IS

     BookedHrs Hc_Booked_Days.Nr_Hours%TYPE;

  BEGIN
    IF(PeriodCode = Hc_Holiday_Pck.DAY_Period)THEN -- Transform DAY INTO AM+PM
      AddBookedDays(CompanyId,
                    UserId,
                    DayReq,
                    Hc_Holiday_Pck.AM_Period, --AM
                    TypeCode,
                    StatusCode,
                    NrHoursAM);
      AddBookedDays(CompanyId,
                    UserId,
                    DayReq,
                    Hc_Holiday_Pck.PM_Period, --PM
                    TypeCode,
                    StatusCode,
                    NrHoursPM);
    ELSE
      IF(PeriodCode = Hc_Holiday_Pck.AM_Period)THEN -- AM Only
        BookedHrs := NrHoursAM;
      ELSIF(PeriodCode = Hc_Holiday_Pck.PM_Period)THEN -- PM Only
        BookedHrs := NrHoursPM;
      END IF;
      AddBookedDays(CompanyId,
                    UserId,
                    DayReq,
                    PeriodCode,
                    TypeCode,
                    StatusCode,
                    BookedHrs);
    END IF;
  END;


  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ChangeBookedDayStatus(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                                  UserId     Hc_Booked_Days.User_Id%TYPE,
                                  DayReq     Hc_Booked_Days.Day_Req%TYPE,
                                  PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                                  NewStatus  Hc_Booked_Days.Status_Code%TYPE) IS

  BEGIN
    IF(PeriodCode = Hc_Holiday_Pck.DAY_Period)THEN -- Transform DAY INTO AM+PM
      SetBookedDayStatus(CompanyId,
                         UserId,
                         DayReq,
                         Hc_Holiday_Pck.AM_Period, --AM
                         NewStatus);
      SetBookedDayStatus(CompanyId,
                         UserId,
                         DayReq,
                         Hc_Holiday_Pck.PM_Period, --PM
                         NewStatus);
    ELSE
      SetBookedDayStatus(CompanyId,
                         UserId,
                         DayReq,
                         PeriodCode,
                         NewStatus);
    END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE DeleteBookedDay(CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                            UserId     Hc_Booked_Days.User_Id%TYPE,
                            DayReq     Hc_Booked_Days.Day_Req%TYPE,
                            PeriodCode Hc_Booked_Days.Pediod_Code%TYPE) IS

  BEGIN
    IF(PeriodCode = Hc_Holiday_Pck.DAY_Period)THEN -- Transform DAY INTO AM+PM
      RemoveBookedDay(CompanyId,
                      UserId,
                      DayReq,
                      Hc_Holiday_Pck.AM_Period); -- AM
      RemoveBookedDay(CompanyId,
                      UserId,
                      DayReq,
                      Hc_Holiday_Pck.PM_Period); -- PM

      Hc_Checks_Pck.ResetReplacementDays(CompanyId,UserId, DayReq, Hc_Holiday_Pck.AM_Period);
      Hc_Checks_Pck.ResetReplacementDays(CompanyId,UserId, DayReq, Hc_Holiday_Pck.PM_Period);
    ELSE
      RemoveBookedDay(CompanyId,
                      UserId,
                      DayReq,
                      PeriodCode);
      Hc_Checks_Pck.ResetReplacementDays(CompanyId,UserId, DayReq, PeriodCode);
     END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE SetRequestDates(ReqId  Hc_Requests.Id%TYPE) IS

    CURSOR GetDates(ReqId  Hc_Requests.Id%TYPE) IS
      SELECT Min(Day_Req) Start_Date, Max(Day_Req) End_Date
        FROM Hc_Request_Detail
        WHERE Req_Id = ReqId;

    Result   GetDates%ROWTYPE;

  BEGIN
    OPEN GetDates(ReqId);
    FETCH GetDates INTO Result;
    CLOSE GetDates;
    UPDATE Hc_Requests
      SET Start_Date = Result.Start_Date, End_Date = Result.End_Date
      WHERE Id=ReqId;

  END;
  ---------------------------------------------------------------------------------------------------------------------
  -- Calculate the value to adapt counter
  -- check if counter is evaluated in Days or Hours
  -- Check if a day or a half day is requested.
  FUNCTION DeltaCredit (CompanyId  Hc_Booked_Days.Company_Id%TYPE,
                        TypeCode   Hc_Booked_Days.type_Code%TYPE,
                        PeriodCode Hc_Booked_Days.Pediod_Code%TYPE,
                        BaseCredit NUMBER,
                        NrHoursAM  Hc_Booked_Days.Nr_Hours%TYPE,
                        NrHoursPM  Hc_Booked_Days.Nr_Hours%TYPE) RETURN NUMBER IS

    Delta         NUMBER;
    RequestUnit   Hc_Company_Holiday_Types.Unit_Code%TYPE;

    TypeInfo      Hc_Company_Holiday_Types%ROWTYPE;


  BEGIN
      -- Check Request unit (Days or Hours). Based on that calculate value
      -- to adapt counter
    RequestUnit := GetCompanyTypesUnit(CompanyId, TypeCode);
      -- Day Unit
    IF(RequestUnit = DayUnit)THEN
      IF(PeriodCode = Hc_Holiday_Pck.DAY_Period)THEN
        Delta := 2*BaseCredit;
      ELSE
        Delta := BaseCredit;
      END IF;
    ELSIF(RequestUnit = HourUnit)THEN
      -- Calculate Nr of hours ...
      IF(PeriodCode = Hc_Holiday_Pck.DAY_Period)THEN
        Delta := NrHoursAM + NrHoursPM;
      ELSIF(PeriodCode = Hc_Holiday_Pck.AM_Period)THEN
        Delta := NrHoursAM;
      ELSIF(PeriodCode = Hc_Holiday_Pck.PM_Period)THEN
        Delta := NrHoursPM;
      END IF;
    END IF;
    TypeInfo := Hc_Requests_Pck.GetCompanyCounter(CompanyId, TypeCode);
    IF(TypeInfo.Report_Counter_Type_Code IS NOT NULL AND TypeInfo.Working_Day=Hc_Holiday_Pck.WorkingDay)THEN
       -- Working Days are incrementing instead of decrementing
      Delta := -1*Delta;
    END IF;
    RETURN (Delta);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  --------------------------------------------------------------------------------------------------

  FUNCTION GetCompanyCounter(CompanyId Hc_Company_Holiday_Types.Company_Id%TYPE,
                             TypeCode  Hc_Company_Holiday_Types.Type_Code%TYPE
                              )RETURN Hc_Company_Holiday_Types%ROWTYPE IS

    CURSOR GetCounter(CompanyId Hc_Company_Holiday_Types.Company_Id%TYPE,
                      TypeCode  Hc_Company_Holiday_Types.Type_Code%TYPE) IS
      SELECT *
        FROM Hc_Company_Holiday_Types
        WHERE Company_Id = CompanyId AND
              Type_Code = TypeCode;

    Result Hc_Company_Holiday_Types%ROWTYPE;

  BEGIN
    OPEN GetCounter(CompanyId, TypeCode);
    FETCH GetCounter INTO Result;
    CLOSE GetCounter;
    Return(Result);
  EXCEPTION
    WHEN Others THEN
      IF(GetCounter%ISOPEN)THEN
        CLOSE GetCounter;
      END IF;
      RAISE;
  END;
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetRequestDetails(ReqId Hc_Request_Detail.Req_Id%TYPE) RETURN DaylistLookup IS

    CURSOR GetDetails(ReqId Hc_Request_Detail.Req_Id%TYPE)IS
      SELECT Rd.User_Id, Rd.Day_Req, Type_Code, Rd.Pediod_Code, P.Description Period_Description, Rd.Status_Code,
             T.Description Type_Description
        FROM Hc_Request_Detail Rd, Hc_Holiday_Types T, Hc_Day_Periods P
        WHERE Rd.Req_Id = ReqId AND
              T.Code = Rd.Type_Code AND
              Rd.Pediod_Code = P.Code;

    Result DaylistLookup;

  BEGIN
    FOR i IN GetDetails(ReqId)LOOP
      Result(Nvl(Result.LAST, 0)+1).EmployeeId := i.User_Id;
      Result(Result.LAST).TheDay := i.Day_Req;              -- add type desc and username
      Result(Result.LAST).RequestType := i.Type_Code;
      Result(Result.LAST).RequestTypeDesc := i.Type_Description;
      Result(Result.LAST).PeriodCode := i.Pediod_Code;
      Result(Result.LAST).PeriodDescription := i.Period_Description;
      Result(Result.LAST).StatusCode := i.Status_Code;
    END LOOP;
    Return(Result);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION ApplyClosedDayToUser(theYear   NUMBER,
                                CompanyId Hc_Companies.Id%TYPE,
                                UserId    Hc_Employees.User_Id%TYPE) RETURN NUMBER IS

      -- Get All closed days for a company and a year
    CURSOR GetClosedDay(theYear NUMBER, CompanyId Hc_Companies.Id%TYPE) IS
      SELECT Closed_Day
        FROM Hc_Company_Closed_Days
        WHERE To_Char(Closed_Day, 'YYYY') = theYear AND
              Company_Id = CompanyId AND
              Type_Code = ClosedDay;

       -- so far legal holiday is hardcoded, must be entered through the interface, a column must be
       -- added in the table Hc_Company_Holiday_Type
       -- Also check that closed has not already been applied

    CURSOR GetActiveEmployees(theYear   NUMBER,
                              CompanyId Hc_Companies.Id%TYPE,
                              UserId    Hc_Employees.User_Id%TYPE,
                              theDay Hc_Booked_Days.Day_Req%TYPE) IS
      SELECT ce.Company_Id, ce.User_Id
        FROM Hc_Employees e, Hc_Company_Employees ce
        WHERE ce.User_Id = e.User_Id AND
              ce.Company_Id = CompanyId AND
              ce.User_Id = UserId AND
              ce.In_Service = InService AND
              EXISTS(SELECT *
                       FROM Hc_Employee_Counters Ec
                       WHERE Ec.Hc_Year = theYear AND
                             Ec.Company_Id = ce.Company_Id AND
                             Ec.User_Id = ce.User_Id AND
                             Ec.Type_Code = LegalCounter) AND
              NOT EXISTS(SELECT *
                           FROM Hc_Booked_Days Bd
                           WHERE Bd.Company_Id = ce.Company_Id AND
                                 Bd.User_Id = ce.User_Id AND
                                 Bd.Day_Req = theDay);

     Total NUMBER := 0;

  BEGIN
    IF(theYear IS NOT NULL AND CompanyId IS NOT NULL)THEN
      FOR i IN GetClosedDay(theYear, CompanyId)LOOP
        FOR j IN GetActiveEmployees(theYear, CompanyId, UserId, i.Closed_Day) LOOP
          AddBookedDays(j.Company_Id, J.User_Id, i.Closed_Day, Hc_Holiday_Pck.AM_Period, ClosedDayType, DayApprovedStatus, HalfDayNrHours);
          AddBookedDays(j.Company_Id, J.User_Id, i.Closed_Day, Hc_Holiday_Pck.PM_Period, ClosedDayType, DayApprovedStatus, HalfDayNrHours);
          Total := Total +1;
        END LOOP;
      END LOOP;
    END IF;
    commit;
    Return(Total);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetCompanyTypesUnit(CompanyId    Hc_Company_Holiday_Types.Company_Id%TYPE,
                               CounterType  Hc_Company_Holiday_Types.Type_Code%TYPE) RETURN Hc_Company_Holiday_Types.Unit_Code%TYPE IS

    CURSOR GetUnit(CompanyId    Hc_Company_Holiday_Types.Company_Id%TYPE,
                   CounterType  Hc_Company_Holiday_Types.Type_Code%TYPE) IS
      SELECT Unit_Code
        FROM Hc_Company_Holiday_Types
        WHERE Company_Id = CompanyId AND
              Type_Code = CounterType;

    Result   GetUnit%ROWTYPE;

  BEGIN
    OPEN GetUnit(CompanyId, CounterType);
    FETCH GetUnit INTO Result;
    CLOSE GetUnit;
    RETURN(Result.Unit_Code);
  END;

  ---------------------------------------------------------------------------------------------------------------------
  FUNCTION GetWorkingSchemeDetails(WsId Hc_Employee_Working_Scheme.Id%TYPE)RETURN SchemeDetails IS

    CURSOR GetDetail(WsId  Hc_Employee_Working_Scheme.Id%TYPE) IS
      SELECT *
        FROM Hc_Emp_Working_Scheme_Detail
        WHERE Ws_Id = WsId;

    Result   SchemeDetails;

  BEGIN
    OPEN GetDetail(WsId);
    FETCH GetDetail BULK COLLECT INTO Result;
    CLOSE GetDetail;
    RETURN(Result);
  END;

  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION thereIsOverlap(OldStartDate DATE,
                          OldEndDate   DATE,
                           NewStartDate DATE,
                           NewEndDate   DATE ) RETURN BOOLEAN IS

    CURSOR CheckOverlap(OldStartDate DATE,
                        OldEndDate   DATE,
                        NewStartDate DATE,
                        NewEndDate   DATE ) IS
      SELECT *
        FROM Dual
        WHERE WM_Overlaps(Wm_Period(Trunc(OldStartDate), Trunc(OldEndDate)), Wm_Period(Trunc(NewStartDate), Trunc(NewEndDate)))=1;

    Result        CheckOverlap%ROWTYPE;
    isOverlaping  BOOLEAN;
  BEGIN
    OPEN CheckOverlap(OldStartDate, OldEndDate, NewStartDate, NewEndDate);
    FETCH CheckOverlap INTO Result;
    isOverlaping := CheckOverlap%FOUND;
    CLOSE CheckOverlap;
    RETURN(isOverlaping);
  END;


  ---------------------------------------------------------------------------------------------------------------------

  FUNCTION GetWorkingScheme(WsId Hc_Employee_Working_Scheme.Id%TYPE) RETURN Hc_Employee_Working_Scheme%ROWTYPE IS

    CURSOR GetScheme(WsId  Hc_Employee_Working_Scheme.Id%TYPE) IS
      SELECT *
        FROM Hc_Employee_Working_Scheme
        WHERE Id = WsId;

    Result   Hc_Employee_Working_Scheme%ROWTYPE;

  BEGIN
    OPEN GetScheme(WsId);
    FETCH GetScheme INTO Result;
    CLOSE GetScheme;
    RETURN(Result);
  END;
  ---------------------------------------------------------------------------------------------------------------------
  PROCEDURE ApproveRequest(theId Hc_Pending_Requests_Vw.Id%TYPE)IS

  BEGIN
    UPDATE Hc_Pending_Requests_Vw
      SET Status_Code = ReqApprovedStatus
      WHERE Id=theId;
  END;


  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE RemoveIntervalDays(WsId       Hc_Emp_Working_Scheme_Detail.Ws_Id%TYPE,
                               CompanyId    Hc_Employee_Working_Scheme.Company_Id%TYPE,
                               UserId       Hc_Employee_Working_Scheme.User_Id%TYPE,
                               StartDate  DATE,
                               EndDate    DATE,
                               DayCode    Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                               PeriodCode Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                               TypeCode   Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE)IS

    theId Hc_Pending_Requests_Vw.Id%TYPE;

  BEGIN
    theId := Hc_Requests_Pck.CreateRequest(StartDate, EndDate, CancelType);
    FOR i IN 0..(EndDate-StartDate) LOOP
       -- check Day
       -- Add Detail
      IF(Upper(Rtrim(To_Char(StartDate+i,'DAY', Hc_Holiday_Pck.NLSLanguage))) = Upper(DayCode))THEN
        Hc_Requests_Pck.CreateRequestDetail(theId, CompanyId, UserId, TypeCode, StartDate+i , PeriodCode);--, 4, 4); -- Change code : Use Parameters for hours
      END IF;
    END LOOP;
    --ApproveRequest(theId);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE RemoveIntervalDays(WsId       Hc_Emp_Working_Scheme_Detail.Ws_Id%TYPE,
                               DayCode    Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                               PeriodCode Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                               TypeCode   Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE)IS

    theScheme   Hc_Employee_Working_Scheme%ROWTYPE;

  BEGIN
    theScheme := GetWorkingScheme(WsId);
    RemoveIntervalDays(WsId, theScheme.Company_Id, theScheme.User_Id, theScheme.From_Date, theScheme.Until_Date,  DayCode, PeriodCode, TypeCode);
  END;

  ---------------------------------------------------------------------------------------------------------------------
 /* CheckDay IS

    NonBookableDaysList Hc_Holiday_Pck.DayList;
    BookablePeriods     Hc_Request_Detail.Pediod_Code%TYPE;
    theYear             VARCHAR2(10) := To_Char(Startdate, 'YYYY');
    TypeInfo            Hc_Company_Holiday_Types%ROWTYPE;

  BEGIN


  END;*/
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE AddIntervalDays(WsId       Hc_Emp_Working_Scheme_Detail.Ws_Id%TYPE,
                            CompanyId    Hc_Employee_Working_Scheme.Company_Id%TYPE,
                            UserId       Hc_Employee_Working_Scheme.User_Id%TYPE,
                            StartDate  DATE,
                            EndDate    DATE,
                            DayCode    Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                            PeriodCode Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                            TypeCode   Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE)IS

    theId          Hc_Pending_Requests_Vw.Id%TYPE;
    theDetails     Hc_Requests_Pck.RequestDetails;
    RequestDetails Hc_Requests_Pck.DaylistLookup;
    v_notification_email VARCHAR2(30000);

  BEGIN
    theId := Hc_Requests_Pck.CreateRequest(StartDate, EndDate, RequestType);
    FOR i IN 0..(EndDate-StartDate) LOOP
      IF(Upper(Rtrim(To_Char(StartDate+i,'DAY', Hc_Holiday_Pck.NLSLanguage))) = Upper(DayCode))THEN
           -- check Day
         theDetails := Hc_Requests_Pck.GenerateRequestDetails(CompanyId, UserId, StartDate+i, StartDate+i, TypeCode, PeriodCode); -- look periods of 1 day.
         IF(theDetails.theDayList.COUNT>0)THEN -- Day or part of day can be booked.
           -- Add Detail
           FOR j IN theDetails.theDayList.FIRST .. theDetails.theDayList.LAST LOOP
             Hc_Requests_Pck.CreateRequestDetail(theId, CompanyId, UserId, TypeCode, StartDate+i , theDetails.theDayList(j).PeriodCode);
           END LOOP;
         END IF;
      END IF;
    END LOOP;
    RequestDetails := Hc_Requests_Pck.GetRequestDetails(theId);
    if TypeCode = 'I' THEN
        Select listagg(EMAIL_ADDRESS, ', ') INTO v_notification_email from HC_ILLNESS_APPROVAL_HR where IS_active= 'Y';
        Hc_Mail_Pck.SendMail('ILL_SUBMITTED',theId,RequestDetails, Hc_Mail_Pck.UserMailAddress);
        Hc_Mail_Pck.SendMail('INFORM_HR',theId,RequestDetails, v_notification_email);
    ELSE
        Hc_Mail_Pck.SendMail(Hc_Mail_Pck.ConfirmSubmitTemplate,theId,RequestDetails, Hc_Mail_Pck.UserMailAddress);
        Hc_Mail_Pck.SendMail(Hc_Mail_Pck.InformManagerTemplate,theId,RequestDetails, Hc_Mail_Pck.MgrMailAddress);
    END IF;--ApproveRequest(theId);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE AddIntervalDays(WsId       Hc_Emp_Working_Scheme_Detail.Ws_Id%TYPE,
                            DayCode    Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                            PeriodCode Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                            TypeCode   Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE) IS
     theScheme   Hc_Employee_Working_Scheme%ROWTYPE;

  BEGIN
    theScheme := GetWorkingScheme(WsId);
    AddIntervalDays(WsId, theScheme.Company_Id, theScheme.User_Id,  theScheme.From_Date, theScheme.Until_Date, DayCode, PeriodCode, TypeCode);
  END;
  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ModifyInterval(WsId         Hc_Employee_Working_Scheme.Id%TYPE,
                           CompanyId    Hc_Employee_Working_Scheme.Company_Id%TYPE,
                           UserId       Hc_Employee_Working_Scheme.User_Id%TYPE,
                           OldStartDate DATE,
                           OldEndDate   DATE,
                            NewStartDate DATE,
                            NewEndDate   DATE,
                           DayCode      Hc_Emp_Working_Scheme_Detail.Day_Code%TYPE,
                           PeriodCode   Hc_Emp_Working_Scheme_Detail.Period_Code%TYPE,
                           TypeCode     Hc_Emp_Working_Scheme_Detail.Type_Code%TYPE) IS
  BEGIN
    IF(thereIsOverlap(OldStartDate, OldEndDate, NewStartDate, NewEndDate))THEN -- If there is an overlap
          -- Don't touch days in the overlap, only modify the days before and after overlap
        -- Check Start Date
      IF(Trunc(OldStartDate) > Trunc(NewStartDate))THEN
        -- Add Days
        AddIntervalDays(WsId, CompanyId, UserId, NewStartDate, OldStartDate, DayCode, PeriodCode, TypeCode);
      ELSIF (Trunc(OldStartDate) < Trunc(NewStartDate)) THEN
        -- Delete Days
        RemoveIntervalDays(WsId, CompanyId, UserId, OldStartDate, NewStartDate,  DayCode, PeriodCode, TypeCode);
      ELSE  -- equal, don't touch
         Null;
      END IF;
        -- Check Start Date
      IF(Trunc(OldEndDate) < Trunc(NewEndDate))THEN
        -- Add Days
        AddIntervalDays(WsId, CompanyId, UserId, OldEndDate, NewEndDate, DayCode, PeriodCode, TypeCode);
      ELSIF (Trunc(OldEndDate) > Trunc(NewEndDate)) THEN
        -- Delete Days
        RemoveIntervalDays(WsId, CompanyId, UserId, NewEndDate, OldEndDate, DayCode, PeriodCode, TypeCode);
      ELSE  -- equal, don't touch
         Null;
      END IF;
    ELSE -- No Overlap
          -- Delete old interval and create new interval
      RemoveIntervalDays(WsId, CompanyId, UserId, OldStartDate, OldEndDate,  DayCode, PeriodCode, TypeCode);
      AddIntervalDays(WsId, CompanyId, UserId, NewStartDate, NewEndDate, DayCode, PeriodCode, TypeCode);
    END IF;
  END;

  ---------------------------------------------------------------------------------------------------------------------

  PROCEDURE ModifyInterval(WsId         Hc_Employee_Working_Scheme.Id%TYPE,
                           CompanyId    Hc_Employee_Working_Scheme.Company_Id%TYPE,
                           UserId       Hc_Employee_Working_Scheme.User_Id%TYPE,
                           OldStartDate DATE,
                           OldEndDate   DATE,
                            NewStartDate DATE,
                            NewEndDate   DATE ) IS
    theDetails SchemeDetails;

  BEGIN
    IF(OldStartDate!=NewStartDate OR OldEndDate != NewEndDate)THEN -- If at least one of the date is different i.e. the interval is modified
      TheDetails := GetWorkingSchemeDetails(WsId);
      IF(TheDetails.COUNT>0)THEN -- If there are details to modify in the scheme.
        FOR i IN TheDetails.FIRST..TheDetails.LAST LOOP
          ModifyInterval(WsId, CompanyId, UserId, OldStartDate, OldEndDate, NewStartDate, NewEndDate, TheDetails(i).Day_Code, TheDetails(i).Period_Code, TheDetails(i).Type_Code);
        END LOOP;
      END IF;
    END IF;
  END;


  ---------------------------------------------------------------------------------------------------------------------

END;
/