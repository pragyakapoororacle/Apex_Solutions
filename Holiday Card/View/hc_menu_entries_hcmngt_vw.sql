
  CREATE OR REPLACE FORCE EDITIONABLE VIEW "HC_MENU_ENTRIES_HCMNGT_VW" ("MENU_LINK", "USER_ID", "DISPLAY_ORDER") AS 
  SELECT '<A href="'||Decode(Link_Type, 'AP', 'javascript:loadFrame(''#FRAMENAME#'','''||Menu_Link ||''')', Menu_Link)||';">'||Display_Label||'</A>' Menu_Link, User_Id, Display_Order 
    FROM ( SELECT Me.Menu_Code, Me.Code, Me.Display_Label, Me.Link_Type, Me.Menu_Link, Me.Display_Order, Ma.Role_Code, Gr.User_Id 
             FROM Hc_Menu_Entries Me, HC_Menu_Access Ma, Hc_Granted_Roles Gr 
             WHERE Gr.Role_Code = Ma.Role_Code AND 
                   Me.Menu_Code = Ma.Menu_Code AND 
                   Me.Code = Ma.Menu_Entry_Code AND 
                   Me.Menu_Code = 'HC_MANAGEMENT' AND 
                   Me.Available = 'Y'
                    AND ( DISPLAY_LABEL != 'Pending Illness Requests' OR  EXISTS (
                        SELECT 1 FROM HC_ILLNESS_APPROVAL_HR Hr WHERE UPPER(TRIM(Hr.EMAIL_ADDRESS)) = UPPER(TRIM(Gr.User_Id)))    
                 ));