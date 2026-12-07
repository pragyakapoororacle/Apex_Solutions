begin
  DBMS_SCHEDULER.CREATE_JOB (
    job_name   => 'PORT_UPDATE_AGING_JOB',
    job_type   => 'PLSQL_BLOCK',
    job_action => 'PORT_PKG.UPDATE_AGING',
    start_date => SYSTIMESTAMP,
    enabled    => FALSE,
    repeat_interval => 'FREQ=DAILY;BYHOUR=2;BYMINUTE=0;BYSECOND=0'
      );
END;