create or replace TRIGGER "PORT_ACTION_AUDIT" 
AFTER INSERT OR UPDATE ON PORT_ACTION for each row               
BEGIN
    PORT_PKG.check_difference(
      :new.port_id, :new.port_action_id, 'PORT_ACTION',
      'ACTION_CHANNEL', :OLD.ACTION_CHANNEL, :NEW.ACTION_CHANNEL );

    PORT_PKG.check_difference(
      :new.port_id, :new.port_action_id, 'PORT_ACTION',
      'ACTION_COMMENTS', :old.ACTION_COMMENTS, :new.ACTION_COMMENTS);

    PORT_PKG.check_difference(
      :new.port_id, :new.port_action_id, 'PORT_ACTION',
      'ACTION_DATE', to_char(:old.ACTION_DATE,'MM/DD/YYYY'), to_char(:new.ACTION_DATE, 'MM/DD/YYYY'));

    PORT_PKG.check_difference(
      :new.port_id, :new.port_action_id, 'PORT_ACTION',
      'ACTION_TYPE', :old.ACTION_TYPE, :new.ACTION_TYPE);
end;
/