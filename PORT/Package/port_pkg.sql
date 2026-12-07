create or replace PACKAGE "PORT_PKG" AS
c_Debug constant varchar2(50 char) := 'DEBUG';
c_Info constant varchar2(50 char) := 'INFO';
c_Warn constant varchar2(50 char) := 'WARN';
c_Error constant varchar2(50 char) := 'ERROR';
c_Fatal constant varchar2(50 char) := 'FATAL';

 procedure check_difference (
    p_port_id     number,
    p_entity_id   number,
    p_entity_name varchar2,
    p_field       varchar2,
    p_old_value   varchar2,
    p_new_value   varchar2
  );
  
  procedure log_difference (
	p_port_id     number,
    p_entity_id   number,
    p_entity_name varchar2,
    p_field       varchar2,
    p_old_value   varchar2,
    p_new_value   varchar2
  );
  
  procedure port_log_error (
		p_sender          in  varchar2,
		p_error_code      in  number,
		p_error_message   in  varchar2,
		p_level           in  varchar2 ,
		p_pkg_version     in  varchar2 ,
		p_proc_version    in  varchar2
	) ;

  procedure UPDATE_AGING;
  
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
      p_port_id in VARCHAR2 default null,
      p_action_id in VARCHAR2 default null,
      p_transaction_id in VARCHAR2 default null,
      p_button_text in VARCHAR2  
    );

    PROCEDURE VALIDATE_INCIDENTS (p_collection_name IN VARCHAR2);
    PROCEDURE VALIDATE_ACTIONS (p_collection_name IN VARCHAR2);
    PROCEDURE VALIDATE_TRANSACTIONS (p_collection_name IN VARCHAR2);
END PORT_PKG;
/