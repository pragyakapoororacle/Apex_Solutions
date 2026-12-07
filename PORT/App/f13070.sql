prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>13457932919518590877
,p_default_application_id=>13070
,p_default_id_offset=>12803149338116016072
,p_default_owner=>'PAYROLL_PRODUCTION'
);
end;
/
 
prompt APPLICATION 13070 - Payroll Overpayment Recovery Tool (PORT)
--
-- Application Export:
--   Application:     13070
--   Name:            Payroll Overpayment Recovery Tool (PORT)
--   Date and Time:   09:56 Monday December 7, 2026
--   Exported By:     PRAGYA.KAPOOR@ORACLE.COM
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     24
--       Items:                  104
--       Computations:             3
--       Validations:             15
--       Processes:               41
--       Regions:                 83
--       Buttons:                 42
--       Dynamic Actions:         28
--     Shared Components:
--       Logic:
--         Build Options:          3
--         Data Loads:             3
--       Navigation:
--         Lists:                  5
--         Breadcrumbs:            1
--           Entries:             12
--       Security:
--         Authentication:         3
--         Authorization:          4
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   5
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63102946836549
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'PAYROLL_PRODUCTION')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Payroll Overpayment Recovery Tool (PORT)')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'PORT')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'F08F1FE202E6386ED753A4198D9FAD6567075CBF91BB02BE02D60113543E24D5'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(15452981287507584660)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'Payroll Overpayment Recovery Tool (PORT)'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'PORT'
,p_created_on=>wwv_flow_imp.dz('20260831065140Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261207090026Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461284065635
,p_version_scn=>'51360317779799'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(15452397665634045656)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2469215554099805162
,p_nav_list_template_options=>'#DEFAULT#:js-defaultCollapsed:js-navCollapsed--hidden:t-TreeNav--styleA'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(15452398484601046451)
,p_nav_bar_list_template_id=>2849019392706229583
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452392501234045619)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20260831065140Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065140Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452392768882045623)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20260831065140Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452393092479045623)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452393280009045623)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452393630032045624)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452393919093045624)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452394214100045625)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452394481752045625)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452394740475045625)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452395114586045626)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452395434742045626)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'N')).to_clob
,p_version_scn=>'SH256:tNGqNT-VaoKqWOwKbAdEqb6C0QO-GMcYRZJLXjScHMo'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452395654378045627)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452396019919045627)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(15452396313385045628)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/activity_reports
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(15453104035068047218)
,p_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_version_scn=>'SH256:n9v9_LHR-bw15GLjspBv-Um-gdn0-xc5G698U26HwOs'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453105515399047220)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:10022::'
,p_list_item_icon=>'fa-exclamation'
,p_list_text_01=>'Report of errors logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453106987609047222)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Automations Log'
,p_static_id=>'automations-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10025:&APP_SESSION.::&DEBUG.:RR,10025::'
,p_list_item_icon=>'fa-gears'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from apex_appl_automations a, apex_automation_log l',
'where a.automation_id = l.automation_id',
'and l.application_id = :APP_ID'))
,p_list_text_01=>'Report of automation executions and messages logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453104446584047219)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:10020:&APP_SESSION.::&DEBUG.:10020::'
,p_list_item_icon=>'fa-area-chart'
,p_list_text_01=>'View application activity metrics'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453105949382047220)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Performance'
,p_static_id=>'page-performance'
,p_list_item_link_target=>'f?p=&APP_ID.:10023:&APP_SESSION.::&DEBUG.:10023::'
,p_list_item_icon=>'fa-file-chart'
,p_list_text_01=>'Report of activity and performance by application page'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453106491243047221)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Page Views'
,p_static_id=>'page-views'
,p_list_item_link_target=>'f?p=&APP_ID.:10024:&APP_SESSION.::&DEBUG.:RR,10024::'
,p_list_item_icon=>'fa-file-search'
,p_list_text_01=>'Report of each page view by user including date of access and elapsed time'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453104959084047219)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Top Users'
,p_static_id=>'top-users'
,p_list_item_link_target=>'f?p=&APP_ID.:10021:&APP_SESSION.::&DEBUG.:10021::'
,p_list_item_icon=>'fa-user-chart'
,p_list_text_01=>'Report of page views aggregated by user'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/home
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(13209706622937804349)
,p_name=>'Home'
,p_static_id=>'home'
,p_version_scn=>'SH256:g1mpCsZoPxNIVgdrW03FtqZqzFEXSDc3cZa_goRhzYE'
,p_created_on=>wwv_flow_imp.dz('20260928131628Z')
,p_updated_on=>wwv_flow_imp.dz('20261006133823Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13334725318386259247)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'All Incidents'
,p_static_id=>'all-incidents'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-credit-card'
,p_list_text_01=>'View all Incidents.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261006125357Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093252Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13328265192543672968)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-history'
,p_list_text_01=>'View Audit Logs.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261005170754Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093316Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(12864143848288520476)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Bulk Upload'
,p_static_id=>'bulk-upload'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-database-arrow-up'
,p_list_text_01=>'Upload multiple incidents, actions and transactions using Excel templates.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124142815Z')
,p_updated_on=>wwv_flow_imp.dz('20261124142815Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13209706757032804355)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Create New Incident'
,p_static_id=>'create-edit-incident'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-forms'
,p_list_text_01=>'Start a new overpayment case.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260928131628Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093228Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(12890660558662383147)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'My Work Queue'
,p_static_id=>'my-work-queue'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-cards'
,p_list_text_01=>'Prioritize assigned cases and follow up on overdue recovery actions.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_list_item_comment=>'Prioritize assigned cases and follow up on overdue recovery actions.'
,p_created_on=>wwv_flow_imp.dz('20261112093114Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093602Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13209707184956804360)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Open Incidents'
,p_static_id=>'open-incident'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-accordion'
,p_list_text_01=>'Find active cases and continue recovery.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260928131628Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093243Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(12892068016290869459)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Recovery Dashboard'
,p_static_id=>'recovery-dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-money-bag'
,p_list_text_01=>'Track recovery progress and outstanding balances.'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_list_item_comment=>'Track recovery progress and outstanding balances.'
,p_created_on=>wwv_flow_imp.dz('20261112093357Z')
,p_updated_on=>wwv_flow_imp.dz('20261113095136Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(15452398484601046451)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453100257164047205)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453100890963047207)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(15453100257164047205)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453101338277047208)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(15453100257164047205)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(15452397665634045656)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:qLv6eNix-q49xUFPwsEfpA_Q2fOARnODoJWzWRrHq9I'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20261006121128Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453102019355047209)
,p_list_item_display_sequence=>10000
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(15819772801874846428)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260928165556Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13334833794621534349)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'All Incidents'
,p_static_id=>'all-incidents'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-credit-card'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'8'
,p_created_on=>wwv_flow_imp.dz('20261006121128Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093722Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13227935105922458257)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-history'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'6'
,p_created_on=>wwv_flow_imp.dz('20260929091347Z')
,p_updated_on=>wwv_flow_imp.dz('20261112093652Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(12864115917496408828)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Bulk Upload'
,p_static_id=>'bulk-upload'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-database-arrow-up'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'13'
,p_created_on=>wwv_flow_imp.dz('20261124140939Z')
,p_updated_on=>wwv_flow_imp.dz('20261124142654Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15452409371240046595)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-home'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20261006120030Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(12822532356365777767)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'My Work Queue'
,p_static_id=>'my-work-queue'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-cards'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'9'
,p_created_on=>wwv_flow_imp.dz('20261106125700Z')
,p_updated_on=>wwv_flow_imp.dz('20261112101519Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453058070531662005)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Create New Incident'
,p_static_id=>'open-incidents'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20260831070604Z')
,p_updated_on=>wwv_flow_imp.dz('20261006120019Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(13209699938449775376)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Open Incidents'
,p_static_id=>'open-incidents-2'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-accordion'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'5'
,p_created_on=>wwv_flow_imp.dz('20260928131138Z')
,p_updated_on=>wwv_flow_imp.dz('20261006120040Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(12887953498749722169)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Recovery Dashboard'
,p_static_id=>'recovery-dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-money-bag'
,p_security_scheme=>wwv_flow_imp.id(15819771877941839648)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'7'
,p_created_on=>wwv_flow_imp.dz('20261112062244Z')
,p_updated_on=>wwv_flow_imp.dz('20261112102257Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/user_interface
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(15453103215878047216)
,p_name=>'User Interface'
,p_static_id=>'user-interface'
,p_required_patch=>wwv_flow_imp.id(15452401771762046516)
,p_version_scn=>'SH256:TEHQI3W-evOu5t7srXTUWfuXODpW2jafK7fobqw9eKU'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(15453103735276047218)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Theme Style Selection'
,p_static_id=>'theme-style-selection'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-paint-brush'
,p_list_text_01=>'Set the default application look and feel'
,p_required_patch=>wwv_flow_imp.id(15452401771762046516)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/port_action_template_xlsx
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '504B03041400060008000000210034F4B78A850100008A050000130008025B436F6E74656E745F54797065735D2E786D6C20A2040228A0000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(2) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(3) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(4) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(5) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(6) := '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000C454DB4AC430107D17FC87925769B3FA2022DBF5C10B08DE40FD80B1996EC3';
wwv_flow_imp.g_varchar2_table(7) := 'A649C88CBAFBF74EB32A22EBAAB8E04B439399734E2633677C34EF5DF184896CF0B5DAAD46AA40DF0463FDB456F77767E5812A88C11B70C163AD1648EA68B2BD35BE5B44A442B23DD5AA638E875A53D3610F5485885E4EDA907A60F94D531DA199C114F5';
wwv_flow_imp.g_varchar2_table(8) := 'DE68B4AF9BE0193D973C60A8C9F8045B78745C9CCE657BA924A123551C2F0307AE5A418CCE36C0A2543F79F389A57C65A82433C7506723ED880CA557320C275F13BCE65D4B69923558DC40E22BE845869E3BFD1CD2EC218459B51E6485CAD0B6B641139A';
wwv_flow_imp.g_varchar2_table(9) := 'C75E2A50514C08863A44EE5D95D7AA07EBDF74AFE1CFC1A4F3B2BB6121C3FD32F02F75ECFD930E96BE439DBF7F2F4586F9E6E2C40B87B4E9E7CFA0DF317790D0DC729209DDB8808FD8EB7448FF5E228301067D010FE8CE7D1B7E508D9ECAE500548D0322';
wwv_flow_imp.g_varchar2_table(10) := '2BB39067D50D18EFC3BAAAE985F1268548E21D097F5FF7377318B2CB284098D8E2CF18C577FEFCD038389B41B3825B67279DBC000000FFFF0300504B030414000600080000002100311D89CD22010000DE0200000B0008025F72656C732F2E72656C7320';
wwv_flow_imp.g_varchar2_table(11) := 'A2040228A00002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(12) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(13) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(14) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(15) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(16) := '00000000000000000000000000000000000000AC92D14A03311045DF05FF21E4BD3BDB5544A4DBBE88505010A91F304D66B7A149262451DBBF37AD165DA845D0C764EEDC9CB993C96CE3AC78A5980CFB568EAB5A0AF28AB5F17D2B9F1777A36B295246AF';
wwv_flow_imp.g_varchar2_table(17) := 'D1B2A7566E29C9D9F4FC6CF2441673694A2B1392282E3EB5729573B801486A450E53C5817CA9741C1DE6728C3D04546BEC099ABABE82F8DD434E079E62AE5B19E7FA428AC5369497FFE20D8E326ACC088A238D422C64319B328B5860EC29B752B37A2CD7';
wwv_flow_imp.g_varchar2_table(18) := '69AFA80AB584E340CD0F40CEA8C889BB5C2976C05D67D46ECCA686BA194E0ACA624AA608F6095A5C921D923C1C70EF77B5B9EFF814D1F8F7117D60DDB27A71E4F3912D7C821F145FF96C2CBC715C2F99D7A7582EFF93853699BC267D7A6118C2810806BF';
wwv_flow_imp.g_varchar2_table(19) := '72FA0E0000FFFF0300504B0304140006000800000021007B06E6C6DC030000C20900000F000000786C2F776F726B626F6F6B2E786D6CAC566B6FA33814FDBED2FE07C477171B4C1EA874C4535B6D3B136532EDAC54A972C1695001B3C634A9AAF9EF7B4D';
wwv_flow_imp.g_varchar2_table(20) := '9E6D56A36C67A3C48EEDCBF1B9BEE75E73FE695595C633976D216ADF2467D834789D89BCA81F7DF3DB2C4523D36815AB73568A9AFBE60B6FCD4F17BFFF76BE14F2E94188270300EAD637174A359E65B5D98257AC3D130DAF61652E64C5140CE5A3D53692';
wwv_flow_imp.g_varchar2_table(21) := 'B3BC5D70AEAAD2B2311E58152B6A738DE0C95330C47C5E643C165957F15AAD41242F9902FAEDA268DA2D5A959D025731F9D43528135503100F4559A8971ED434AACCBB7CAC85640F25B8BD22AEB192F01DC08F6068ECED4EB074B455556452B462AECE00';
wwv_flow_imp.g_varchar2_table(22) := 'DA5A933EF29F608B903747B03A3E83D390A825F973A163B86325071F6435D8610DF66004FF321A0169F55AF1E0F03E88E6EEB8D9E6C5F9BC28F9CD5ABA066B9ACFACD2912A4DA364AD4AF242F1DC378730144BFE6642764DD81525AC3A9838C4B42E7672';
wwv_flow_imp.g_varchar2_table(23) := '9E4823E773D6956A0642DEC2FBA68D6D07636D09C2084AC565CD148F44AD40871BBF7E55733D76B410A07063CAFFEE0AC921B1405FE02BB42CF3D8433B616A6174B2F4CDC8BBFBD682FB7713C91E5F98F1276B849077B158D6A58044BB3B50283B4E87FF';
wwv_flow_imp.g_varchar2_table(24) := 'A0519669C72DF07CCD6EFDFFFD290049E96D753851D280FF97F115C4E22B7B86C840FCF34DE25EC2D113E7BECEA447EE5F5D671090C01E22D7494244C3718246143B28A2896D47A398C461F4039C91032F13AC538B4DD035B46F5288F0D1D2355B6D5708';
wwv_flow_imp.g_varchar2_table(25) := 'F6BA22DFD378C59B0FD2FDBB66BBF6433BACCBDB4DC197ED5E1E7A68AC6E8B3A174BDF44448BFAE5ED70D92FDE16B95A8093636A83C97AEE0F5E3C2E8031212E4849D710CDCC375F134CE3281D2628742946D48D5214B8031B45C92009224AD2381AF78C';
wwv_flow_imp.g_varchar2_table(26) := 'AC034A7D21056A7D6FD4BDF8275FA63323C874353466BC6AA03072A8DFBAE4F6476E1AD2D33BCACBBC57FDE1B357E06DA70BE8CE1C4ADCCEDCEE15B0DD3363650699A2BB1E774CB03DD6167CA5AE5AD5F720D2027C231407433CA608278E8BE8686C4370';
wwv_flow_imp.g_varchar2_table(27) := '1DF08DC676E20E9338095D1D5C7D8B78FF472DED73C5DB5E4F9AE5824935932C7B824B6DCAE7216B418DBDFF16F03D241BBAA3103B4091A62445948C310AC301456E9C3AEE90C451E2A67BB2DAFDF9072BD9C8EA9FE64C7590E53AC1FBB1A7DB7433BB9B';
wwv_flow_imp.g_varchar2_table(28) := '9CAF2736417E93B8DE34D6E7BE79FA67865FC1FB929F689CDE9C68187DBE9E5D9F687B95CCEE6FD3538D83EB300E4EB70FA6D3E0AF59F27DBB85F5AF07FA3EE031A163EC2401729C88223A4C876894621739744823978609C1C37DC0CB65F6FCB178DBD4';
wwv_flow_imp.g_varchar2_table(29) := 'DA2A323A7CD9D854321D7F0DEE6DDEC48C96ABCD125C3D7DEAF54AD5F4FBFCDAA15DFC030000FFFF0300504B0304140006000800000021004AA9A661FA000000470300001A000801786C2F5F72656C732F776F726B626F6F6B2E786D6C2E72656C7320A2';
wwv_flow_imp.g_varchar2_table(30) := '040128A0000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(31) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(32) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000BC92CD6AC4300C84EF85BE83D1BD7192FE50CA3A7B2985BDB6DB0730B112874D6C63A93F79FB';
wwv_flow_imp.g_varchar2_table(33) := '9A94EE36B0A497D0A32434F331CC66FB39F4E21D2375DE2928B21C04BADA9BCEB50A5EF74F57F72088B533BAF70E158C48B0AD2E2F36CFD86B4E4F64BB4022A938526099C38394545B1C34653EA04B97C6C741731A632B83AE0FBA4559E6F99D8CBF35A0';
wwv_flow_imp.g_varchar2_table(34) := '9A698A9D511077E61AC47E0CC9F96F6DDF345D8D8FBE7E1BD0F1190BC9890B93A08E2DB28269FC5E16590205799EA15C93E1C3C70359443E711C5724A74BB90453FC33CC6232B76BC290D511CD0BC7543E3AA5335B2F2573B32A0C8F7DEAFAB12B34CD3F';
wwv_flow_imp.g_varchar2_table(35) := 'F67256FFEA0B0000FFFF0300504B03041400060008000000210059F7B9BDAE040000460B000018000000786C2F776F726B7368656574732F7368656574312E786D6CB4566D6FDB3610FE3E60FF81D38A75FB20EBDD923CC7855ED160ED5A6459F76540C1';
wwv_flow_imp.g_varchar2_table(36) := '48B445841235928A630CFDEF3B4AB163D75DD7165DE0E8853C3EC7E7F8DC9D96CFEE5B86EE88909477178633B30D44BA8AD7B4DB5C18BF5F97666420A9705763C63B7261EC88349EADBEFD66B9E5E25636842804089DBC301AA5FA8565C9AA212D9633DE';
wwv_flow_imp.g_varchar2_table(37) := '930E66D65CB458C1ABD858B21704D7E3A29659AE6DCFAD16D3CE981016E25330F87A4D2B92F36A6849A72610411856B07FD9D05EEED1DAEA53E05A2C6E87DEAC78DB03C40D6554ED465003B5D5E272D371816F18F0BE777C5CA17B013F17FEBDBD9B71FC';
wwv_flow_imp.g_varchar2_table(38) := 'CC534B2BC1255FAB19205BD39ECFE9C7566CE1EA8074CEFF93601CDF12E48EEA037C8472BF6C4B4E70C0721FC1BC2F049B1FC074B8C462A0F585F1B79FA67111E58599BBA167FA9E9F9A891DE766E895415AE64156A6C13B63B5AC299CB0668504595F18';
wwv_flow_imp.g_varchar2_table(39) := '89B3281CC35A2D47FDBCA1642B8F9E91C237BF11462A45C08763202DCF1BCE6FB5E1250CD9802847038D882B45EF4846180360602AFF9A7CB8DA8175F070FCBCF7568E827E2D504DD678602AE3EC0F5AAB06BC46333FF01C3730F673577CFB9CD04DA360';
wwv_flow_imp.g_varchar2_table(40) := 'D29FC1F8A89645BDCB89AC40BEB0AD9917689F1567E000AEA8A59087B0A516DF8FF7ED04EE426A4671E47B21C0548354BCDDBB7D583FAD84D97125DC1F567AEE2CB6E77A57E7CBACC9EF4838C70AAF96826F11081122287BACD3DA59FCEBBE61C3DA36D1';
wwv_flow_imp.g_varchar2_table(41) := 'C6E312202421CE772BD75D5A7710BDEAC1243D37B14F2DB2730BE7D422FF809B530BD0C7FB1BF10E161630DB9FE744B506C26F30A370D7C503557CD0471268ED9D4C21B5EBA104302A153868F8F6B2EB07F59248893730AEBDC260210417C783BD80AA02';
wwv_flow_imp.g_varchar2_table(42) := '80932E916AC8A83B909FC6436B981E076BC1FB9A6FBBD94187A9BB481DDB8F82707E9438B11D9665EEE4E63C73E7A69F67B199B85E6866499AA55EE827691EEBC4D1257760D8595DFE9A5F5E15D9F58FC6D317900A432F9F7EF72479E22EE0E2F8C64F4B';
wwv_flow_imp.g_varchar2_table(43) := 'EB60BAB44E29FFEF21A81ADC75847D2C0AB9BBC8CFA36097763A9F679919657661FAF32035232F8BCC30C8E2B08CBCDC0BF2FF8E42AAA3903E093F2F089831BE4D19EE6E0FA7FE7952283A45C4B11220EA6486CA410D8220FD221186A78E2B343A23F5A3';
wwv_flow_imp.g_varchar2_table(44) := '2A3277919DC7C30DDCD4898AC084D2699B7E5A46661C26A199273058802462D77FA74BC47B9AFE4A5C70B743B8AEA94E21CC10EDA6863F16D91B3EA823B28F4C0A176AF999BECB795E968EEF9850AEE0644B907692B98159E4B6E3D8791194F3F0434CA6';
wwv_flow_imp.g_varchar2_table(45) := 'ECDC369C1103C16787C08A4359DAC0C70644FB1A84F62559FB7854AF5F5D5DA3CB1C0133B46D68D5A01D1FD01677408E6BF2084F1D851FA570E22E92738A896DC773DBCBCD28F5A1F725516AA669189831B40DDF8FD320CADC13F14295FC488EBE97B4D0';
wwv_flow_imp.g_varchar2_table(46) := '417AA8482FB1D850A8678CACC70E131A484C4DC89EC1B3E2BDEE3BBA8FDC70057D64FFD6C0C71981C0414F32802C87E04D2F209E69AE1C07574B5ED7CF47E3D50FB8ED7F7E315E8DA4575C1AE3B3638FB75FECF10F65BC5BD31A1A1E058998E895C01523';
wwv_flow_imp.g_varchar2_table(47) := 'E88A4825A8EED8E8CFA2ED19DF1190FFAB8EED268CEFDFDEC3F2FCEDD27AF4A75D3FEC6272FD60F3B0E26B6F6474BD676D9D06C13A7C01AFFE010000FFFF0300504B030414000600080000002100B000E81B7F0300007B0B000018000000786C2F776F72';
wwv_flow_imp.g_varchar2_table(48) := '6B7368656574732F7368656574322E786D6C9C565DAFE236107DAFD4FF10F99D240E104844585D60D1EE43A5AAED6E9F7D1303D64DE2AC6D3EAE56FDEF1DDB40C887DA7025200E393967663C9E99C5A74B913B272A24E36582B0EB23879629CF58B94FD0';
wwv_flow_imp.g_varchar2_table(49) := 'B7BFB6A33972A4226546725ED204BD53893E2D7FFD6571E6E24D1E28550E3094324107A5AAD8F3647AA005912EAF68094F765C1444C1ADD87BB2129464E6A522F702DF0FBD82B0125986580CE1E0BB1D4BE986A7C78296CA92089A1305F6CB03ABE48DAD';
wwv_flow_imp.g_varchar2_table(50) := '4887D01544BC1DAB51CA8B0A285E59CED4BB21454E91C65FF72517E43507BF2F784252E722E013C0777C9331FF77940A960A2EF94EB9C0EC599BBBEE475EE491F4CED4F57F100D9E78829E98DEC09A2AF89849787AE70A6AB2F107C9C23B990E97888F2C';
wwv_flow_imp.g_varchar2_table(51) := '4BD0CF603A5B85A11F8D36C1763B9ABCCC36A3681BCE47D370325EAD237FFD793DFF072D1719831DD65E3982EE12F482E3159E206FB93009F49DD1B37C583B3A1F5F397FD30FBE828E0F1492E634D599E110B89CE89AE6798256187C933F0CAB5E03A577';
wwv_flow_imp.g_varchar2_table(52) := 'E77C5CDFF8B726877F174E4677E498AB3FF8F90B65FB8382033371A7E09B4E8E387BDF5099425682B83B9E6ADE94E74002BF4EC1F4F182AC2217733DB34C1D1214446EE487017048F5AEF36C829CF428152FFEB6007CA5B10460B82180EB9500CFDD208C';
wwv_flow_imp.g_varchar2_table(53) := 'A6633C9803F6C21A118EE7A076E599BBB3209C362DD181B11E98F06C8822CB85E0670732155C9115D1E71EC73A9C09025E6BB90D9781F4070622A2295E3487790F222661BB4E4B7FE19DB4E815B1EA22823BC2034BEEE668131ECCF96F5D6B2FFCDE75C3';
wwv_flow_imp.g_varchar2_table(54) := '966E1711D4A63584C1EBE1C21A0C7BFE203C6B097711B886348461EB860B6B705378DE12EE2270D41F6A9DAB8343ADC14DE1694BB88BC0F56E343C0E9F11D6E0A6309EB4947B2075541ACAB3679435B8A95C07D2E4FDAA8B08707FAC75F31D1C6B0D6EB9';
wwv_flow_imp.g_varchar2_table(55) := '3C6EB96C21A634351C8C9ED1D1E0964E7D2AAD8716D2D5C1305E0C77C8A05B4A75A0ACD215D323D5AA50FF538A6CA5793C9AED74C116D2A3F454F131CDA7E554A7ECD9FAD323F554B9C13DD5A47DFCAE981EA9A70A0C74E64E52B48BEA15F32065DBAEED';
wwv_flow_imp.g_varchar2_table(56) := '2B920BF5A7228ADA76BF0A627D4ECC6C195F72917D74A2997982A5870C7A57A027025059F33263662AB02380513243C0CD84E5A2227BFA1B117B564A27A73BD3D2C11C61BBBEEFC25AF14A37FA1914B057AEA063DFEE0E30E452E86F30042067C7B9BADD';
wwv_flow_imp.g_varchar2_table(57) := '688DFBD8BCFC170000FFFF0300504B030414000600080000002100F660B441B80700001122000013000000786C2F7468656D652F7468656D65312E786D6CEC5ACD8F1BB715BF07C8FF40CC5DD6CCE87B6139D0A737F6EE7AE1955DE4484994865ECE7040';
wwv_flow_imp.g_varchar2_table(58) := '52BB2B14010AE7D44B810269D14B81DE7A288A06688006B9E48F3160234DFF883C72469AE18A8ABDFE409262772F33D4EF3DFEE6BDC7C7378F73F793AB98A10B2224E549D70BEEF81E22C98CCF69B2EC7A4F26E34ADB4352E1648E194F48D75B13E97D72';
wwv_flow_imp.g_varchar2_table(59) := 'EFE38FEEE20315919820904FE401EE7A9152E941B52A67308CE51D9E92047E5B70116305B762599D0B7C097A63560D7DBF598D314D3C94E018D43E5A2CE88CA08956E9DDDB281F31B84D94D4033326CEB46A624918ECFC3CD008B9960326D005665D0FE6';
wwv_flow_imp.g_varchar2_table(60) := '99F3CB09B9521E62582AF8A1EBF9E6CFABDEBB5BC507B910537B644B7263F397CBE502F3F3D0CC2996D3EDA4FE286CD783AD7E03606A17376AEBFFAD3E03C0B3193C69C6A5AC336834FD7698634BA0ECD2A1BBD30A6A36BEA4BFB6C339E834FB61DDD26F';
wwv_flow_imp.g_varchar2_table(61) := '4099FEFAEE338E3BA361C3C21B50866FECE07B7ED8EFD42CBC0165F8E60EBE3EEAB5C2918537A088D1E47C17DD6CB5DBCD1CBD852C383B74C23BCDA6DF1AE6F00205D1B08D2E3DC582276A5FACC5F8191763006820C38A2648AD53B2C03388E25EAAB844';
wwv_flow_imp.g_varchar2_table(62) := '432A5386D71E4A71C2250CFB611040E8D5FD70FB6F2C8E0F082E496B5EC044EE0C693E48CE044D55D77B005ABD12E4E537DFBC78FEF58BE7FF79F1C5172F9EFF0B1DD165A4325596DC214E9665B91FFEFEC7FFFDF577E8BFFFFEDB0F5FFEC98D9765FCAB';
wwv_flow_imp.g_varchar2_table(63) := '7FFEFED5B7DFFD947A586A85295EFEF9AB575F7FF5F22F7FF8FE1F5F3AB4F7049E96E1131A13894EC8257ACC637840630A9B3F998A9B494C224C2D091C816E87EA918A2CE0C91A3317AE4F6C133E1590655CC0FBAB6716D7B348AC1475CCFC308A2DE031';
wwv_flow_imp.g_varchar2_table(64) := 'E7ACCF85D3000FF55C250B4F56C9D23DB95895718F31BE70CD3DC089E5E0D12A85F44A5D2A0711B1689E329C28BC24095148FFC6CF09713CDD67945A763DA633C1255F28F419457D4C9D2699D0A9154885D0218DC12F6B174170B5659BE3A7A8CF99EBA9';
wwv_flow_imp.g_varchar2_table(65) := '87E4C246C2B2C0CC417E429865C6FB78A570EC5239C1312B1BFC08ABC845F26C2D6665DC482AF0F492308E467322A54BE69180E72D39FD2186C4E674FB315BC73652287AEED27984392F2387FC7C10E1387572A64954C67E2ACF2144313AE5CA053FE6F6';
wwv_flow_imp.g_varchar2_table(66) := '0AD1F7E0079CEC75F7534A2C77BF3E113C810457A6540488FE65251CBEBC4FB8BD1ED76C81892BCBF4446C65D79EA0CEE8E8AF9656681F11C2F0259E13829E7CEA60D0E7A965F382F48308B2CA217105D6036CC7AABE4F88843249D735BB29F2884A2B64';
wwv_flow_imp.g_varchar2_table(67) := 'CFC892EFE173BCBE9678D63889B1D8A7F904BC6E85EE54C062745078C466E765E00985F20FE2C5699447127494827BB44FEB6984ADBD4BDF4B77BCAE85E5BF375963B02E9FDD745D820CB9B10C24F637B6CD04336B8222602698A22357BA0511CBFD8588';
wwv_flow_imp.g_varchar2_table(68) := 'DE578DD8CA29B7B0176DE106288CAC7A27A6C9EB8A9F132C04BFFC796A9F0F56F5B815BF4BBDB32FAF1C5EAB72F6E17E85B5CD10AF925302DBC96EE2BA2D6D6E4B1BEFFFBEB4D9B7966F0B9ADB82E6B6A071BD827D9082A6A861A0BC295A3DA6F113EFED';
wwv_flow_imp.g_varchar2_table(69) := 'FB2C2863676ACDC89134AD1F09AF35F3310C9A9E94694C6EFB80690497FA7960020BB714D8C820C1D56FA88ACE229C427F28305DCCA5CC552F254AB984B6911936FD54724DB7693EADE2633ECFDA9DA6BFE46726945815E37E031A4FD938B4AA54866EB6';
wwv_flow_imp.g_varchar2_table(70) := 'F241CD6F43DDB05D9A56EB868096BD0989D26436899A83446B33F81A12BA73F67E58741C2CDA5AFDC6553BA6006A5BAFC07B3782B7F5AED7A8678CA0230735FA5CFB2973F5C6BBDA39EFD5D3FB8CC9CA1100ADC55D4F7734D7BD8FA79F2E0BB537F0B445';
wwv_flow_imp.g_varchar2_table(71) := 'C238250B2B9B84F19529F064046FC3797496FBEE3F157037F575A770A9454F9B62B31A0A1AADF687F0B54E22D772034BCA998225E812D678088BCE43339C76BD05F48DE1324E2178A47EF7C26C09872F3325B215FF36A92515520DB18C328B9BAC93F927';
wwv_flow_imp.g_varchar2_table(72) := 'A68A08C468DCF5F4F36FC38125268964E43AB0747FA9E442BDE07E69E4C0EBB697C9624166AAECF7D288B674760B293E4B16CE5F8DF8DB83B5245F81BBCFA2F9259AB295788C21C41AAD407B774E251C1F0499ABE714CEC3B699AC88BF6B3B539EFDAD43';
wwv_flow_imp.g_varchar2_table(73) := 'AE221F63964638DF52CAD93C839B0D654BC7DC6D6D50BACB9F190CBA6BC2E952EFB0EFBCEDBE7EAFD6962BF6C74EB1695A69456F9BEE6CFAE176F912AB6217B55865B9FB7ACEED6C921D04AA739B78F7BDBF44AD98CCA2A619EFE6619DB4F3519BDA7BAC';
wwv_flow_imp.g_varchar2_table(74) := '084ABB4F738FDDB69B84D3126FBBF583DCF5A8D53BC4A6B034816F0ECECB67DB7CFA0C92C7104E11572C3BED6609DC99D2323D15C6B7533E5FE7974C668926F3B92E4AB354FE982C109D5F75BDD05539E687C77935C012409B9A1756D856D059EDD9827A';
wwv_flow_imp.g_varchar2_table(75) := 'B3CB45B305BB15CECAD86BF5AA2DBC95D81CB36E854D6BD1455B5D6D4ED475AD6E66D60ECB9EDAA4616329B8DAB522B4C90586D2393BCCCD722FE4992B9557DA7085568276BDDFFA8D5E7D10360615BFDD1855EAB5BA5F69377AB54AAFD1A805A346E00F';
wwv_flow_imp.g_varchar2_table(76) := 'FBE1E7404F4571D0C8BE7C18C369105BE7DF3F98F19D6F20E2CD81D79D198FABDC7CE35035DE37DF4004E1FE6F20C091402B1C05F5B0170E2A8361D0ACD4C361B3D26ED57A9541D81C863DD8B49BE3DEE71EBA30E0A03F1C8EC78DB0D21C00AEEEF71A95';
wwv_flow_imp.g_varchar2_table(77) := '5EBF36A834DBA37E380E46F5A10FE07CFBB982B7189D73735BC0A5E175EF47000000FFFF0300504B0304140006000800000021009EDE74F68D030000E50A00000D000000786C2F7374796C65732E786D6CC456DF8F9B38107E3FA9FF83E577961F09B924';
wwv_flow_imp.g_varchar2_table(78) := '02AACD66512BF5AA93764FBA57070CB16A6C649C2C69D5FFFDC606027BDB6ED3DC49E501ECC1F3F99B6FC623476FDB8AA323550D9322C6FE8D87111599CC992863FCD763EA2C316A341139E152D0189F6883DF266F7E8B1A7DE2F4614FA94600219A18EF';
wwv_flow_imp.g_varchar2_table(79) := 'B5AED7AEDB647B5A91E646D654C09F42AA8A6898AAD26D6A4549DE18A78ABB81E72DDC8A30813B8475955D025211F5E9503B99AC6AA2D98E71A64F160BA32A5BBF2F855464C7816AEBCF49865A7FA102D4AA61136B7DB14FC532251B59E81BC0756551B0';
wwv_flow_imp.g_varchar2_table(80) := '8CBEA4BB72572EC9462440BE0EC90F5D2F78167BABAE449ABB8A1E99491F4EA2420ADDA04C1E848EF11C881A09D69F847C12A9F90519EE572551F3191D09078B8FDD24CA24970A69481D28672D8254B45B715B6BD9A08F4429F964D616A462FCD4FD0B8C';
wwv_flow_imp.g_varchar2_table(81) := 'C1A6BC5F5C31488031BA864C4729897666D52FDBD01B2354E52EC669EAD9C798C730DF517EA49A65E405FB33F3EB81AC1A0DC8C1383F676866920186248252D654891426A81F3F9E6A48858053D7F1B1EB7EB0BA54E4E407E1E50E8DE42C372CCA3B5B00';
wwv_flow_imp.g_varchar2_table(82) := 'BD3CF7F6B130136626A79685FD40303BA972681D43C10500D4999288D34283BA8A957BF3D5B286F74E6A0DC72B8972464A2908376532784C3DA1E5407789B1DE4377188AB3E7B6B08FE56636E9F7B8D0C3F2B1742E7400E203EF0B3DBA20BF1D631F2C48';
wwv_flow_imp.g_varchar2_table(83) := '9751CE1F4C907F1767FDCCD96C0B240E555AE9F7798CA1199B43340C41FB7ED869D54D8C8653B40E7B02BBB80A16B5C519FF7BA402E0D79382E148CA87CED37B2352D7FC649A8F692BFD0C7CC6D9C616D138BFE5AC1415ED1C92880C53B4978A7D0620D3';
wwv_flow_imp.g_varchar2_table(84) := 'B44CE6317A52A47EA4AD853632B4C5F7059C8D5C41D6A980AF72BD9EDD8F08811A83783F43E8993CB0C7CF17CCBFE2FDDF015F956CA856A8CFC921787604CEC58C4C6F8EF1477383E09392DA1D18D74C7CA3FC01336FC70365DBB536B7017BD4CEBB80DE';
wwv_flow_imp.g_varchar2_table(85) := '392DC881EBC7F3CF188FE33F68CE0E159474BFEA4F7694DA42C4781C7F30BDCD5F984E0435F8A18156045F74502CC65FEE37BFAFB6F769E02CBDCDD299CF68E8ACC2CDD609E7779BED365D798177F7757227F90F37127B858242F0E7EB86C3BD45F5C1F6';
wwv_flow_imp.g_varchar2_table(86) := 'E41F465B8C27938EBEEDA3407BCA7D152CBCDBD0F79C74E6F9CE7C4196CE72310B9D34F483ED62BEB90FD370C23DBCF2E6E2B9BEDFDD810CF970AD5945391343AE860C4DAD902498BE12843B64C21DEFA7C93F000000FFFF0300504B0304140006000800';
wwv_flow_imp.g_varchar2_table(87) := '000021008753C8446A0100004A03000014000000786C2F736861726564537472696E67732E786D6C7C935D6B83301486EF07FB0F21F7ABFD8032865AC43A5AA83A5A77B1AB12F44C65F970E6D8CD7FBF4C066371F532E779733EDE93B89B4FC1C9055A5D';
wwv_flow_imp.g_varchar2_table(88) := '2BE9D1C56C4E09C85C15B52C3DFA9C3DDEDD53A291C9827125C1A33D68BAF16F6F5CAD9198BB527BB4426C1E1C47E71508A667AA0169C8AB6A0543736C4B47372DB042570028B8B39CCFD78E60B5A424579D448F2ED79474B27EEF20FC09ACA8EFEADA77';
wwv_flow_imp.g_varchar2_table(89) := 'D10FC26C9F26E7ECE529721DF45DE73BFC076D83EC1A0A77419244872B17C3348EA3243BD9385184E5681C21C8DE40DA38643CEF381B04A1120D0784C2162D8C3F07408496689068E3A52CA6F0AA9DC491718F0F79092A02A605D503D8359E2AB3329233';
wwv_flow_imp.g_varchar2_table(90) := 'CEAF4A622659695A046D64C3447692DD911C9481139268A82FCC9466A472521A2ACE61B05693A0342FADB7EB1DE152C30749251FA1142B686DFD60C5BF93DBC1D878365AA5EADA7A9CF4D46B0441BAA66038B6353D66E7FDF6379563FE82FF050000FFFF';
wwv_flow_imp.g_varchar2_table(91) := '0300504B030414000600080000002100D899DA45F70000004301000019000000646F634D657461646174612F4C6162656C496E666F2E786D6C54D0CF6A84301006F05709B9C724AE1A95D585DE0ADB539F6012C76E207F16335D5A4ADFBDDA537B1B3E98';
wwv_flow_imp.g_varchar2_table(92) := '1FDFCCF9F211037BE0567C4E13D795E20C93CB8B4F6F137FA755F49C1582B440C80927FE89855FE6B30B368C012C86AB2FC4762495F108277E23BA8F521677C308A58ADE6DB9E4952A97A3CCEBEA1DCA5AD54A467FBF1EC20B122C40C0FFB2CC2F13FFEA';
wwv_flow_imp.g_varchar2_table(93) := 'EBD60D6DBD0A3D344634460F6218D008635D0BA6539D82FEFB680C36E0BEA0398B48B7BC8FAFBFA5B765AFEF099F0FADC1DA75AA6D84D1CE8AA65FB5B04BE7C40906A35A7060B4DD35971361A2274F65E227CE368CF971E8FB6FE47C96FF6F9F7F000000';
wwv_flow_imp.g_varchar2_table(94) := 'FFFF0300504B030414000600080000002100F847E430480100006B02000011000801646F6350726F70732F636F72652E786D6C20A2040128A000010000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(95) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(96) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(97) := '0000000000000000000000000000008C925F4F833014C5DF4DFC0EA4EF506073CE0658A2662FBA6489331ADF9AF68E11E99FB455C6B7B7B00DD1F9E0637BCEFDF59C9B668BBDA8834F30B65232474914A3002453BC92658E9E37CB708E02EBA8E4B45612';
wwv_flow_imp.g_varchar2_table(98) := '72D482458BE2F222639A3065606D9406E32AB08127494B98CED1CE394D30B66C0782DAC83BA417B7CA08EAFCD1945853F64E4BC0691CCFB0004739751477C0500F447444723620F587A97B0067186A10209DC54994E06FAF0323EC9F03BD32728ACAB5DA';
wwv_flow_imp.g_varchar2_table(99) := '773AC61DB3393B88837B6FABC1D8344DD44CFA183E7F825F578F4F7DD5B092DDAE18A022E38C3003D42953AC0D2D5B1A3C50AD94C9F048E9B65853EB567EE1DB0AF86DFBDB7C6EF0E4BEC8010F3CF0D1C8A1C8497999DCDD6F96A848E37416264998C69B';
wwv_flow_imp.g_varchar2_table(100) := '7846AEAE493A7DEBDEFF31DF453D5C88638A7F12AF493227D39B11F10428327CF63D8A2F000000FFFF0300504B030414000600080000002100B9AA29ABA00100004103000010000801646F6350726F70732F6170702E786D6C20A2040128A00001000000';
wwv_flow_imp.g_varchar2_table(101) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(102) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(103) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009C935F6BDB3014C5DF07FB0E46EF8DDC6C941164959276F4A1236171BB6755BE8E456449483726D9A7DFB54D12677D';
wwv_flow_imp.g_varchar2_table(104) := '18ECEDFE391CFF74248BFB436BB30E6232DE15EC7696B30C9CF69571DB82BD96DF6FBEB12CA17295B2DE41C18E90D8BDFCFC49ACA30F10D140CAC8C2A582358861C179D20DB42ACD68ED6853FBD82AA4366EB9AF6BA3E1D1EB7D0B0EF93CCFEF381C105C';
wwv_flow_imp.g_varchar2_table(105) := '05D54D381BB2D171D1E1FF9A565EF77CE9AD3C060296E221046BB4423AA5FC6174F4C9D7983D1D3458C1A74B41741BD0FB68F02873C1A7ADD868656149C6B2563681E097817806D587B6562626293A5C74A0D1C72C99DF14DB9C65EF2A418F53B04E45A3';
wwv_flow_imp.g_varchar2_table(106) := '1C12562F1B9BA1B6216194BF7CDCA5060093E02418874339D54E6BF355CE070115D7C2DE6004A1C5356269D0425AD56B15F15FC403C3C83BE2AC573FCBEC41F7796625B4C12AA4382EB4E7EAC5FBDD3E7C3CC9100E31FD45B1F46D50EE285751694B8EA7';
wwv_flow_imp.g_varchar2_table(107) := '5EBC18B74BAFA1F48FF4A553FCD743B16954848A6EEC7C3DE78178A6E4A3ED4D968D725BA84E9A8F8BFEB1BC8D7F84BCBD9BE55F727A079399E097B72FFF000000FFFF0300504B01022D001400060008000000210034F4B78A850100008A050000130000';
wwv_flow_imp.g_varchar2_table(108) := '0000000000000000000000000000005B436F6E74656E745F54797065735D2E786D6C504B01022D0014000600080000002100311D89CD22010000DE0200000B00000000000000000000000000BE0300005F72656C732F2E72656C73504B01022D00140006';
wwv_flow_imp.g_varchar2_table(109) := '000800000021007B06E6C6DC030000C20900000F0000000000000000000000000011070000786C2F776F726B626F6F6B2E786D6C504B01022D00140006000800000021004AA9A661FA000000470300001A000000000000000000000000001A0B0000786C';
wwv_flow_imp.g_varchar2_table(110) := '2F5F72656C732F776F726B626F6F6B2E786D6C2E72656C73504B01022D001400060008000000210059F7B9BDAE040000460B00001800000000000000000000000000540D0000786C2F776F726B7368656574732F7368656574312E786D6C504B01022D00';
wwv_flow_imp.g_varchar2_table(111) := '14000600080000002100B000E81B7F0300007B0B0000180000000000000000000000000038120000786C2F776F726B7368656574732F7368656574322E786D6C504B01022D0014000600080000002100F660B441B8070000112200001300000000000000';
wwv_flow_imp.g_varchar2_table(112) := '000000000000ED150000786C2F7468656D652F7468656D65312E786D6C504B01022D00140006000800000021009EDE74F68D030000E50A00000D00000000000000000000000000D61D0000786C2F7374796C65732E786D6C504B01022D00140006000800';
wwv_flow_imp.g_varchar2_table(113) := '000021008753C8446A0100004A03000014000000000000000000000000008E210000786C2F736861726564537472696E67732E786D6C504B01022D0014000600080000002100D899DA45F70000004301000019000000000000000000000000002A230000';
wwv_flow_imp.g_varchar2_table(114) := '646F634D657461646174612F4C6162656C496E666F2E786D6C504B01022D0014000600080000002100F847E430480100006B020000110000000000000000000000000058240000646F6350726F70732F636F72652E786D6C504B01022D00140006000800';
wwv_flow_imp.g_varchar2_table(115) := '00002100B9AA29ABA0010000410300001000000000000000000000000000D7260000646F6350726F70732F6170702E786D6C504B0506000000000C000C000D030000AD2900000000';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(12834511530555401205)
,p_file_name=>'PORT Action Template.xlsx'
,p_mime_type=>'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261120072143Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072143Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/port_incident_template_xlsx
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '504B030414000600080000002100A676479E9E01000086060000130008025B436F6E74656E745F54797065735D2E786D6C20A2040228A0000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(2) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(3) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(4) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(5) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(6) := '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CC556D6BDB3010FE3EE87F30FA3A62251D9431E2E4C35EA0B0BE40B21F70B1';
wwv_flow_imp.g_varchar2_table(7) := 'CEB1882C09DDB54DFE7DCF4A32C648D38606B62F36B674CFCB9DF5783C5D77AE78C44436F84A8DCAA12AD0D7C158BFACD4AFF98FC16755108337E082C74A6D90D47472F1613CDF44A442AA3D55AA658E5FB4A6BAC50EA80C11BDAC342175C0F298963A42';
wwv_flow_imp.g_varchar2_table(8) := 'BD8225EACBE1F04AD7C1337A1E708FA126E36FD8C083E3E2FB5A5E6F952CAC57C5D7EDBE9EAA5210A3B335B008D58FDEFC4532084D636B34A17EE804BAA498100CB588DCB932262B8C6986CC628C943EC899D0D169A43B57A5546661D4DA481FC5FA0B0C';
wwv_flow_imp.g_varchar2_table(9) := 'FDCACBAE767577328E640D16F790F8163AF1AED74E3F85B45A84B02A8F839CDA9ADCA2B203EBF7BA8FF0E7CDA4F36D746621BDBF0C7CA28ECBFF44C7A77FA483E5CCA1CED7F78F24C3BC3200E28D433AF76798415F636E21A199B19CE6E5D905FC897D4C';
wwv_flow_imp.g_varchar2_table(10) := '8744CC0D321860D03F6181EEDA37E10DDDE868975165ED80C84A5CE5CC703DC6EFD03874F884F13E8548929B094FEFFB3EA4FAEA4114204C6CF16D8C12BAEF1E34F6A96ED01CE0D6F92F3279060000FFFF0300504B030414000600080000002100311D89';
wwv_flow_imp.g_varchar2_table(11) := 'CD22010000DE0200000B0008025F72656C732F2E72656C7320A2040228A000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(12) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(13) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(14) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(15) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(16) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000AC92D14A03311045DF05FF21E4BD3BDB5544A4DBBE88505010A91F304D66B7A149262451DBBF37AD165DA845D0C764EEDC9CB993C96CE3AC';
wwv_flow_imp.g_varchar2_table(17) := '78A5980CFB568EAB5A0AF28AB5F17D2B9F1777A36B295246AFD1B2A7566E29C9D9F4FC6CF2441673694A2B1392282E3EB5729573B801486A450E53C5817CA9741C1DE6728C3D04546BEC099ABABE82F8DD434E079E62AE5B19E7FA428AC5369497FFE20D';
wwv_flow_imp.g_varchar2_table(18) := '8E326ACC088A238D422C64319B328B5860EC29B752B37A2CD769AFA80AB584E340CD0F40CEA8C889BB5C2976C05D67D46ECCA686BA194E0ACA624AA608F6095A5C921D923C1C70EF77B5B9EFF814D1F8F7117D60DDB27A71E4F3912D7C821F145FF96C2C';
wwv_flow_imp.g_varchar2_table(19) := 'BC715C2F99D7A7582EFF93853699BC267D7A6118C2810806BF72FA0E0000FFFF0300504B030414000600080000002100BE21B291EF030000F30900000F000000786C2F776F726B626F6F6B2E786D6CAC566D6FA33810FE7ED2FD07C477171BCC4B50D315';
wwv_flow_imp.g_varchar2_table(20) := '04A28BAEDD8DB2D9764FAA54B9E024A88039639A54D5FEF71B9397A6ED6995EB5E94E0D81E1E3F33F3CCC0F9A74D551A8F5CB685A8872639C3A6C1EB4CE445BD1C9ADFE663149846AB589DB352D47C683EF1D6FC74F1FB6FE76B211FEE85783000A06E87';
wwv_flow_imp.g_varchar2_table(21) := 'E64AA926B4AC365BF18AB567A2E135EC2C84AC9882A95C5A6D2339CBDB15E7AA2A2D1B63CFAA58519B5B84509E8221168B22E389C8BA8AD76A0B2279C914D06F5745D3EED1AAEC14B88AC987AE4199A81A80B82FCA423DF5A0A65165E164590BC9EE4B70';
wwv_flow_imp.g_varchar2_table(22) := '7B435C6323E1EBC18F60B8D8FB9360EBDD51559149D18A853A03686B4BFA9DFF045B84BC0AC1E67D0C4E43A296E48F85CEE18195F43EC8CA3B60792F6004FF321A0169F55A0921781F44730FDC6CF3E27C5194FC7A2B5D8335CD6756E94C95A651B256A5';
wwv_flow_imp.g_varchar2_table(23) := '79A1783E347D988A357FB520BB26EE8A12761D4C1C625A1707394FA591F305EB4A350721EFE187A68D6D07636D09C2884AC565CD141F895A810E777EFDAAE67AECD14A80C28D19FFBB2B2487C2027D81AF706559C8EEDB29532BA393E5D01C85B7DF5A70';
wwv_flow_imp.g_varchar2_table(24) := 'FF762AD9F289197FB24608799B88755D0A28B4DB2385B2F7E5F01F34CA32EDB8059E6FD96DFFBF8D029094E15E8753250DF83F492E21175FD9236406F29FEF0A7702A127CE5D9DC990DC3DA703D776DC11455E124488C6698A82C04D901BFBF120729D81';
wwv_flow_imp.g_varchar2_table(25) := '47D21FE08CF4C24CB04EAD7649D7D043934286DF6D5DB1CD7E87E0B02BF2171ACF78F7417A7C73D9EFFDD00EEBF6765DF075FB220F3D353637459D8BF5D044448BFAE9F574DD6FDE14B95A8193036A83C976ED0F5E2C57C0981017A4A47B886636349FBD';
wwv_flow_imp.g_varchar2_table(26) := '38F0E2C8F651425307D111F1511C040E72131A27248A6362D39E917544A96FA440AD1F8DBA17FFF4CB6C6E4CEAACC8B52AE7BC6AA03572E8E0BAE9F641370D19EA33E524EF757F7C77BA6170C3B1393D32B775488ECD2F213C9DEEB80774E8890774A797';
wwv_flow_imp.g_varchar2_table(27) := 'CC9E64C6CA0C4A4B0F3D8D01C1F6405BF08DBA6C553F82AA0B0806A138F2F180229C3A2EA2C1C04601756C34A2899DBA7E9AA4B1ABD5A01F3BE1FFD17CFBE20AF7CF33CD72C5A49A4B963DC05370C617316B41BE7DB82CE07B4C367683183B40918EC918';
wwv_flow_imp.g_varchar2_table(28) := '5132C0288E3D0A991B3BAE4F9251EA8E5FC86AF7171F6C7D81D5DFCD99EAA02DE88ED0CF437D1DEF560F8B8BEDC24E15AF2A3D9C253AEEBBBB7F66F815BC07359C663CBE3ED170F4F96A7E75A2ED653ABFBB199F6A1C5DC54974BA7D349B457FCDD3EFFB';
wwv_flow_imp.g_varchar2_table(29) := '23AC7F0DE8DB8427840EB09346C871A061517FECA3608C5DE4509F8E5CE85D04FB2F092FD7D9E3C7F26D536BAFC8D1F1DBC9AEF5E9FC6BF070F7EA66B45CEDB6E059D5975EAF544DBFAFAF03DAC53F000000FFFF0300504B030414000600080000002100';
wwv_flow_imp.g_varchar2_table(30) := 'DE09FD2802010000D40300001A000801786C2F5F72656C732F776F726B626F6F6B2E786D6C2E72656C7320A2040128A000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(31) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(32) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(33) := '000000000000BC93CF6AC3300CC6EF83BD83D17D71926E65943ABD8C41AF5BF7002651E2D0C43696F6276F3F9343BA40C92EA1178324FC7D3FD0A7FDE1A7EFC417066A9D5590252908B4A5AB5ADB28F838BD3E3C8320D6B6D29DB3A860408243717FB77F';
wwv_flow_imp.g_varchar2_table(34) := 'C34E73FC44A6F524A28A250586D9EFA4A4D260AF29711E6D9CD42EF49A63191AE97579D60DCA3C4DB732FCD58062A6298E958270AC36204E838FCEFF6BBBBA6E4B7C71E5678F96AF58C86F17CE6410398AEAD0202B985A24C7C92689C420AFC3E43786C9';
wwv_flow_imp.g_varchar2_table(35) := '9760B21BC3644B30DB3561C8E880D53B879842BAAC6AD65E82795A1586872E867E0A0C8DF592FDE39AF61C4F092FEE6329C777DA879CDD62F10B0000FFFF0300504B030414000600080000002100D4298615670800001019000018000000786C2F776F72';
wwv_flow_imp.g_varchar2_table(36) := '6B7368656574732F7368656574312E786D6CCC597B6FDCB811FFBF40BF03AB0697160877458A9228D5F641CFD889EDE4F2B8E28002075A4B7B85684595D2DAD916F7DD3B94F6E1B5F672B95C1C148857AFE1707EC379E7E8FB8F8B0ADD4ADD96AA3EB6C8';
wwv_flow_imp.g_varchar2_table(37) := 'C4B690AC0B352BEB9B63EBFDBB1C730BB59DA867A252B53CB656B2B5BE3FF9F39F8EEE94FED0CEA5EC1070A8DB636BDE754D389DB6C55C2E443B518DACE1CBB5D20BD1C1A3BE99B68D9662D62F5A54536ADBDE7421CADA1A3884FA7378A8EBEBB290A92A';
wwv_flow_imp.g_varchar2_table(38) := '960B597703132D2BD181FCEDBC6CDA0DB745F139EC16427F5836B8508B06585C9555D9AD7AA6165A14E1D94DADB4B8AA00F747C244813E6AF847E1CFD96CD3BF1FEDB4280BAD5A75DD4D80F37490790C3F980653516C398DF17F161BC2A65ADE96E60077';
wwv_flow_imp.g_varchar2_table(39) := 'ACE8978944DC2D2FBA63E67C21336FCBCCA84B87CB72766CFD3763B64D6287622FE2116611B731F779806D37F17312C40923D12FD6C9D1AC841336A89096D7C75644C21F88353D39EAEDE7C752DEB5F7EE5127AEDECA4A169D843D88858C795E29F5C110';
wwv_flow_imp.g_varchar2_table(40) := '9EC12B1B38B63D81E1288AAEBC9589AC2A600C48DB7F0F7B50B3C174BBC3FDFBCD6E796FD0AF359AC96BB1ACBA4455FF2C67DD1C760D26C40F3CEEBBD6E6E31B75772ACB9B79075FD904DEF7E612CE56A96C0BB05F906BE2B866D34255B003FCA245691C';
wwv_flow_imp.g_varchar2_table(41) := '11EC4F7C1C900CDC2999F8D4733D0A5CDA6E656C12888A65DBA9C5468035A38105C0EA5980EEEFD602F289E3399413C3E3132BD97A255CD72BE9A7B78218D16F05D7CD56F774B1957680394817AC97C075B3C7BD259F108E40841A540337EBA50ED969FE';
wwv_flow_imp.g_varchar2_table(42) := 'B37443B6FA35A6B256B03FE1C46376AFE14F0900CA1B04809B8D00DE27154AE0F3B0046EB62AFDE4614C0783E84D31159D3839D2EA0E41880081DB4698804B42E25BC8D816F57EDDB6C0A8CCB2C8AC3BB6C01880BE0567B83DB18FA6B760E1C59A221E53';
wwv_flow_imp.g_varchar2_table(43) := '907D8AE40085E3EDD3A4631ABA4F918D299C7D8A7C4CC1F6299E8F29DC7D8AD331C50349CFC614FE3E8F17630ABE4FF1724C11EC539C1FD0D903C55F1C2079A0F9CB03240FD4FAEAD0E1ECCBF2FA00C903C542887D682664A7D929D8E026260E463903D3';
wwv_flow_imp.g_varchar2_table(44) := 'FC5154255C4D0246855A9AA8068609017CEF1B1255A5EEE24AD41F06239EABBBB3BA597617B26DC5CD10CE5A789969ADF4FD978D86EC0C4CB3BA931A75738914142C8D58990A00C12E7282F265B7D4B27F689180BB5A75C38E7236B91FDF777988D889EB';
wwv_flow_imp.g_varchar2_table(45) := 'D9C4C3318F210FB134C2318928F63971596C53DBC99C5F4C447D80A35B35206C55B61DF0FDDD2086248504E4A0068035BA04F94D85D52D5B740D487B8033F8325377F5046D658F6918139B71D78718B24BA6B997C524CE3073730F33278B31043117BBD4';
wwv_flow_imp.g_varchar2_table(46) := 'E339C0C868E49A646ACAB06525C8C9D9657AF6264BDEFDCD7A7A0EE971D9B44FFFF2247A4243F88130F5F7A3E996F468BA8FFC713461CEB3554B5DC831FC2DF88486C9187CC253C262DFC5240F0868C0757190338609893D3F66411EE5F4B7C1C7003E7E';
wwv_flow_imp.g_varchar2_table(47) := 'F23BA17F256316E8D6380F928BA6522B29D16972811AA8C6A146A9978B2BA977C69BD3301FEB80667612109BE0D80952CC3CCE30945036A68CA4B1C7691038A083B1157F456FDC08FF140CB8D42DF85D3D4395809B5A2CE433C87C5D31877EA2B7EC2DD2';
wwv_flow_imp.g_varchar2_table(48) := 'B37407ED390D9F8FA1A53CA73C7539CE1D37C02CF1121C333FC151CE6C1E651EE159FAEB0E3A9345B9109585A011D1A25390036FA0FD8010F26E2EA052FE6A2708E724755920B130B10FAD3701B0E0E3FF915AA1B246952A44052597D6D05CAD9E410DD0';
wwv_flow_imp.g_varchar2_table(49) := 'CDD51234B57D87DAD5E24A553B9DBCA4E1CBB14E02EE67B9C3129C7B2C86E239C930E741825D0646E0A55E06D5CB9EC943AEF9C60EFD13521A5DEE809CD3F0FC80EF06247039F7B1E33BE0BB7666E308FA021CB9599651163BCC86C3BD17B8AC9F9EA14B';
wwv_flow_imp.g_varchar2_table(50) := 'EB4BD1FCE1D35EC7ED87E02E687871E094E2C0A6DCCDB04D73482D79E003B884E13449329B533B891C482DFFAFE0D0FB56A24B7437979B3CDA345559983E7877AA9734BC1C03273CCE7387DAD8E1990B11394BA0B7630E8EA3C4F32120BB34F2FE20F0C7';
wwv_flow_imp.g_varchar2_table(51) := '095C1016A0EFEA8B98A1A2D8A69E531A9E8E81BA0093C51E1CAE07150473988783CCB1B19BDBBE9BFB8E97F0C70CBB9BBC31A40A082D3072292B2466330DD5D4EE94CE687836169ED184C59482DB11DFE40CC6E1945C382ACE58EEBB9CE511F946390309';
wwv_flow_imp.g_varchar2_table(52) := '88977257C86DD5FE82862F0ED8570239CD4D539CC439378EC521257007C34021C83C270922FAB86A7F10EC21B4A2F76F21C217E50C8AD116A9BA5A4DD0B914B7125D995A17191205458E1E6A635DCA7BE7F38A86AFC628FD38F74800F182A626A7DB798C';
wwv_flow_imp.g_varchar2_table(53) := '0337F2709211C7CD539FA676F0C8E7032335792B209D69D9286D2ED7100DEA02D2F9B2419D42E4996DDBA8980B0DB31428587636F79A86AF0F24F328CE09F80906E7F0E1E418C53CCB221CA42C48932CB0230289EBD1EA1451AF8C7794A64B017729EB61';
wwv_flow_imp.g_varchar2_table(54) := '2ED9CF82AE4C263665E8E61877587EA030741A17DD11F4099C104C3CDF012C39C530C5CA71CED3200B822CA10C26588FD4393CEC7F4C3B72A071D83A524AC3F4802351122724CEB117FB505BE5AE03212071B14FB3D4607378B21FA80FF60D89E91B9227';
wwv_flow_imp.g_varchar2_table(55) := '3092F9867DC3EB4A0A4850C330AF3FB7BEE9D4AB2DE48C86D9814AD981D81624D0EF3128989807FD529473289DE2DC67190FFC20CB7FBB5B480DE4F449E0FF06E407BD13CCF61A68722F84BE29A14DAEE4753FFB83F98D1EC683F604EE3BD59889A01920';
wwv_flow_imp.g_varchar2_table(56) := '5EA90E067B9BA739CCCD2554B0302DB420A228F0B8E1018CCCF07D2B3B704B05C1A5864EB21FE51BB7D5A28426558766EEAACF66FDF8746095F73C4E8ED46C76DAF33EF94E2C9A7F9CF7BF56D474AAB5FA7B62F79797E0EDC6E113555FF7A1AE042FC2E8';
wwv_flow_imp.g_varchar2_table(57) := '15787F25D11BD9765002C3EC15FD2B5BB7322D7A05B170E0F1D79F3FC2E2F4E7A3E96E3FB3F55A8A61EB35CD7AC5D716A4DF7A837ABAAF84E9F6FF324EFE070000FFFF0300504B0304140006000800000021001D84FB62A3090000731E00001800000078';
wwv_flow_imp.g_varchar2_table(58) := '6C2F776F726B7368656574732F7368656574322E786D6CC4196B6FDBC8F17B81FE872D1B5C5A202BED2E97CFDA3EF0B5B1E3471E975C714081034DAD2D2214A992941DB5B8FFDE5952A24452F1D939073DE44C8A333BB3F39ED93DFAF1CB224377B2ACD2';
wwv_flow_imp.g_varchar2_table(59) := '223FD6E8846848E649314BF3DB63EDD347816D0D55759CCFE2ACC8E5B1B69695F6E3C99FFF74745F949FABB99435020A7975ACCDEB7AE94EA75532978BB89A144B9903E4A62817710D3FCBDB69B52C653C6B162DB22923C49C2EE234D75A0A6EF9181AC5';
wwv_flow_imp.g_varchar2_table(60) := 'CD4D9AC8B048560B99D72D915266710DFBAFE6E9B2DA525B248F21B788CBCFAB254E8AC512485CA7595AAF1BA21A5A24EED96D5E94F17506727FA13C4ED09712FE31F85FDFB269BE8F382DD2A42CAAE2A69E00E569BBE7B1F8CED499C64947692CFFA3C8';
wwv_flow_imp.g_varchar2_table(61) := '503E2DE55DAA0CB823C5BE6D4BD4E868B11D31FD1B89991D31A5AED25DA5B363EDBF611418BE2014475644318F22F0315F44F0E6858E65194427D16FDAC9D12C050B2BA950296F8E358FBAEFB9363D396AFCE7E754DE577BEFA82E9617F2A60E64961D6B';
wwv_flow_imp.g_varchar2_table(62) := '175443CA3FAF8BE2B3C23C03BE044856329389F21414C3E34EB6D81E885AFDBB65C2148769C762FF7DCB4E341EFDAE44337913AFB23A28B27FA6B37A0ED1E34CA8E598B665685BE087E2FE54A6B7F31AA07C02DF1B7F7167EB5056093830EC6BA21B8A69';
wwv_flow_imp.g_varchar2_table(63) := '5264C001FEA245AA22111C30FED23CEF5BEA8C4DB8A1530644AA7AAD7C1270925555178B2DFF0D9D960248D55000DD6F28507BA29B3AB31B1A0FACE49B95F0DCF286C4603B36D795680FAC8464D1F084E796E79E4EBA6DB7E2B6DB74364BE0B965E63C6E';
wwv_flow_imp.g_varchar2_table(64) := '9B147255AB2378D9ACD5E9C421E6A375443B352B8FD9E8D99AD8D4E42D950764A5A08A963DBC6CD9B389C1D9C6051E5A6B6ED7C2CB96AFFEA08EA7AD8334AE19C6757C725416F7087206ECBC5AC62A0353975A1A52BEC6CCAFFB1A38995AE6A975C71A78';
wwv_flow_imp.g_varchar2_table(65) := '07E057101C7727E4687A071E9F6C30FC3106ED6304073074B38F138E71581F231A63E87D0C31C6E07D8CD7630CA38F713AC618ECF46C8C61F569BC1963D87D8CF33186D3C750B969A0773A50FCE5019481E6AF0EA00CD4FAF69071FA7B79770065A0D8F7';
wwv_flow_imp.g_varchar2_table(66) := '0750769A9D820F768EA8D2E8BE231E4E755BF753D8CA7995E37193E80393FB00EF1C93B2816C410FAA0F8C10F6A074008D7A50327013C19A1D194CB7E9604BAF7B0BF9604BA70381CC8122CF5A789FC680C379CB9C1A64E01117FD6503D2970F42AF1E84';
wwv_flow_imp.g_varchar2_table(67) := 'BEEF43BF625AC8124F30ADC2DE9956A78338F3F773CED8B43DA83E889EB0071D99761F6A0D4246E8AD650921C3807BDDA3CA07FB3D6F17D29151FAAB864679107AF535682FA2A0003F41ED0A7BA77636548E0FF0BD881AA4B6A0071DA9BD07A583B5D13E';
wwv_flow_imp.g_varchar2_table(68) := '940FC24DF046EDD4D089C18759BB47960FC89EF60522C620E2CE37942D6AB089693BDD7F8384DB673234D383D0AB07A1D08FEE69744FF0D6886D1BD9D6EA1954EC9FE32C85A71A545052AC54F307F51A1ADD1E0CD5EB25F476595AD560CF79717F962F57';
wwv_flow_imp.g_varchar2_table(69) := 'F5A5ACAAF8B6EDF9D4C7A82C8B72FFE3B284110628BECB645C49D476BAA89ECB9655B9EE7ADC88B91125DC362CE83DBAAE9C19BA438DC0C4BAE026E62613D8B16C81435D7822B0A0EFB44CD595AB796E95C5F4E4EC2A3CFB10051FFFA6BDBC80367BB5AC';
wwv_flow_imp.g_varchar2_table(70) := '5EFEE545F882B9F0C7B1B4BF1F4D3BD4A3695FC46716F9A7A6AB6F642D60925DC66B351A367A4437A09606322B8BE5ACB8CF279D1E42E686633D3886D03DC78BB01F463ECC2426C78E477C2C88C5A87042EE33FFF7F510283D042FA0437D921EE22C2BEE';
wwv_flow_imp.g_varchar2_table(71) := 'FD2CCE3FB76DDD93AD1FE5B52C519CAF513C9BA5CAD5E20CA5793B843773CF75B102D5805BA47992CE404F3B85BC67EEFBB142400D91E9391136036E606E791EF60C8B639F04DC12C288402BBFA9C163E0C6CF248BDA2ACCF7F22E069396725994EA7123';
wwv_flow_imp.g_varchar2_table(72) := '4B38A590AFD06A09931FA2AF20A9A3641E9730D7C159C64EA677CC7D379609BE18D4173A8E4CEA604E3C866D2BD2B1F07C460D619A3AA1DF51A618E5707A51A6098A172A0F20B00FFAF45367920A1579B69EA00B19DF4974ADFCA141294019E5269E53B9';
wwv_flow_imp.g_varchar2_table(73) := '27E55BE6BE1D4B09A328A7B61F6053D820A5E111EC1B4E089EED852262C2D0CDEF29A5B29C5C2CB3622D258A6F4B299BB00437913BFBBC61EE9B03C9C836035BF76DCC3DDD829D870CFB8E1DE1C881CCE5093BF4ADF0BBDAE74EA56AB404576A22080EB4';
wwv_flow_imp.g_varchar2_table(74) := 'D24C8554096978B7F933E69E1DD87C689A2609026C11881AEE110BDB1E09B180430F0F62888581F59D0366ABF69715827080F384A6EAA0BEEA4F997B3ADEBD11584EC01D886FE683D3388E8E6D2238E63E3109E782323338B4FBFDAAF587437F93D17F41';
wwv_flow_imp.g_varchar2_table(75) := '10175713F4090ADA15BA07E797282F6A142F97599AA873B99D2DAE987B3596060CC13C43871CCE4D817940036C739F632A74A8700ED50D1B4260AFAA69BFBC4257DAB7D6AE6716BC2B5597CCBD3C205C68D83A23018EFC104C650736C4B725B0E5840198';
wwv_flow_imp.g_varchar2_table(76) := 'CA881C8B3CA3704FEF45FA66ECA4B960EEC581B0812E831388132B82B341CE38982A6404338B3A441095A4BD67916626937411671A8213EA32AE0B380B81E40459A9FC388FE108F5B98AF030C96F9840F18D73F41F591690EF51562450A19355A9EAD9FA';
wwv_flow_imp.g_varchar2_table(77) := '159C05D57355A1E3EE1BAAD68BEB22DB79FA3973CFC7EA0B84C77C3360D860410859879990752C0713DF1054257C61F29EFA60C27C7C83F68CC57C2F37DDA46505A2E63394C5F092C70BA8E8705B90CCE1F6A16952BAFA7116EE14F09AB9AF0F28C0F423';
wwv_flow_imp.g_varchar2_table(78) := '1A510F3B210B4001A189BD9040E2629C73DDB404A7100DDFAD4F89515B33BA1D9F06979B02A21CE15A963B010473C581462B0C994F2303C3412BE42ADDE3D8D33D1F7B110C3822201625D0798E05F863F3C25EF35C15AB3291E396B90BDC80B9C1818E39';
wwv_flow_imp.g_varchar2_table(79) := '10C20B421B5BB07F758AEF60F869E1D0267EE0040EE7363488BF3739F8D031FB2FCCFFC3DC00D1080505C683328524A02EBBEA55756070409D1E7CD8EA01072401CC0CDCC2BE6E41D3121068B742DDC4CCB11824314F8F9C47E8C1539383F7823E5113CF';
wwv_flow_imp.g_varchar2_table(80) := '18A0FB3354D33120B1AA57507AD58F0AC5DB22AC661539DB79B5BA46E9C649024D5028A0FFF198054E41058136C213187AB788B14084306635CE3C180DE10A640EF36F99A5F9E7FDF7F60E489DA195AEBA452ACF667030D9B1736C1ADA06348C11B4886A';
wwv_flow_imp.g_varchar2_table(81) := '4881ECE708073393058E69F85041DAD899EE535FC2447D1997B7290CE4195C1EA9CB1838402FDBFB9AE61DAE959AAF70C47F5DD470D5B2FD35879B4C09A503AE6F3468CE0B281FED0F08D016269A8F2747C56C76DA209FFC102F96FFB868FE6ADEB22E2A';
wwv_flow_imp.g_varchar2_table(82) := 'AD79A7A4799CC30CA3C698A0C86F9AC92C85CA80D15B986932893EC8AA8689A19633F4AF68D35557E82DCC092D8DBFFEFA051687BF1E4D77FC14EBCD2E5AD61B9CCD8AE7DE48C37A2BF5B4AF8469775D7CF23F000000FFFF0300504B0304140006000800';
wwv_flow_imp.g_varchar2_table(83) := '000021003FF59098C20600006D28000018000000786C2F776F726B7368656574732F7368656574332E786D6C9C9ADB6EDB480C86EF17D87730741F4BA3B30CDB85136DB0BD5860B1C76B459663A1B66548CAA158ECBB979463CD7052B66281B64ECA7F28';
wwv_flow_imp.g_varchar2_table(84) := 'CE901F479666F9E1F578983D576D5737A795A3E69E33AB4E65B3AD4F8F2BE7EFBFEE6F5267D6F5C5695B1C9A53B5723E579DF361FDF34FCB97A6FDD4EDABAA9F818753B772F67D7F5EB86E57EEAB63D1CD9B737502CBAE698F450FBFB68F6E776EAB623B';
wwv_flow_imp.g_varchar2_table(85) := '0C3A1E5CDFF362F758D427E7E261D14EF1D1EC767559E54DF974AC4EFDC5495B1D8A1EE2EFF6F5B9BB7A3B9653DC1D8BF6D3D3F9A66C8E6770F1501FEAFEF3E0D4991DCBC5C7C753D3160F0798F7AB0A8B72F6DAC21F1FFE06D7CB0CFFFFEE4AC7BA6C9B';
wwv_flow_imp.g_varchar2_table(86) := 'AED9F573F0EC5E627E3FFDCCCDDCA21C3DBD9FFF24372A74DBEAB9C6046A57FE8F85A4A2D197AF9D053FE82C1E9DE172B58BA77ABB72FE0BEF36F9BD176D6EF2CDE6979B30F5EE6E36519ADF64E97DE6A95BF83DCCFE77D6CB6D0D19C659CDDA6AB77236';
wwv_flow_imp.g_varchar2_table(87) := '6A916789E3AE974301FD53572F9DF1F30CEBF1A1693EA1E1235CC743A9FB4E7B3FD4E3EFED6C5BED8AA743FF47F3F26B553FEE7B28FE701E419C98E8C5F6735E75255418389A0711FA2A9B035C10FE9D1D6B44052AA4781D3E5FEA6DBF5F39413C4F551C';
wwv_flow_imp.g_varchar2_table(88) := '7AB10F6ECAA7AE6F8EFF5E2CEA6DFC6524ACEC30123EDF46AA749EF871F4BD81B08AC340F87C1BE827739564719A7CFB8AE1DB40F8BC5E31FCD640F732D761F1F2A22FD6CBB67999417DC2A4BB7381B4AB0538FBFA5AC122A17683E295033258C40E12FA';
wwv_flow_imp.g_varchar2_table(89) := 'BC564BF7199252BE296EBFA20862AAB97BAFF1A9227FAF0846850B818FD1C3824F8F1EC43A6EDF8E9C5883CC8A9958556AC56B5A033D19122AA4787AA8203642B596E7965843CF0A958EB5ACB9698D995021C1D34325D5E0EB3C0D15734BAC81B56E77C4';
wwv_flow_imp.g_varchar2_table(90) := 'AA126B5589D5632A0030991E2B888D650DADDA25D6C08AE68E5895551FB969CD7469910A8825A182D80835B24225D6D02AE53B6255365CC4AA3342424D24A182D808D5A69D5895551FB9694DF550120CDEAF4C6E51203682B19348ACCA2A80DCB41AF927';
wwv_flow_imp.g_varchar2_table(91) := 'C1649260406C0463573FB12A2BC539B17ABADE48340A6EEE04ED1BD4463C768F4367DAACAC44E69699297225DB5040AD2F19D8CD0A9D8DE688E9564AB409A0DAB8A2854E4ECD1E3749513357A4231BFBC3D02273628E9936A7443D19D5C6246DE88839D5';
wwv_flow_imp.g_varchar2_table(92) := '8B4E4B4BD459156D9E3659C41C6B2BBDA2A8412AD2C7021B1F62CEB8D2D17D2EFCEEDD4FAE482BE388D4DD6A8A4BB3E5844CFF53BAE74C7169368E8CBB6FD27D63824BDF6C0CA15E697A2BA6C19FE2D2243B630AC2D7644F7149C8F6989DCDD7E84EF169';
wwv_flow_imp.g_varchar2_table(93) := 'A29B3055E46B36A7B834D98CB9C5D4F04D7169C2E773516ABAA6B834E94AF4364A532EC2C737F189B8C214E1E3137C9866ED8BF041F5D83A43A63003113EA8D6BB18D36E03113EA8D60DDEE3BE7288F809283FDCD445FC04263F0193F340C40FAAC7A9FB';
wwv_flow_imp.g_varchar2_table(94) := '4CCB84EFF7D7FBA209C58EEAD165C04D5CC44F60F213721317F11398FCF8CCF61388F841F538F194A13C10F1836A9D1E662D43113FA8D6FC702E45FC84263F09D33842113EA8D651327D3D14D1836ABD96CC86168AE841B58E92A12714D1836A1D25D3DE';
wwv_flow_imp.g_varchar2_table(95) := '42113DA836DA1BB798227C42F255937BF221C227245F18192243113EA81E679E31298F44F8A05AA79C813C12E1836A233F4CCE23113FA81E7DC64C6546227E50ADDB1B437924E207D5DA25F74C4AC44F64F21373F911F11399FCA44CC78C44F8A05A53CE';
wwv_flow_imp.g_varchar2_table(96) := '4529C22732F149B8B514E113D1A7264C15C5227E50AD91647A512CE207D51A4986F258840FAA757EB82845F8C4041F2E4A113E31D97E988E198BF041F538F1848B52844F6CE21333DD2D16E1836ADD37B8898BF089C9EEC34529C22736F10998869988E8';
wwv_flow_imp.g_varchar2_table(97) := '41B54E0FD38A12113DA81E5D86CC4E9E88E841B576C974B744440FAAF51EC974A244440FAAF516C93DBA17D183AF19B54BA62E13113DA8D62EB92212D19398F4182FBCE83B0B113D89498FF1DA8ABA14D193107AB89719227A52420FD3D553113DA8D640';
wwv_flow_imp.g_varchar2_table(98) := '72518AE849C99303869E54440FAAF576C614512AA207D57A1F67FA652AA207D57A2D197A52113DA8D69D887329A22735E9311E94D3976C227A52F2E080AB4B113D29B975534C7E32113EA8D6F9E15C8AF0C9C8AD1B539899081F548F511AEFC8E97B4711';
wwv_flow_imp.g_varchar2_table(99) := '3E99894FC6545126C207D51A1FA66F64227C50AD6B9DD9CF32113EA8D65132AD080E1D099E0EA25A6FE49EEDF37220E972A6A66BDAFECFBEE8ABCB01A75B7F710B531C4ED32D5E0FEDF647CF70256E5B97FB2D9CDBF1E1D40D5EE5AE396D6B3C21675E69';
wwv_flow_imp.g_varchar2_table(100) := '381E750D61BD3C178FD56F45FB589FBAD9A1DAC11CBC39CCA5BD9C8D1A7EEE9BF3F0BF10E543D3C3F1A6EB6F7B38D657C1911F382AE5CC764DD35F7FC16B8C0705D75F000000FFFF0300504B030414000600080000002100F660B441B807000011220000';
wwv_flow_imp.g_varchar2_table(101) := '13000000786C2F7468656D652F7468656D65312E786D6CEC5ACD8F1BB715BF07C8FF40CC5DD6CCE87B6139D0A737F6EE7AE1955DE4484994865ECE704052BB2B14010AE7D44B810269D14B81DE7A288A06688006B9E48F3160234DFF883C72469AE18A8A';
wwv_flow_imp.g_varchar2_table(102) := 'BDFE409262772F33D4EF3DFEE6BDC7C7378F73F793AB98A10B2224E549D70BEEF81E22C98CCF69B2EC7A4F26E34ADB4352E1648E194F48D75B13E97D72EFE38FEEE20315919820904FE401EE7A9152E941B52A67308CE51D9E92047E5B70116305B76259';
wwv_flow_imp.g_varchar2_table(103) := '9D0B7C097A63560D7DBF598D314D3C94E018D43E5A2CE88CA08956E9DDDB281F31B84D94D4033326CEB46A624918ECFC3CD008B9960326D005665D0FE699F3CB09B9521E62582AF8A1EBF9E6CFABDEBB5BC507B910537B644B7263F397CBE502F3F3D0CC';
wwv_flow_imp.g_varchar2_table(104) := '2996D3EDA4FE286CD783AD7E03606A17376AEBFFAD3E03C0B3193C69C6A5AC336834FD7698634BA0ECD2A1BBD30A6A36BEA4BFB6C339E834FB61DDD26F4099FEFAEE338E3BA361C3C21B50866FECE07B7ED8EFD42CBC0165F8E60EBE3EEAB5C2918537A0';
wwv_flow_imp.g_varchar2_table(105) := '88D1E47C17DD6CB5DBCD1CBD852C383B74C23BCDA6DF1AE6F00205D1B08D2E3DC582276A5FACC5F8191763006820C38A2648AD53B2C03388E25EAAB844432A5386D71E4A71C2250CFB611040E8D5FD70FB6F2C8E0F082E496B5EC044EE0C693E48CE044D';
wwv_flow_imp.g_varchar2_table(106) := '55D77B005ABD12E4E537DFBC78FEF58BE7FF79F1C5172F9EFF0B1DD165A4325596DC214E9665B91FFEFEC7FFFDF577E8BFFFFEDB0F5FFEC98D9765FCAB7FFEFED5B7DFFD947A586A85295EFEF9AB575F7FF5F22F7FF8FE1F5F3AB4F7049E96E1131A1389';
wwv_flow_imp.g_varchar2_table(107) := '4EC8257ACC637840630A9B3F998A9B494C224C2D091C816E87EA918A2CE0C91A3317AE4F6C133E1590655CC0FBAB6716D7B348AC1475CCFC308A2DE031E7ACCF85D3000FF55C250B4F56C9D23DB95895718F31BE70CD3DC089E5E0D12A85F44A5D2A0711';
wwv_flow_imp.g_varchar2_table(108) := 'B1689E329C28BC24095148FFC6CF09713CDD67945A763DA633C1255F28F419457D4C9D2699D0A9154885D0218DC12F6B174170B5659BE3A7A8CF99EBA987E4C246C2B2C0CC417E429865C6FB78A570EC5239C1312B1BFC08ABC845F26C2D6665DC482AF0';
wwv_flow_imp.g_varchar2_table(109) := 'F492308E467322A54BE69180E72D39FD2186C4E674FB315BC73652287AEED27984392F2387FC7C10E1387572A64954C67E2ACF2144313AE5CA053FE6F60AD1F7E0079CEC75F7534A2C77BF3E113C810457A6540488FE65251CBEBC4FB8BD1ED76C81892B';
wwv_flow_imp.g_varchar2_table(110) := 'CBF4446C65D79EA0CEE8E8AF9656681F11C2F0259E13829E7CEA60D0E7A965F382F48308B2CA217105D6036CC7AABE4F88843249D735BB29F2884A2B64CFC892EFE173BCBE9678D63889B1D8A7F904BC6E85EE54C062745078C466E765E00985F20FE2C5';
wwv_flow_imp.g_varchar2_table(111) := '699447127494827BB44FEB6984ADBD4BDF4B77BCAE85E5BF375963B02E9FDD745D820CB9B10C24F637B6CD04336B8222602698A22357BA0511CBFD8588DE578DD8CA29B7B0176DE106288CAC7A27A6C9EB8A9F132C04BFFC796A9F0F56F5B815BF4BBDB3';
wwv_flow_imp.g_varchar2_table(112) := '2FAF1C5EAB72F6E17E85B5CD10AF925302DBC96EE2BA2D6D6E4B1BEFFFBEB4D9B7966F0B9ADB82E6B6A071BD827D9082A6A861A0BC295A3DA6F113EFEDFB2C2863676ACDC89134AD1F09AF35F3310C9A9E94694C6EFB80690497FA7960020BB714D8C820';
wwv_flow_imp.g_varchar2_table(113) := 'C1D56FA88ACE229C427F28305DCCA5CC552F254AB984B6911936FD54724DB7693EADE2633ECFDA9DA6BFE46726945815E37E031A4FD938B4AA54866EB6F241CD6F43DDB05D9A56EB868096BD0989D26436899A83446B33F81A12BA73F67E58741C2CDA5A';
wwv_flow_imp.g_varchar2_table(114) := 'FDC6553BA6006A5BAFC07B3782B7F5AED7A8678CA0230735FA5CFB2973F5C6BBDA39EFD5D3FB8CC9CA1100ADC55D4F7734D7BD8FA79F2E0BB537F0B445C238250B2B9B84F19529F064046FC3797496FBEE3F157037F575A770A9454F9B62B31A0A1AADF6';
wwv_flow_imp.g_varchar2_table(115) := '87F0B54E22D772034BCA998225E812D678088BCE43339C76BD05F48DE1324E2178A47EF7C26C09872F3325B215FF36A92515520DB18C328B9BAC93F927A68A08C468DCF5F4F36FC38125268964E43AB0747FA9E442BDE07E69E4C0EBB697C9624166AAEC';
wwv_flow_imp.g_varchar2_table(116) := 'F7D288B674760B293E4B16CE5F8DF8DB83B5245F81BBCFA2F9259AB295788C21C41AAD407B774E251C1F0499ABE714CEC3B699AC88BF6B3B539EFDAD43AE221F63964638DF52CAD93C839B0D654BC7DC6D6D50BACB9F190CBA6BC2E952EFB0EFBCEDBE7E';
wwv_flow_imp.g_varchar2_table(117) := 'AFD6962BF6C74EB1695A69456F9BEE6CFAE176F912AB6217B55865B9FB7ACEED6C921D04AA739B78F7BDBF44AD98CCA2A619EFE6619DB4F3519BDA7BAC084ABB4F738FDDB69B84D3126FBBF583DCF5A8D53BC4A6B034816F0ECECB67DB7CFA0C92C7104E';
wwv_flow_imp.g_varchar2_table(118) := '11572C3BED6609DC99D2323D15C6B7533E5FE7974C668926F3B92E4AB354FE982C109D5F75BDD05539E687C77935C012409B9A1756D856D059EDD9827AB3CB45B305BB15CECAD86BF5AA2DBC95D81CB36E854D6BD1455B5D6D4ED475AD6E66D60ECB9EDA';
wwv_flow_imp.g_varchar2_table(119) := 'A4616329B8DAB522B4C90586D2393BCCCD722FE4992B9557DA7085568276BDDFFA8D5E7D10360615BFDD1855EAB5BA5F69377AB54AAFD1A805A346E00FFBE1E7404F4571D0C8BE7C18C369105BE7DF3F98F19D6F20E2CD81D79D198FABDC7CE35035DE37';
wwv_flow_imp.g_varchar2_table(120) := 'DF4004E1FE6F20C091402B1C05F5B0170E2A8361D0ACD4C361B3D26ED57A9541D81C863DD8B49BE3DEE71EBA30E0A03F1C8EC78DB0D21C00AEEEF71A955EBF36A834DBA37E380E46F5A10FE07CFBB982B7189D73735BC0A5E175EF47000000FFFF030050';
wwv_flow_imp.g_varchar2_table(121) := '4B030414000600080000002100F8A57941F5030000680B00000D000000786C2F7374796C65732E786D6CB456DB6EE336107D2FD07F2088BE2ABAD8F2DAAEE46D1C47D805B6C102C902058A3ED0126513E145A068C7DEA2FFDE212559CA6E9CA469AB0749';
wwv_flow_imp.g_varchar2_table(122) := '1C7266CECC190E99BC3F088EF654D74CC9148717014654E6AA607293E22F779937C5A8364416842B49537CA4357EBFF8F187A436474E6FB7941A0426649DE2AD31D5DCF7EB7C4B05A92F544525CC944A0B6260A8377E5D694A8ADA2A09EE474130F10561';
wwv_flow_imp.g_varchar2_table(123) := '123716E6227F8D1141F4FDAEF272252A62D89A71668ECE1646229F7FDC48A5C99A03D4433826393A84131DA183EE9C38E9777E04CBB5AA55692EC0AEAFCA92E5F47BB8337FE693BCB70496DF66298CFD207A14FB41BFD1D2D8D774CF2C7D7891C89DC884';
wwv_flow_imp.g_varchar2_table(124) := 'A951AE76D2009D27116A663E16209C8C316A58B95205E4E9F79FBC701C04B33F8AC217C23FC2F3F32FD85F247E6B6E91944AF65641DD25717E2FD583CCEC54E3CAAE5A24F557B4271C24A1B5912BAE34325012E0C9492411B45971591955A31BA2B57AB0';
wwv_flow_imp.g_varchar2_table(125) := '6B4B22183F36739115B8526A170B06C43A548D9BE6BDB3AB9E7118588DFFD4E3FA058FFFAF43174F9353BD59A738CB02F73CF6FA81F23D352C27837CF98E434832E3FC54202328102B5824B0970CD53283016AFFEF8E15702661DB3766DCBA17566F3439';
wwv_flow_imp.g_varchar2_table(126) := '8651FC7A855A715658149B2B57296D54D7EE716606C8A0241BFFEE532F92B5D205F4AEAEDE2330D4881609A7A501AA34DB6CEDD7A80ADE6B650CECEF455230B25192705BE59DC650137A1EB4B7149B2DB4A7AE8A5B6C13F7386CD649EBE3951A0E8F83F3';
wwv_flow_imp.g_varchar2_table(127) := '4A0500DEE17EA54613E4D331B6C142EA72CAF9AD0DF2B7F251FE0EE5A057C06960CBC6B60DFB0B15D0FE36B96A0690C3734AE1592544AA8A1F6F76624D75E68E08E7C2496D11F6A3A5E3B81F5F72B69182DAFE06989CC267AD0CCD8D3BC2DC0EF187D135';
wwv_flow_imp.g_varchar2_table(128) := 'B10EC28C81D17F1E263A944FC7DB36D497D274D27F2A74D719DF90C506D3B3DAA39E8308A39E38E0A68BA841643BB9EDD1EDC891D08D3A12BAF180047BC8908E13B4559A7D0543F604B0BB03A3074DAA3B7A70A6ED763B94E7B30F00CF14D919ACD6A0E5';
wwv_flow_imp.g_varchar2_table(129) := '1AD81D94F4A3823E9502B2E7408A3F405BD39CC9FB2E7E8869BD63DC3069F99DBA53ABDB1CADCE8DAD503E48D840E19B82031CC5A1DF526ED6D80B89DB6C276450BA052DC98E9BBBD3648AFBFF5F69C17602F2D1AEFACCF6CA381329EEFF3FD9EE164E2C';
wwv_flow_imp.g_varchar2_table(130) := '64C8F0A71A9A117CD14EB314FF79BD7C375B5D6791370D96536F3CA2B1378B972B2F1E5F2D57AB6C1644C1D55F836BD1BFB814B95B1CD01A8EE73587AB936E836DC1DFF6B2140F060D7CD74901F610FB2C9A0497711878D92808BDF1844CBDE964147B59';
wwv_flow_imp.g_varchar2_table(131) := '1C46ABC978791D67F1007BFCC6CB53E08761730DB3E0E3B961824269745C750C0DA540120C9F09C2EF98F0FB2BF2E26F000000FFFF0300504B0304140006000800000021005E0F6221370500004710000014000000786C2F736861726564537472696E67';
wwv_flow_imp.g_varchar2_table(132) := '732E786D6C8C584B6FDB4610BE17E87F58E850B487444E10144D6B3BA528CA56C4874A5149DD8B3022C7E456E42EBB5CCA917F7D878E9D149C35D28B04CDCCCE7BBE9DD5F9BB4F4D2D8E683AA9D5C5E4D5CBB3894095EB42AAF262B2CD162F7E9988CE82';
wwv_flow_imp.g_varchar2_table(133) := '2AA0D60A2F2627EC26EF2EBFFFEEBCEBACA0B3AABB9854D6B6BF4EA75D5E6103DD4BDDA222CEAD360D58FA69CA69D71A84A2AB106D534F5F9F9DFD3C6D40AA89C875AF2CD97D4B767B25FFE9D17FA4BC793BB93CEFE4E5B9BD4C3E04E9DABB898238DBCD';
wwv_flow_imp.g_varchar2_table(134) := 'BD2C389FDACBF3E9C0FBCC275E9A84E16E9379D97633E6FEF77476B366A7FD641B67E9CDF85810ADC3E4260876CBF9B3ACD88B98BA2C48A365EC65CB24763B1BA49B24F6C25D1079CB70E7CDE769B0614E7FB1EE5DA541F06CE4CB78992D49D7559A6C36';
wwv_flow_imp.g_varchar2_table(135) := '3B2F1A42D985FED8E1EB7417061979B6DB500EC7DC65BC48D2289893CC951732EE66F7E6ECD56A4CF61F2C66DE9FBB9BC04B7771903D9A1F0BA6C13A49B35D1A2C8234887D47FAA3213C96813FC082192BDBE8DE56C2BB35328731CF330D2AC9C8B3BE2E';
wwv_flow_imp.g_varchar2_table(136) := 'C170FA0AEEE1500DADCD8CB4D49A2CDE7BCC2B9162DBEF6B99B32368F6DCC4D2604D9333168ED15668064E37665DF5D08C6911D4853C22937D0F2DF77DA90AEEC71A4D3FD6BAAE642DDB562AAED8DBF7625EC15E32EF0C628EACB9B42AC58A3EC68C0CE4';
wwv_flow_imp.g_varchar2_table(137) := '9D23BB842CD06AC3F4787D671D75DAB2D65BF577202D2F81C212EA3139E8AC7674C55A1BDB3BC4AF7BF2CE9CC65A1652B92AE95752B186F34141C1A8EB1E8DD52295B91E2BE790B5B993F6FE738B304F0C285E83ADC7E66A069571F471509E5A96BB6567';
wwv_flow_imp.g_varchar2_table(138) := '0059EA96476D4EC2D7D0B103EFB529786943DC83D26C74226D74CEC38E65898E7A278DA367A02FA4F00CF5241FFB9A8C3AC69E46CFF46C6866BA236141B327AED1DC63A98FAE129E5AC7D950DAAA77D98A20C7C2D565A9A660B86F69DF759C9AF5E680AC';
wwv_flow_imp.g_varchar2_table(139) := 'F396166A46F48D06CB35105258DE78DAD5B99B5A1FE1C0550C74178ACE5135600E0CCAB4B903E6DEE60E0B646D30C3BA943D83B7B0FF84CD5EF786E1C78A40828543B906066614389C5C29AD40BAA27F801AA81D88ADA88EE8D014E39DF80BC90C87F335';
wwv_flow_imp.g_varchar2_table(140) := 'E5D1798D1829425007C74555A2B28EB69B19B8976C0C09646A0696BEAE75E39886083FB910C6F465CFEBF40115DEF73428E3B286608F3C39DBC30028CC9550EE4FFCD60555D6506057B14B04692D54AC67BCDA89065715A1E958C50A15B718416FA4957C';
wwv_flow_imp.g_varchar2_table(141) := 'E43F48B48A5FABBEA6A20D78CCEB43D0BB07F937C7A1CC48250B28C40FD0B4BF894CEFA164704EC00BB4063B728A22A3E0A9F096966DC64F3C074924B7B72F3A74DC76B4B30F378158C3690F399BCC8D2C9548949869C553E2EBA69184415A3900D2214F';
wwv_flow_imp.g_varchar2_table(142) := 'FD80E2DA8FE86960F9E5E883118B9A56FBB1FF093D04C40B116B01F910B2B070E0B8F028F5519B83904AB44697063BE6D8A3D81A69C3A1852368DA5A9F10E97E521DB9F58CED27F14729B1A047C9374467C3945362BDE26FDA4868A7B4D38FAFD9C63772';
wwv_flow_imp.g_varchar2_table(143) := '8756E41F573F9133758D0FB17EC3C895CFAAFDA8F1AB8A4E7804143947FF5A77585062177D5D0B833941B6A32A4F526B307457FC0FC1982AF4A80DF6359281A5B268149D8596CA72E4DB95FF64849F0D876D8CDE778AB63A820DCB0AFAE5EC56156884AD';
wwv_flow_imp.g_varchar2_table(144) := 'A8EA95AED9BAFC45EEA9864A5BA1F776C0A2E78529C1CFA666936C53FE10A14132543E41A85868F6F278E25295CCC3FCF2DD9D97F43A656D30ACFE6362700411117A190645163BFB7B494FE5FA65AE59E3C6634583F898B6065A00C48C9A80BEF39C2DF5';
wwv_flow_imp.g_varchar2_table(145) := '73A40D484479087D59D58E87CF03560C502112EAB3164EC3487CB532A53F022EFF050000FFFF0300504B0304140006000800000021003B6D324BC10000004201000023000000786C2F776F726B7368656574732F5F72656C732F7368656574312E786D6C';
wwv_flow_imp.g_varchar2_table(146) := '2E72656C73848FC18AC2301445F703FE43787B93D6850C43533722B855E70362FADA06DB9790F714FD7BB31C65C0E5E570CFE5369BFB3CA91B660E912CD4BA0285E4631768B0F07BDA2DBF41B138EADC14092D3C9061D32EBE9A034E4E4A89C79058150B';
wwv_flow_imp.g_varchar2_table(147) := 'B1855124FD18C37EC4D9B18E09A9903EE6D949897930C9F98B1BD0ACAA6A6DF25F07B42F4EB5EF2CE47D57833A3D5259FEEC8E7D1F3C6EA3BFCE48F2CF84493990603EA24839C845EDF2806241EB77F69E6B7D0E04A66DCCCBF3F6090000FFFF0300504B';
wwv_flow_imp.g_varchar2_table(148) := '03041400060008000000210091C33913D00000004001000023000000786C2F776F726B7368656574732F5F72656C732F7368656574322E786D6C2E72656C7384CFC14A03311006E0BBE03B84B9BBD97A10299B6D0F2AF4E045EA030CC96C363499846494';
wwv_flow_imp.g_varchar2_table(149) := 'F6ED8D07C182E0F1E767BE9F9976E714D527D516321BD80C2328629B5D606FE0FDF872F708AA09B2C398990C5CA8C16EBEBD99DE28A2F4A3B686D25457B8195845CA56EB66574AD8865C887BB3E49A507AAC5E17B427F4A4EFC7F141D7DF06CC57A63A38';
wwv_flow_imp.g_varchar2_table(150) := '03F5E036A08E97D297FFB7F3B2044B4FD97E2462F96342AF5DAA31F0A9A3583D898184214ADE0A35D9FBEF30D89C7EEAD7ECFAF2F359A83246D0F3A4AFFE9EBF000000FFFF0300504B030414000600080000002100CB840626BE01000034150000270000';
wwv_flow_imp.g_varchar2_table(151) := '00786C2F7072696E74657253657474696E67732F7072696E74657253657474696E6773312E62696EEC94BF6ADB5014C63F5B4D63BCD48640970C2163B0C1C6729A6C0996D238489691E4E0D5C40A085CC94832A62D1D4A1F224B5F259047F00364EE5042';
wwv_flow_imp.g_varchar2_table(152) := '1FA04BFB5DD5A6A598E04097C2B9E2DCF3E77E3E927EC8C746882B248891D2AE91610F7DE621A23CCE585515036758B70ACFB4E7F718EE68F502D4F5B51C97C6F42F302C16E987458DBB8580DD32EEC9DA2E4F2B169672E58B34E57F70BDEE7AFA9F9D8C';
wwv_flow_imp.g_varchar2_table(153) := '6E6FB08F056A5AAD7A73EB1D3F7697ADFCB097F7FA078F282DFE4302ABEF6A93475F50E4D9FE85D2567087F768E0083AFF250D34B99FA20E138768B156A71978C5AB4E4D8B75935183B9CEBC49DF61D6423BCF3EB0A36B7A86656110854990AAA83F9A06';
wwv_flow_imp.g_varchar2_table(154) := '8917BE0B6099BE6FBA70923088B25116C611FA8EEBBBA75D1F6E90C693595E63E84C55D444279EC4891D8F835FD1FAB7AB55814BDDB0570C3E97A7FBBB943ED034DAF78253D2BFCCED4FDFB6CF5FDEB53FAAF7B7966728FDEEA9B42A3F587A959FD02E55';
wwv_flow_imp.g_varchar2_table(155) := '5E0139C49C3733BCE12C501366C0B9A3A6421F234629E63C4F30A6F86FA5C3B368436D873DDE62CAFE1E7FA1EEA7265AC69A2C2120048480101002424008080121200484801010024240086C42E027000000FFFF0300504B030414000600080000002100';
wwv_flow_imp.g_varchar2_table(156) := 'D899DA45F70000004301000019000000646F634D657461646174612F4C6162656C496E666F2E786D6C54D0CF6A84301006F05709B9C724AE1A95D585DE0ADB539F6012C76E207F16335D5A4ADFBDDA537B1B3E981FDFCCF9F211037BE0567C4E13D795E2';
wwv_flow_imp.g_varchar2_table(157) := '0C93CB8B4F6F137FA755F49C1582B440C80927FE89855FE6B30B368C012C86AB2FC4762495F108277E23BA8F521677C308A58ADE6DB9E4952A97A3CCEBEA1DCA5AD54A467FBF1EC20B122C40C0FFB2CC2F13FFEAEBD60D6DBD0A3D344634460F6218D008';
wwv_flow_imp.g_varchar2_table(158) := '635D0BA6539D82FEFB680C36E0BEA0398B48B7BC8FAFBFA5B765AFEF099F0FADC1DA75AA6D84D1CE8AA65FB5B04BE7C40906A35A7060B4DD35971361A2274F65E227CE368CF971E8FB6FE47C96FF6F9F7F000000FFFF0300504B03041400060008000000';
wwv_flow_imp.g_varchar2_table(159) := '21009EFE195D470100006B02000011000801646F6350726F70732F636F72652E786D6C20A2040128A00001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(160) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(161) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008C';
wwv_flow_imp.g_varchar2_table(162) := '925F4BC33014C5DF05BF43C97B9BA4934D4ADB81CA5E743070A2F81692BBAED8FC218976FBF6A6EDACD5F9E06372CEFDE59C4BF2E54136D10758576B55209A101481E25AD4AA2AD0D376155FA3C879A6046BB482021DC1A1657979917393716D6163B501';
wwv_flow_imp.g_varchar2_table(163) := 'EB6B70512029977153A0BDF726C3D8F13D48E692E05041DC692B990F475B61C3F81BAB00A784CCB104CF04F30C77C0D88C4474420A3E22CDBB6D7A80E0181A90A0BCC334A1F8DBEBC14AF7E740AF4C9CB2F647133A9DE24ED9820FE2E83EB87A34B66D9B';
wwv_flow_imp.g_varchar2_table(164) := 'B4B33E46C84FF1CBFAE1B1AF1AD7AADB150754E68267DC02F3DA961BCBAA238BEE99D1DAE678A2745B6C98F3EBB0F05D0DE2E6F8DB7C6E08E4BEC88007118568D950E44B799EDDDE6D57A84C493A8F298DE9624B16597A95CDC86BF7FE8FF92EEA70214F';
wwv_flow_imp.g_varchar2_table(165) := '29FE414C4947246946A7C42F4099E3B3EF517E020000FFFF0300504B030414000600080000002100A29BD0DDAA0100005F03000010000801646F6350726F70732F6170702E786D6C20A2040128A000010000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(166) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(167) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(168) := '0000000000000000000000000000000000000000000000000000000000000000000000009C93C16EDB300C86EF03F60E86EE8DDC662886405651A41D3AA04382C5EDCEAC4CC7426449901423D9D38F8E91C4697BDA8DE44FFCF8484AE26ED79AACC310B5';
wwv_flow_imp.g_varchar2_table(169) := 'B305BB9EE42C43AB5CA5EDBA602FE58FABEF2C8B096C05C6592CD81E23BB935FBF8865701E43D21833B2B0B1604D4A7EC679540DB61027245B526A175A489486357775AD153E38B56DD1267E93E7B71C77096D85D5953F19B2C171D6A5FF35AD9CEAF9E2';
wwv_flow_imp.g_varchar2_table(170) := '6BB9F7042CC5BDF7462B4834A5FCA55570D1D5297BDC2934828F4541742B54DBA0D35EE6828F53B15260704EC6B2061351F073413C21F44B5B820E518A2ECD3A54C9852CEABFB4B61B96BD41C41EA7601D040D361156DF362487D8F89882FCE3C2263688';
wwv_flow_imp.g_varchar2_table(171) := '290A4E0D43F1108E7BC7B1FE26A787060A2E1B7B830184844BC452278371512F21A44F88A763E203C3C03BE02C17BFCBECA755BAA2436625B6DE40A2859C794FD1E30E48FD5C7B766EB3F51FE73CAC8E88DF31CE5DEBC1EEE52280EA1D8FB978D676135F';
wwv_flow_imp.g_varchar2_table(172) := '7CE91E88E2789CCBA2583510B0A27B9E8E772A8827BA4B30BDC9BC01BBC6EAD8F351E89FD2EBF05FE4F5ED249FE6F44A4635C1CF3F43FE030000FFFF0300504B01022D0014000600080000002100A676479E9E0100008606000013000000000000000000';
wwv_flow_imp.g_varchar2_table(173) := '00000000000000005B436F6E74656E745F54797065735D2E786D6C504B01022D0014000600080000002100311D89CD22010000DE0200000B00000000000000000000000000D70300005F72656C732F2E72656C73504B01022D0014000600080000002100';
wwv_flow_imp.g_varchar2_table(174) := 'BE21B291EF030000F30900000F000000000000000000000000002A070000786C2F776F726B626F6F6B2E786D6C504B01022D0014000600080000002100DE09FD2802010000D40300001A00000000000000000000000000460B0000786C2F5F72656C732F';
wwv_flow_imp.g_varchar2_table(175) := '776F726B626F6F6B2E786D6C2E72656C73504B01022D0014000600080000002100D429861567080000101900001800000000000000000000000000880D0000786C2F776F726B7368656574732F7368656574312E786D6C504B01022D0014000600080000';
wwv_flow_imp.g_varchar2_table(176) := '0021001D84FB62A3090000731E0000180000000000000000000000000025160000786C2F776F726B7368656574732F7368656574322E786D6C504B01022D00140006000800000021003FF59098C20600006D2800001800000000000000000000000000FE';
wwv_flow_imp.g_varchar2_table(177) := '1F0000786C2F776F726B7368656574732F7368656574332E786D6C504B01022D0014000600080000002100F660B441B8070000112200001300000000000000000000000000F6260000786C2F7468656D652F7468656D65312E786D6C504B01022D001400';
wwv_flow_imp.g_varchar2_table(178) := '0600080000002100F8A57941F5030000680B00000D00000000000000000000000000DF2E0000786C2F7374796C65732E786D6C504B01022D00140006000800000021005E0F622137050000471000001400000000000000000000000000FF320000786C2F';
wwv_flow_imp.g_varchar2_table(179) := '736861726564537472696E67732E786D6C504B01022D00140006000800000021003B6D324BC100000042010000230000000000000000000000000068380000786C2F776F726B7368656574732F5F72656C732F7368656574312E786D6C2E72656C73504B';
wwv_flow_imp.g_varchar2_table(180) := '01022D001400060008000000210091C33913D00000004001000023000000000000000000000000006A390000786C2F776F726B7368656574732F5F72656C732F7368656574322E786D6C2E72656C73504B01022D0014000600080000002100CB840626BE';
wwv_flow_imp.g_varchar2_table(181) := '0100003415000027000000000000000000000000007B3A0000786C2F7072696E74657253657474696E67732F7072696E74657253657474696E6773312E62696E504B01022D0014000600080000002100D899DA45F7000000430100001900000000000000';
wwv_flow_imp.g_varchar2_table(182) := '0000000000007E3C0000646F634D657461646174612F4C6162656C496E666F2E786D6C504B01022D00140006000800000021009EFE195D470100006B0200001100000000000000000000000000AC3D0000646F6350726F70732F636F72652E786D6C504B';
wwv_flow_imp.g_varchar2_table(183) := '01022D0014000600080000002100A29BD0DDAA0100005F03000010000000000000000000000000002A400000646F6350726F70732F6170702E786D6C504B050600000000100010004A0400000A4300000000';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(12834511281594398707)
,p_file_name=>'PORT Incident Template.xlsx'
,p_mime_type=>'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261120072118Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072118Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/port_transaction_template_xlsx
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '504B030414000600080000002100AE5DA44A8E01000012060000130008025B436F6E74656E745F54797065735D2E786D6C20A2040228A0000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(2) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(3) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(4) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(5) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(6) := '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CC54C16A1B3110BD17F20F8BAE6157760A2114AF7D485A08A48DA1E9074C56';
wwv_flow_imp.g_varchar2_table(7) := 'B35E61AD243413D7FEFBCCCA7629C5751262682F125ACDBCF77646F326B375EF8A1526B2C1D76A5C8D5481BE09C6FA45AD7E3C7C29AF54410CDE800B1E6BB54152B3E9D987C9C326221592EDA9561D73FCA435351DF6405588E8E5A60DA90796635AE808';
wwv_flow_imp.g_varchar2_table(8) := 'CD1216A82F46A34BDD04CFE8B9E401434D2737D8C293E3E2F35A3E6F952474A48AEB6DE0C0552B88D1D9065894EA95377FB0943B864A32730C7536D2B9C850FA20C370F377825DDEBD94265983C51C127F835E64E8B5D33F435A3E86B0AC8E831C5019DA';
wwv_flow_imp.g_varchar2_table(9) := 'D6366842F3D44B052A8A09C15087C8BDABF25EF560FD5EF711FE1C4C3A6FE3130B19FE2F03BF51C7C57FA2E3E33FD2C1F2FE51E7F5FD2DC9302F348078E3904EFD0C33E84BCC1D2434DF3989539C5CC0EFD8C774C81C7D4506030CFA0E1ED1DDFA36BCA2';
wwv_flow_imp.g_varchar2_table(10) := '1A3D95DB41AC1A07445666327B861B307E99C6A1E113C6790A91C4C312BEBDEE7B931AB2CB284098D8E2EB18C5FFDEDD681C1CD6A039C0ADB3A34F9F010000FFFF0300504B030414000600080000002100311D89CD22010000DE0200000B0008025F7265';
wwv_flow_imp.g_varchar2_table(11) := '6C732F2E72656C7320A2040228A00002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(12) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(13) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(14) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(15) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(16) := '00000000000000000000000000000000000000000000000000000000AC92D14A03311045DF05FF21E4BD3BDB5544A4DBBE88505010A91F304D66B7A149262451DBBF37AD165DA845D0C764EEDC9CB993C96CE3AC78A5980CFB568EAB5A0AF28AB5F17D2B';
wwv_flow_imp.g_varchar2_table(17) := '9F1777A36B295246AFD1B2A7566E29C9D9F4FC6CF2441673694A2B1392282E3EB5729573B801486A450E53C5817CA9741C1DE6728C3D04546BEC099ABABE82F8DD434E079E62AE5B19E7FA428AC5369497FFE20D8E326ACC088A238D422C64319B328B58';
wwv_flow_imp.g_varchar2_table(18) := '60EC29B752B37A2CD769AFA80AB584E340CD0F40CEA8C889BB5C2976C05D67D46ECCA686BA194E0ACA624AA608F6095A5C921D923C1C70EF77B5B9EFF814D1F8F7117D60DDB27A71E4F3912D7C821F145FF96C2CBC715C2F99D7A7582EFF93853699BC26';
wwv_flow_imp.g_varchar2_table(19) := '7D7A6118C2810806BF72FA0E0000FFFF0300504B030414000600080000002100575263AAEE030000F60900000F000000786C2F776F726B626F6F6B2E786D6CAC566D6FA33810FE7ED2FD07C4778A0D061254BA0A6FBAEADADD289B6DF7A44A950B4E830A';
wwv_flow_imp.g_varchar2_table(20) := '9833A64955ED7FBF310949DA9C56B9EE45098EEDE1F13333CF0C9C7F5A57A5F6CC445BF03AD0F119D23556673C2FEAC740FF364F8D91AEB592D6392D79CD02FD85B5FAA78BDF7F3B5F71F1F4C0F9930600751BE84B291BDF34DB6CC92ADA9EF186D5B0B3';
wwv_flow_imp.g_varchar2_table(21) := 'E0A2A212A6E2D16C1BC168DE2E199355695A08B966458B5ADF20F8E2140CBE5814198B79D655AC961B10C14A2A817EBB2C9A7640ABB253E02A2A9EBAC6C878D500C4435116F2A507D5B52AF32F1F6B2EE843096EAFB1A3AD057C5DF86104176B3809B68E';
wwv_flow_imp.g_varchar2_table(22) := '8EAA8A4CF0962FE419409B1BD247FE636462FC2604EBE3189C86444CC19E0B95C31D2BE17E9095BBC372F76018FD321A0669F55AF121781F447376DC2CFDE27C5194EC66235D8D36CD675AA94C95BA56D256267921591EE81E4CF98ABD59105D13764509';
wwv_flow_imp.g_varchar2_table(23) := 'BB36C236D6CD8B9D9CA742CBD98276A59C839007F840B7906523A42C41189352325153C9225E4BD0E1D6AF5FD55C8F1D2D39285C9BB1BFBB4230282CD017F80A579AF9F4A19D52B9D43A51067AE4DF7D6BC1FDBBA9A08F2F54FB93369C8BBB98AFEA9243';
wwv_flow_imp.g_varchar2_table(24) := 'A1DD1D28941E97C37FD028CD94E32678BE61B7F9FF3E0A4052F8830EA75268F0FF32BE825C7CA5CF9019C87FBE2DDC4B083DB6EFEB4CF8F8FED5C5681485C83542279D1824C4A9115A23D7F0BC304948128789477E8033C2F5334E3BB9DC265D41073A81';
wwv_flow_imp.g_varchar2_table(25) := '0C1F6D5DD3F5B08391DF15F99EC62BDA7E0C35BEBB0C7B3F94C3AABDDD146CD5EEE5A1A6DAFAB6A873BE0A74032B51BFBC9DAEFACDDB22974B70724C2C30D9ACFDC18AC72530C6D80129A91EA29805FA6B82481CA55E020120C8204E941A13C7B58C2871';
wwv_flow_imp.g_varchar2_table(26) := '934944701A47E39E917940A96FA440AD1FB5BA17FFF4CB6CAECD05AD5B9AA996A8CD59D5407764D0C455DFEDE3AE6BC257C78ACBBC97FE2140B2A670C3A1B97D606EA9A81C9A5F41843AD57477E8D01677E876AF9A816746CB0CAA4B0D3D8D3146D65859';
wwv_flow_imp.g_varchar2_table(27) := 'B0B5BC6A653F82B00B88072668E2A1313150623B06198D2D63446C880789ADC4F19238091D2508F5E4F1FF8FFEDBD7973F3CD214CB25151202993DC18370C616216D41C17DB84CE07B4836744621B281224941B8048F9111862E319C38B51D0FC751E2A4';
wwv_flow_imp.g_varchar2_table(28) := '7BB2CAFDC507BBDFC8ECEF665476D0195453E8E7BEBAA6DBD5DDE262B3B015C69B62F767B18AFBF6EE9F197E05EF410DA719A737271A469FAFE7D727DA5E25F3FBDBF454E3C975184F4EB79FCC6693BFE6C9F7E108F35F03FA3EE1312663642713C3B623';
wwv_flow_imp.g_varchar2_table(29) := '62102FF58C518A1CC3261E891C12261879FB8497ABECF963F9B6883928323A7C41D9763F957F05EE6FDFDEB496C9ED163CAEFAD2EB95AAE8F7F5B543BBF8070000FFFF0300504B030414000600080000002100DE09FD2802010000D40300001A00080178';
wwv_flow_imp.g_varchar2_table(30) := '6C2F5F72656C732F776F726B626F6F6B2E786D6C2E72656C7320A2040128A0000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(31) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(32) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000BC93CF6AC3300CC6EF83BD';
wwv_flow_imp.g_varchar2_table(33) := '83D17D71926E65943ABD8C41AF5BF7002651E2D0C43696F6276F3F9343BA40C92EA1178324FC7D3FD0A7FDE1A7EFC417066A9D5590252908B4A5AB5ADB28F838BD3E3C8320D6B6D29DB3A860408243717FB77FC34E73FC44A6F524A28A250586D9EFA4A4';
wwv_flow_imp.g_varchar2_table(34) := 'D260AF29711E6D9CD42EF49A63191AE97579D60DCA3C4DB732FCD58062A6298E958270AC36204E838FCEFF6BBBBA6E4B7C71E5678F96AF58C86F17CE6410398AEAD0202B985A24C7C92689C420AFC3E43786C99760B21BC3644B30DB3561C8E880D53B87';
wwv_flow_imp.g_varchar2_table(35) := '9842BAAC6AD65E82795A1586872E867E0A0C8DF592FDE39AF61C4F092FEE6329C777DA879CDD62F10B0000FFFF0300504B030414000600080000002100A6D3C5201E050000E90C000018000000786C2F776F726B7368656574732F7368656574312E786D';
wwv_flow_imp.g_varchar2_table(36) := '6CB4575B6F9C46147EAFD4FF30A551D33EB0C070A7EB8DB82A56932672DDF4A5523486D90519183A0C5EAFAAFCF79E81BD784394D8516AD90CCC9CF39DFB99E3E58BFBA6467794F7156B2F1463A12B88B6392BAA7673A1FC799DA99E827A41DA82D4ACA5';
wwv_flow_imp.g_varchar2_table(37) := '17CA8EF6CA8BD5F7DF2DB78CDFF625A5020142DB5F28A5105DA0697D5ED286F40BD6D1164ED68C3744C027DF687DC7292946A6A6D6B0AE3B5A43AA56991002FE180CB65E57394D583E34B4151308A73511A07F5F565D7F406BF2C7C03584DF0E9D9AB3A6';
wwv_flow_imp.g_varchar2_table(38) := '03889BAAAEC46E0455509307979B9671725383DDF786457274CFE117C39F791033EECF243555CE59CFD66201C8DAA4F3DC7C5FF335921F91E6F63F0AC6B0344EEF2A19C01314FE3A950CFB88854F60E65782394730E92E1E0C5571A1FC6B45919F7A49AA';
wwv_flow_imp.g_varchar2_table(39) := '26D83555CBB42235D4FD4475CDCC8EB2C48EB3C8FEA0AC964505119656214ED7174A680499A168ABE5983FEF2ABAED1FBC23416EFEA035CD0505198682647ADE30762B092F614B07C47E2490882417D51D8D695D033058DAFF33C9C052807694F0F0FD20';
wwv_flow_imp.g_varchar2_table(40) := '2D1B13FA2D47055D93A11631ABFFAA0A5182546F61D9A6816DE57076C5B62F69B529051C5A0BD81FB325287609ED73485F506B61DA5266CE6A10004FD4545087A05243EEC7753B8163284DCFF72CD305987CE8056B0E62F7FC1327787AE484F5C4E9EB8E';
wwv_flow_imp.g_varchar2_table(41) := 'D4AA173B99CA00FE19006B0F00EB01002F6C0BFB8EF705D12061140DEB81D37F1CA7B3E78475CF69E2C55EE9B9AADAE4AC314A091164B5E46C8BA07A20EC7D47642F320280FAB4B3C1CB923694C4230B44A187E4B85B194BED0E229EEF29A239053EA788';
wwv_flow_imp.g_varchar2_table(42) := 'E714E6394532A7B0CE29D239857D4E01593FD3F444A281ED87349D9C51804BDE91BA8255F64494B341669A234BEAEC08895D07E95057BD000925DB5EB6DD205ED3BE271BD897626133E59CF1879B1D8766098053B92151522438785DD614949604456BA0';
wwv_flow_imp.g_varchar2_table(43) := '194F0ACEBA826DDBC5B1C6221C44866E79B62B4374680ABEEE66596224AA136347B592D857436CBA6A1C467164BA561825BE6C0AF23A196A62AC2E7F4F2EAFD2F8FA67E5F92B28F3A1EB9FFFF02C7C860378D8CA2F4BED48B9D4CECD9EB9E19B994E1AE9';
wwv_flow_imp.g_varchar2_table(44) := '6A54B5A86639A9A1CA3887CB7477323EC5413A375ECFF4C871E258F5623D552DC78E54CF8C3DD5B563DFCD3C3331EDE483ACF28FE247EA9A6DA39AB4B7C7683D2D84692B289F4510A4D005CA0631708AE4478F08BCB54CA051222D4E06C53888E706611B';
wwv_flow_imp.g_varchar2_table(45) := '478697DA2AB4735DB5A2CC537D3774D52484CD1442E963EB7F3488B43B448AA292F90861A8DA6908191BFF0D1BC4C7169FCCC9305C32B3E4CC9C24CB0CCB50A125417C32C8CB30C6B69A26BA61E8496A678EFB2973A6FADA96ACA60A82798813C1A0F56C';
wwv_flow_imp.g_varchar2_table(46) := '600A02BF5F97042EECA727DF29686FDF5C5DA3CB048179685B567989766C405B02392898F400220F4BF364668883706E66A8EBBEA39B89EA45165CCCA117A951E4DAAA0F779A65F991EDC5F8AC06F5A754D9376B369CE60C06D61D6AA82859F1B95E93E0';
wwv_flow_imp.g_varchar2_table(47) := '2099DB19F989EF196108865910CED48721D74DB01A65B693DA21DCB0C6237A4D247B4DF4CCFD42AFF9A8F9C025DF41777D4DF8A682DE5CD3F53804B80AE2D39CA02FE05DB04E8E06F2BEBD6102AEFAC35709F333851482B14181B03348A3E9039AC37496';
wwv_flow_imp.g_varchar2_table(48) := '8D9BAB252B8A9723F1EA27D274BFBE1A9F4AD809D62BE3BBA18FCB6FFAF88362D6AEAB0266920A2A46456F38C96B8AAE682F7825872AF477DA7435DB51E8066FDA7A3761FCF8FE1ED893F74BED244F8ADE6B3189DED3EC39BEB522A3E883D5DAB913B4E3';
wwv_flow_imp.g_varchar2_table(49) := '3F29ABFF000000FFFF0300504B0304140006000800000021009CE7BBEBC3050000FD0F000018000000786C2F776F726B7368656574732F7368656574322E786D6CAC576D8F9B4610FE5EA9FF614BA3A6FD8081E5C5E0FA1CF1AA9C9A34D1F59A7EA914ED';
wwv_flow_imp.g_varchar2_table(50) := 'C1DA46072C5D96F35955FE7B67C1C636BE244E9AE86230CC3CF33CB3B3B3E3F98BC7B2400F943739ABAE1463A22B885629CBF26A75A5FC799BA8AE821A41AA8C14ACA257CA9636CA8BC5F7DFCD378CDF376B4A050284AAB952D642D4334D6BD2352D4933';
wwv_flow_imp.g_varchar2_table(51) := '6135ADE0CD92F19208F8CA575A53734AB2CEA92C34ACEB8E5692BC527A8419BF04832D97794A2396B625AD440FC2694104F06FD679DDECD1CAF412B892F0FBB6565356D600719717B9D876A00A2AD3D9F5AA629CDC15A0FBD1B0488A1E39FC61F86FEEC3';
wwv_flow_imp.g_varchar2_table(52) := '74CFCF229579CA59C3966202C85ACFF95CBEA7791A4907A473FD17C11896C6E9432E17F00085BF8E92610F58F800667E25983380C974F1599B6757CABFD8C486E57BBE8AFD5857AD447754CFB44D55377CC3D21DD3B163FC4159CCB31C5658AA429C2EAF';
wwv_flow_imp.g_varchar2_table(53) := '14DF9825B6A22DE65DFDBCCBE9A639BA47B21CEF18BB972FAE218C0E080D2D682A0B0311B83CD09016050081B2E69F1E134B406D403CBEDFA3275D01BFE528A34BD2162264C55F7926D6B059DC89659B06B695FDBB1BB67949F3D55AC04B6B02CFBBEA98';
wwv_flow_imp.g_varchar2_table(54) := '65DB883629942BD09A989D88941510003E5199C3BE034A2579ECAE9B1E1CC356743DD732A70093B68D60E53EACE43C7842663B4FB81E3C3DDD91AC1AB195A50BE09F00B0760070DD03E0896D61CF713F131A2274A1E1BAF7F42EF374769E70DD799A78B2';
wwv_flow_imp.g_varchar2_table(55) := '237D4E55EB93D5AD52440459CC39DB20D82D0648AC89EC3DC60CA09E4E36E44ADAFAD2B873815568A0381E16C65C7B80154F7716C1B9053EB508CF2DCC538BE8DCC23AB588CF2DEC538BE409A607130DB40F0990957C71027027DA1A450B0063C88833D2';
wwv_flow_imp.g_varchar2_table(56) := '2BF165FDC86C598EA94F476A8F7D8D512AE2DEED90C213E650AE9733377B02A3E801600CCCBD1173897FC4DCD647CC8F7DCF98F7F18C914F72E27348D5892ED84597EBB29ED6051883AE91E650E21FE932C72B72EC3BE21FF7E13E524AB25D5C5C4A764F';
wwv_flow_imp.g_varchar2_table(57) := '7C1420008C81B83B5A10897F208EC765181DFB1AE33DD3C733F4F18A9C381D52D1AF48DFD6FB869141DB78478A1CAE724E40296B653776E43173F20A896D0D2DB3C81B0184D76C735DD5AD784D9B86ACE0B9DC9AF030E69CF1E3873587010200FFE84E1C';
wwv_flow_imp.g_varchar2_table(58) := '24D6140EAD94C15CB54525156B96A12598742F32CEEA8C6DAAC9700C45781619BAE5DA53D9C5F6E76468258E974491EAB886A75A218E5437D60DD50F75C3F62C7D1A0553794ECA09AB2D88B1B8FE3DBABE89C3DB9F95E7AFE0246CEBE6F90FCF82677806';
wwv_flow_imp.g_varchar2_table(59) := '1F53E597B93658CEB553D51FC9C266CD0AAA2098E438110C9AE80AE63741F9ED9AC0A8F1E5D9892B70EE72F0F6CDCD2DBA8E1030429B759EAED196B568432A81044324CB104182436B9707373B4A958F67FE79AAA6D3D8F3FDD85263270C55CB491C3588';
wwv_flow_imp.g_varchar2_table(60) := '435F8D4DD70B5D3749C2A81B29860440215D9E0C52146C1314A4BA1F0AE0CBAAA2D74DAAAD54964B41A44079D58FC6DD7872C75A500E55F3A4E804CF9273D1891D7A4610C6AA63E358B58269A27A4910AAD3C84A4CDFF2A240773EC8596154E1DF48CE88';
wwv_flow_imp.g_varchar2_table(61) := '2D822874829256B49C765F1A44E0AE62027511697628F810CFC27341A667F9716040998711ACE234F454DF4F4215F6866FF9769CE876F494A0FFB54D8F128E4829DB02AC0C2A580A4B94B69CC38FA1ED81788C67F13971C7C0616839584D8C2051ADD8B5';
wwv_flow_imp.g_varchar2_table(62) := '55D79D86AA1B19F6540FB19524FE53C4BF59AF391621413FD56C023C0BCE25784E14069E19AB76E48204D7C4AAAB27966A879187ED0843F7493EDF6C7CD96CFC67F6679ACDA8FBC0205C43777D4DF82A87DE5CD06537284F15C4FB595A9FC0BD60B51C9F';
wwv_flow_imp.g_varchar2_table(63) := 'E54C7AC7048CC3FB6F6BF84D49A139C168AD404361D063FA2F50FAFDBBA47BB898B32C7BD9192F7E2265FDEBABEE53F16BC11AA5BB37F4EEF29BDEFD4321AB967906737B0EC5A0A2379CA4054537B4113C4F05CDD0DF7159176C4B6983DE54C5B6C7F8F1';
wwv_flow_imp.g_varchar2_table(64) := 'FD23B847EFE7DA219E0CBD63D187DED9EC3CBE35912EF45EB5769A046DF8E1BEF80F0000FFFF0300504B0304140006000800000021005F74779034030000110A000018000000786C2F776F726B7368656574732F7368656574332E786D6C9C565D8FA230';
wwv_flow_imp.g_varchar2_table(65) := '147DDF64FF03E9BB42115188381975CDCEC3269BFD7CAE50A419A06C5B3F269BFDEF7B5B043F707675121529A7E7DCDBDEDBC3E4615FE4D6960AC9781921DC779045CB9827AC5C47E8FBB7656F8C2CA94899909C9734422F54A287E9FB77931D17CF32A3';
wwv_flow_imp.g_varchar2_table(66) := '5459C050CA08654A55A16DCB38A305917D5ED1129EA45C1444C1AD58DBB2129424665291DBAEE3F8764158896A8650DCC2C1D394C574C1E34D414B5593089A1305F1CB8C55B2612BE25BE80A229E37552FE64505142B9633F562489155C4E1D3BAE482AC';
wwv_flow_imp.g_varchar2_table(67) := '72C87B8F3D125B7B011F17BE8346C68C77940A160B2E79AAFAC06CD73177D30FECC02671CBD4CDFF261AECD9826E99DEC02395FBB690F0B0E5728F64833792F92D995E2E116E5812A1DFEE7034F37D27E82DDCE5B2E73D8E16BD60E98F7B43DF1BCCE681';
wwv_flow_imp.g_varchar2_table(68) := '33FF301FFF41D349C26087755696A069841E7138C31EB2A71353403F18DDC993FF96AEC715E7CFFAC113E8384021694E635D191681CB96CE699E0313A4267FD5A4AE26B45BC6D3FF0DFBD254F067612534259B5C7DE1BB8F94AD3305EDE2F58790992E8D';
wwv_flow_imp.g_varchar2_table(69) := '3079595019434D82747F30D4BC31CF81047EAD82E9E6829A227B73DDB144651172837EE0F82E70C41BA978F1B31EC687C9F53488D64C83EB61DAC0E98F5C7FF8CA44BB9635392D8822D389E03B0B8A0BF4654574ABE2502F4184605B6AE13A4703B99E0D';
wwv_flow_imp.g_varchar2_table(70) := 'A4A1291E35879907694A58E1EDD49DD85B58B6F8809875115E8BB02192361C1DC24938FFD6ADE3F590D5EAFA17BA5D0476AE0B43D6B70B6B70844E854717C25D04C6D78581E576610D3E171E5F087711F8B819674B0D0576BBB0069F0B0717C25DC42B2B';
wwv_flow_imp.g_varchar2_table(71) := 'EDDFA3ABC15A57378EAEB5593370DC733CB8BEB0A37B7434F84CA71938D179A564B517DE5CB21A7CD039DB8CE01E120DBE4682C1A76F0FC5A0AFD25C9C09FF69FEBAB7CD169DA584EFEA6583BE1ACD5D9D899BC6D327F8E9C1022E71CFDA346DD4D2D476';
wwv_flow_imp.g_varchar2_table(72) := '501F9D920BF55511456B139AB9E10CCAC5BCF184FB5C246FF5D9912D589C25703CBBDAA74065CECB8419AF32CE542B19736A42984E2AB2A69F8858B3525A394D8DD54038A276237005381F79A50D68043DBAE20A3CA5B9CBE0D58B425B8139212BE55C35';
wwv_flow_imp.g_varchar2_table(73) := '375AA37D999BFE050000FFFF0300504B030414000600080000002100F660B441B80700001122000013000000786C2F7468656D652F7468656D65312E786D6CEC5ACD8F1BB715BF07C8FF40CC5DD6CCE87B6139D0A737F6EE7AE1955DE4484994865ECE70';
wwv_flow_imp.g_varchar2_table(74) := '4052BB2B14010AE7D44B810269D14B81DE7A288A06688006B9E48F3160234DFF883C72469AE18A8ABDFE409262772F33D4EF3DFEE6BDC7C7378F73F793AB98A10B2224E549D70BEEF81E22C98CCF69B2EC7A4F26E34ADB4352E1648E194F48D75B13E97D';
wwv_flow_imp.g_varchar2_table(75) := '72EFE38FEEE20315919820904FE401EE7A9152E941B52A67308CE51D9E92047E5B70116305B762599D0B7C097A63560D7DBF598D314D3C94E018D43E5A2CE88CA08956E9DDDB281F31B84D94D4033326CEB46A624918ECFC3CD008B9960326D005665D0F';
wwv_flow_imp.g_varchar2_table(76) := 'E699F3CB09B9521E62582AF8A1EBF9E6CFABDEBB5BC507B910537B644B7263F397CBE502F3F3D0CC2996D3EDA4FE286CD783AD7E03606A17376AEBFFAD3E03C0B3193C69C6A5AC336834FD7698634BA0ECD2A1BBD30A6A36BEA4BFB6C339E834FB61DDD2';
wwv_flow_imp.g_varchar2_table(77) := '6F4099FEFAEE338E3BA361C3C21B50866FECE07B7ED8EFD42CBC0165F8E60EBE3EEAB5C2918537A088D1E47C17DD6CB5DBCD1CBD852C383B74C23BCDA6DF1AE6F00205D1B08D2E3DC582276A5FACC5F8191763006820C38A2648AD53B2C03388E25EAAB8';
wwv_flow_imp.g_varchar2_table(78) := '44432A5386D71E4A71C2250CFB611040E8D5FD70FB6F2C8E0F082E496B5EC044EE0C693E48CE044D55D77B005ABD12E4E537DFBC78FEF58BE7FF79F1C5172F9EFF0B1DD165A4325596DC214E9665B91FFEFEC7FFFDF577E8BFFFFEDB0F5FFEC98D9765FC';
wwv_flow_imp.g_varchar2_table(79) := 'AB7FFEFED5B7DFFD947A586A85295EFEF9AB575F7FF5F22F7FF8FE1F5F3AB4F7049E96E1131A13894EC8257ACC637840630A9B3F998A9B494C224C2D091C816E87EA918A2CE0C91A3317AE4F6C133E1590655CC0FBAB6716D7B348AC1475CCFC308A2DE0';
wwv_flow_imp.g_varchar2_table(80) := '31E7ACCF85D3000FF55C250B4F56C9D23DB95895718F31BE70CD3DC089E5E0D12A85F44A5D2A0711B1689E329C28BC24095148FFC6CF09713CDD67945A763DA633C1255F28F419457D4C9D2699D0A9154885D0218DC12F6B174170B5659BE3A7A8CF99EB';
wwv_flow_imp.g_varchar2_table(81) := 'A987E4C246C2B2C0CC417E429865C6FB78A570EC5239C1312B1BFC08ABC845F26C2D6665DC482AF0F492308E467322A54BE69180E72D39FD2186C4E674FB315BC73652287AEED27984392F2387FC7C10E1387572A64954C67E2ACF2144313AE5CA053FE6';
wwv_flow_imp.g_varchar2_table(82) := 'F60AD1F7E0079CEC75F7534A2C77BF3E113C810457A6540488FE65251CBEBC4FB8BD1ED76C81892BCBF4446C65D79EA0CEE8E8AF9656681F11C2F0259E13829E7CEA60D0E7A965F382F48308B2CA217105D6036CC7AABE4F88843249D735BB29F2884A2B';
wwv_flow_imp.g_varchar2_table(83) := '64CFC892EFE173BCBE9678D63889B1D8A7F904BC6E85EE54C062745078C466E765E00985F20FE2C5699447127494827BB44FEB6984ADBD4BDF4B77BCAE85E5BF375963B02E9FDD745D820CB9B10C24F637B6CD04336B8222602698A22357BA0511CBFD85';
wwv_flow_imp.g_varchar2_table(84) := '88DE578DD8CA29B7B0176DE106288CAC7A27A6C9EB8A9F132C04BFFC796A9F0F56F5B815BF4BBDB32FAF1C5EAB72F6E17E85B5CD10AF925302DBC96EE2BA2D6D6E4B1BEFFFBEB4D9B7966F0B9ADB82E6B6A071BD827D9082A6A861A0BC295A3DA6F113EF';
wwv_flow_imp.g_varchar2_table(85) := 'EDFB2C2863676ACDC89134AD1F09AF35F3310C9A9E94694C6EFB80690497FA7960020BB714D8C820C1D56FA88ACE229C427F28305DCCA5CC552F254AB984B6911936FD54724DB7693EADE2633ECFDA9DA6BFE46726945815E37E031A4FD938B4AA54866E';
wwv_flow_imp.g_varchar2_table(86) := 'B6F241CD6F43DDB05D9A56EB868096BD0989D26436899A83446B33F81A12BA73F67E58741C2CDA5AFDC6553BA6006A5BAFC07B3782B7F5AED7A8678CA0230735FA5CFB2973F5C6BBDA39EFD5D3FB8CC9CA1100ADC55D4F7734D7BD8FA79F2E0BB537F0B4';
wwv_flow_imp.g_varchar2_table(87) := '45C238250B2B9B84F19529F064046FC3797496FBEE3F157037F575A770A9454F9B62B31A0A1AADF687F0B54E22D772034BCA998225E812D678088BCE43339C76BD05F48DE1324E2178A47EF7C26C09872F3325B215FF36A92515520DB18C328B9BAC93F9';
wwv_flow_imp.g_varchar2_table(88) := '27A68A08C468DCF5F4F36FC38125268964E43AB0747FA9E442BDE07E69E4C0EBB697C9624166AAECF7D288B674760B293E4B16CE5F8DF8DB83B5245F81BBCFA2F9259AB295788C21C41AAD407B774E251C1F0499ABE714CEC3B699AC88BF6B3B539EFDAD';
wwv_flow_imp.g_varchar2_table(89) := '43AE221F63964638DF52CAD93C839B0D654BC7DC6D6D50BACB9F190CBA6BC2E952EFB0EFBCEDBE7EAFD6962BF6C74EB1695A69456F9BEE6CFAE176F912AB6217B55865B9FB7ACEED6C921D04AA739B78F7BDBF44AD98CCA2A619EFE6619DB4F3519BDA7B';
wwv_flow_imp.g_varchar2_table(90) := 'AC084ABB4F738FDDB69B84D3126FBBF583DCF5A8D53BC4A6B034816F0ECECB67DB7CFA0C92C7104E11572C3BED6609DC99D2323D15C6B7533E5FE7974C668926F3B92E4AB354FE982C109D5F75BDD05539E687C77935C012409B9A1756D856D059EDD982';
wwv_flow_imp.g_varchar2_table(91) := '7AB3CB45B305BB15CECAD86BF5AA2DBC95D81CB36E854D6BD1455B5D6D4ED475AD6E66D60ECB9EDAA4616329B8DAB522B4C90586D2393BCCCD722FE4992B9557DA7085568276BDDFFA8D5E7D10360615BFDD1855EAB5BA5F69377AB54AAFD1A805A346E0';
wwv_flow_imp.g_varchar2_table(92) := '0FFBE1E7404F4571D0C8BE7C18C369105BE7DF3F98F19D6F20E2CD81D79D198FABDC7CE35035DE37DF4004E1FE6F20C091402B1C05F5B0170E2A8361D0ACD4C361B3D26ED57A9541D81C863DD8B49BE3DEE71EBA30E0A03F1C8EC78DB0D21C00AEEEF71A';
wwv_flow_imp.g_varchar2_table(93) := '955EBF36A834DBA37E380E46F5A10FE07CFBB982B7189D73735BC0A5E175EF47000000FFFF0300504B030414000600080000002100B61A984DBB030000BE0A00000D000000786C2F7374796C65732E786D6CC4564D8FDB3610BD17E87F20885EB5FAB0E5';
wwv_flow_imp.g_varchar2_table(94) := 'DAAEE474BD5E2101924580DD02058A1E6889B289F043A0E85D3945FF7B87946469B371E36C0FD5C122879CC737334F63266F1AC1D123D5355332C5E155801195B92A98DCA5F8B787CC9B63541B220BC295A4293ED21ABF59FDF843529B23A7F77B4A0D02';
wwv_flow_imp.g_varchar2_table(95) := '0859A7786F4CB5F4FD3ADF5341EA2B5551092BA5D2821898EA9D5F579A92A2B64E82FB5110CC7C4198C42DC252E4978008A23F1D2A2F57A222866D1967E6E8B03012F9F2DD4E2A4DB61CA836E194E4A809673A428DEE0F71D617E708966B55ABD25C01AE';
wwv_flow_imp.g_varchar2_table(96) := 'AFCA92E5F425DD85BFF0493E2001F2EB90C2D80FA267B137FA9548535FD34766CB8757893C884C981AE5EA200D94F36442EDCABB028CB329466D556E540179FAE3272F9C06C1E2CFA2F085F08FF0FCF22BF65789DFC1AD9252C90115DC5D12979FA47A92';
wwv_flow_imp.g_varchar2_table(97) := '995D6A8FB2BB5649FD193D120E96D062E48A2B8D0C48024E721649046D775C5746D5E88E68AD9EECDE9208C68FED5A640D4E4ADD66C1A0B08E557B4CFBBBB5BBFEB703832142BDDBA638CB02F758F310E65BCA1FA9613979C1FEC4FCF540BE2B0DE48E71';
wwv_flow_imp.g_varchar2_table(98) := '7EAAFB04EA6E0DAB043E1143B5CC6082BAF1C3B1825248F89A5B3E6EDF3776EF343986517CB943AD382B2C8BDD8D1340979E5BF738981133505A7BBE7BD5AB64AB74012DA997710440AD6995705A1AC8AE66BBBD7D1B55C1EF5619039FED2A2918D92949';
wwv_flow_imp.g_varchar2_table(99) := 'B8156FEF31F68456065D2BC5660F5DA71767C76DE61EC7CD1ED29D71A187E3E3E85CE800C47BDE177AB4417E3DC62E58485D4E39BFB741FE5E3E6B034D396A01D0E4AD6C6C37B0435040376C73D54E6C0EC7682DF60836860C7E3F2C6ACA13FE39EF6820';
wwv_flow_imp.g_varchar2_table(100) := '05C38154089DA7F346A4AAF8D1361FDB56BA190432CCD64E44C3FC9AB39D14B4EF8BA49FA2BDD2EC3300D9A6652B8FD19326D5036D1CB44D43537E1169D743BF95C22FD8DE1DC496EACCFD2176CDF05C0620A43365399301A0790E6BF2BD586D362FCF57';
wwv_flow_imp.g_varchar2_table(101) := '9F22271710C84885CF34785213B2CD31C57736137C54D3ED8171C3E457F40798453328DAF54B63FFE69DD64FA7809A0B5A9203370FA7C5140FE30FB46007019AEA767D648FCA3888140FE3F7B6B98433DB0A4004EF6BE805F04607CD52FCD7EDFAE7C5E6';
wwv_flow_imp.g_varchar2_table(102) := '368BBC79B09E7BD3098DBD45BCDE78F1F466BDD9648B200A6EFE1E5D36FEC355C3DD8DA0AEE1745973B890E82ED88EFCFD604BF168D2D2778D0C688FB92FA259701D8781974D82D09BCEC8DC9BCF26B197C561B4994DD7B771168FB8C7AFBC92047E18B6';
wwv_flow_imp.g_varchar2_table(103) := '971B4B3E5E1A262867B2AF555FA1B1158A04D37F09C2EF2BE10F17CFD53F000000FFFF0300504B0304140006000800000021001A51BDFB56010000C802000014000000786C2F736861726564537472696E67732E786D6C7C525D6F8230147D5FB2FFD0F4';
wwv_flow_imp.g_varchar2_table(104) := '5DABDBB29805300CD96622D440DDE213E9E02264D0BAB6BAF1EF5763F602D19726F79C73BF4EAF33FF6D1B7404A56B295C3C1D4F300291CBA2163B176FD8CB688691365C14BC91025CDC81C673EFF6C6D1DA209B2BB48B2B63F64F84E8BC8296EBB1DC83';
wwv_flow_imp.g_varchar2_table(105) := 'B04C2955CB8D0DD58EE8BD025EE80AC0B40DB99B4C1E49CB6B81512E0FC2B8F8FE01A383A8BF0F109C81E90C7B8EAE3DC778D454A01C623C879C8033B8A609CB968B3ECC123F4EFD802D699CB1ED3ABCC62F7C36E09330A0EF61B2CDA290BDD1ABE5FD88';
wwv_flow_imp.g_varchar2_table(106) := '6E6296AD827E8F157D463FAA368064590EE6E69D924D8302A914E4C69A7E49F1AAA4D628815CDADF81E292EC62A7A0026B673FEDA3564016F6C90D328A0B5D8242C79AA34F2EBEFA625A96A314CCA0C669B99125FB44CA1BAEBAFF99BB6BE607348AC298';
wwv_flow_imp.g_varchar2_table(107) := 'A5034D98B2E1AACA20BF3D1D06B283F7FD20F612BD3F000000FFFF0300504B030414000600080000002100D899DA45F70000004301000019000000646F634D657461646174612F4C6162656C496E666F2E786D6C54D0CF6A84301006F05709B9C724AE1A';
wwv_flow_imp.g_varchar2_table(108) := '95D585DE0ADB539F6012C76E207F16335D5A4ADFBDDA537B1B3E981FDFCCF9F211037BE0567C4E13D795E20C93CB8B4F6F137FA755F49C1582B440C80927FE89855FE6B30B368C012C86AB2FC4762495F108277E23BA8F521677C308A58ADE6DB9E4952A';
wwv_flow_imp.g_varchar2_table(109) := '97A3CCEBEA1DCA5AD54A467FBF1EC20B122C40C0FFB2CC2F13FFEAEBD60D6DBD0A3D344634460F6218D008635D0BA6539D82FEFB680C36E0BEA0398B48B7BC8FAFBFA5B765AFEF099F0FADC1DA75AA6D84D1CE8AA65FB5B04BE7C40906A35A7060B4DD35';
wwv_flow_imp.g_varchar2_table(110) := '971361A2274F65E227CE368CF971E8FB6FE47C96FF6F9F7F000000FFFF0300504B03041400060008000000210056202674490100006B02000011000801646F6350726F70732F636F72652E786D6C20A2040128A000010000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(111) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(112) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(113) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000008C92514F83301485DF4DFC0FA4EF506038970658A2662FBAC4448CC6B7A6BD6344689BB6CAF8F716D8109D0F3EB6E7DCAFE7DC345D1F9ADAFB04';
wwv_flow_imp.g_varchar2_table(114) := '6D2A2932140521F24030C92B5166E8B9D8F82BE4194B05A7B51490A10E0C5AE79717295384490D8F5A2AD0B602E339923084A90CEDAD550463C3F6D05013388770E24EEA865A77D4255694BDD312701C864BDC80A59C5A8A7BA0AF26223A22399B90EA43';
wwv_flow_imp.g_varchar2_table(115) := 'D70380330C353420ACC15110E16FAF05DD983F070665E66C2ADB29D7E91877CEE66C1427F7C15493B16DDBA05D0C315CFE08BF6E1F9E86AA7E25FA5D314079CA19611AA8953A7FD4B4ECA8774F95943AC533A5DF624D8DDDBA85EF2AE037DD6FF3B9C191';
wwv_flow_imp.g_varchar2_table(116) := '8722231EB8E7A291B1C8497959DCDE151B94C761BCF4A3C88FC3225C92AB6B12276FFDFB3FE6FBA8E345734CF11F625244095924245CCD8827409EE2B3EF917F010000FFFF0300504B03041400060008000000210068C07914AA01000062030000100008';
wwv_flow_imp.g_varchar2_table(117) := '01646F6350726F70732F6170702E786D6C20A2040128A00001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(118) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(119) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009C93C16EDB300C86EF03F60E86EE8DDC662886';
wwv_flow_imp.g_varchar2_table(120) := '405631A41D7AE8906071BB3327D3B110591224C548F6F4A36D2471D69E7623F9133F3E92927838B426EB3044ED6CC16E6739CBD02A5769BB2DD86BF9FDE62BCB62025B8171160B76C4C81EE4E74F621D9CC79034C68C2C6C2C5893925F701E55832DC419';
wwv_flow_imp.g_varchar2_table(121) := 'C99694DA851612A561CB5D5D6B858F4EED5BB489DFE5F93DC743425B6175E3CF866C745C74E97F4D2BA77ABEF8561E3D014BF1CD7BA315249A52FED02AB8E8EA943D1D141AC1A7A220BA0DAA7DD0E92873C1A7A9D82830B8246359838928F8A5209E11FA';
wwv_flow_imp.g_varchar2_table(122) := 'A5AD4187284597161DAAE44216F51F5ADB1DCB7E43C41EA7601D040D361156DF3626436C7C4C41FE7261171BC41405A786B13884D3DE69ACBFC8F9D040C175636F308290708D58EA6430AEEA3584F401F17C4A3C308CBC23CE7AF5B3CCCA003682EA979A';
wwv_flow_imp.g_varchar2_table(123) := '95D87A03897672413E474F0720F563EDC5B9DDDEBF1F75D81E41FF83B974AD077B94AB00AA773CE5E245DB5D7CF5A57B248AD37DAE8B62D340C08A4E7ABEDFB9209EE934C1F426CB06EC16AB53CF7BA17F4D6FE39791B7F7B37C9ED34399D404BF7C0EF9';
wwv_flow_imp.g_varchar2_table(124) := '170000FFFF0300504B01022D0014000600080000002100AE5DA44A8E010000120600001300000000000000000000000000000000005B436F6E74656E745F54797065735D2E786D6C504B01022D0014000600080000002100311D89CD22010000DE020000';
wwv_flow_imp.g_varchar2_table(125) := '0B00000000000000000000000000C70300005F72656C732F2E72656C73504B01022D0014000600080000002100575263AAEE030000F60900000F000000000000000000000000001A070000786C2F776F726B626F6F6B2E786D6C504B01022D0014000600';
wwv_flow_imp.g_varchar2_table(126) := '080000002100DE09FD2802010000D40300001A00000000000000000000000000350B0000786C2F5F72656C732F776F726B626F6F6B2E786D6C2E72656C73504B01022D0014000600080000002100A6D3C5201E050000E90C000018000000000000000000';
wwv_flow_imp.g_varchar2_table(127) := '00000000770D0000786C2F776F726B7368656574732F7368656574312E786D6C504B01022D00140006000800000021009CE7BBEBC3050000FD0F00001800000000000000000000000000CB120000786C2F776F726B7368656574732F7368656574322E78';
wwv_flow_imp.g_varchar2_table(128) := '6D6C504B01022D00140006000800000021005F74779034030000110A00001800000000000000000000000000C4180000786C2F776F726B7368656574732F7368656574332E786D6C504B01022D0014000600080000002100F660B441B807000011220000';
wwv_flow_imp.g_varchar2_table(129) := '13000000000000000000000000002E1C0000786C2F7468656D652F7468656D65312E786D6C504B01022D0014000600080000002100B61A984DBB030000BE0A00000D0000000000000000000000000017240000786C2F7374796C65732E786D6C504B0102';
wwv_flow_imp.g_varchar2_table(130) := '2D00140006000800000021001A51BDFB56010000C80200001400000000000000000000000000FD270000786C2F736861726564537472696E67732E786D6C504B01022D0014000600080000002100D899DA45F70000004301000019000000000000000000';
wwv_flow_imp.g_varchar2_table(131) := '0000000085290000646F634D657461646174612F4C6162656C496E666F2E786D6C504B01022D001400060008000000210056202674490100006B0200001100000000000000000000000000B32A0000646F6350726F70732F636F72652E786D6C504B0102';
wwv_flow_imp.g_varchar2_table(132) := '2D001400060008000000210068C07914AA010000620300001000000000000000000000000000332D0000646F6350726F70732F6170702E786D6C504B0506000000000D000D0053030000133000000000';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(12864151922064560062)
,p_file_name=>'PORT Transaction Template.xlsx'
,p_mime_type=>'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124143451Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143451Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000F55494441547801EC9D0B7054D519C7BFB3D9DD84BC6882F2900AC84BDE6883A3451010883A2AD624A0010BF8CA03B4D5B656476BB5B69DE974C68E6825094315';
wwv_flow_imp.g_varchar2_table(2) := '11129E01C9C88C880C4881F01244115BAD8240E429E4FDD8C7E9F7DDDD4C12D9DD64EF6BEFD93D3BE7BBF772F79E73BEEFFFFD72EEBDE7EE2E36902FA980060524401AC4935501244092024D0A488034C9272B4B8024039A14900069924F569600490634';
wwv_flow_imp.g_varchar2_table(3) := '29A01A204DBDCACA51A38004286A52199940244091D13D6A7A9500454D2A231388042832BA474DAF12A0A84965640291004546F7A8E9D57C80BA20DD8C47DE4B99B9604DEF79791B063D945F3EF6A1051BC7E7E6974FCFCD5F776F6C58F9748A9962270D';
wwv_flow_imp.g_varchar2_table(4) := '480BD2A40BD2997E488401E22C376FDDB03985EBE6CD2E58BF18ED005A4BB2D35DE3F0C67DEFB279BFF6327ED8EBF5EC628C6F618C6D8A0DE35B28668A9D34202D4813D206EDC09C82F56F9266A41D0067A653D3AE4353019AF9E49AAB1F2A5C3F0345F8';
wwv_flow_imp.g_varchar2_table(5) := '2BDA87B30BCA2F311B3BC6395B863E15A265A039D06409AC006993C101169066A41D69485ACE2928FF0B8DCE331F5D931EB8AA317B4D048833478B7D3CE7F02C86F23CDA34B4EE68B2685380349CC681BF80A3F3B34E877DBC99A392E100E5E59538F0AF';
wwv_flow_imp.g_varchar2_table(6) := 'E3F1D985E55F02E31BF1AF0703D4A698AC1D54815B39F08AD9051B8ECDCE5FFF28691FF4489DDE3014A0B9056BFAD6D9AEDA83412D010E4375F25936D3A902FC7A60B014B5DF4D970D9D1EAEE100C3009A93BF66840BE2F6A26F745D832B5922A0C03887';
wwv_flow_imp.g_varchar2_table(7) := '2B6E4FEEC275238DEADB108072F3CA277016B79B01F4D5CF71D9924A0506310FDB955B583E4965FD90D5740788461E66E31F60AF7471872B592CA04077C6F9662346225D01CACBAB48E4CCBE16054B4493C55A0A2432375B4D39D2D32D5D01AAB5B916E3';
wwv_flow_imp.g_varchar2_table(8) := '2DE4083D1D946DE9A8008391BE1CE9D7A66E00CD2E583F9F019FA79F6BB2252314A01C51AEF46A5B1780663EBDA61B3AF40F3459C450E055BD4E65BA00E46CB0D3C893268676D24B5420BD9EB9E6E25A73D10120CEF071DE539A3D31AE01D972200518FF';
wwv_flow_imp.g_varchar2_table(9) := '155EAFE24C4BA037BBBE4F3340B9F91BEE4047AEEF7A97F2482B28808F9486FB72A7CD1BCD0031C6E5E8A32D0711ABAD47EE3401347FFEDB0918FD743459C45460BAFF0648B5F79A00722724DF823D6B6A03EBCB1239056CF18DEC662DDD6B4ABE071801';
wwv_flow_imp.g_varchar2_table(10) := 'A4A57F5937C20A68CDA12680F0125E02146100B476AF35871A00C29B776013B40660E5FAB1E19BB6B3886A80662E58DB0B05EE81268BD80AF49ABBB05C751E5503646736D59D8AAD77F479EF026F6FB551A906C8C699FCC8865AD52D564F4B2E5503E4E5';
wwv_flow_imp.g_varchar2_table(11) := '1E0990C54050EB8E965CAA0608BC767A02AFD66759CF420AD8BC0EBB5A77540384B77F720452ABBAC5EA7981D317165579A51A20602047A060920BB65FCB60A01E200DD4EAA9AFCBD508F5B5E7A1B6BACA443B034D0D978173AE6728916B4BC360A01A20';
wwv_flow_imp.g_varchar2_table(12) := 'CEB83B7211FB7A6E6EAC81DACB55D0DC5403AE964613AD1E1AEA2F42F5A593E0F5465C069F18115AAA062842FE76E89692483B7E5D782F94FDEB49C3ED89FC7BA83B9832692C8C1AD10FBC1E17D45C3E1DD310090B10FDE573EE85E1C3FAC32DE3062889';
wwv_flow_imp.g_varchar2_table(13) := '357A81D70A4A1771710EB8635A068C1E39102172C73444C202C4BD5E25997D7A45EEA3D89953C7224483621A22610152E8B1C02273EA9898864802A4038404D198517A8C443A3863721312209D049F7EFB1818337A70CC9DCE24403A0144CD4C9F321AC6';
wwv_flow_imp.g_varchar2_table(14) := '7680C843BBA3DA24403AA7775A8C412401D219206A4E8168CC503C9DF9E68968BA81F647A34980C2C86A5252BC72B4DBED52D6A116D3268F84B17E881AEA7F0875A8D0EF4980C2485FFF6B7D734E5F7CF12D9C3B570DCDCD9E904610A5A626E22396FA30';
wwv_flow_imp.g_varchar2_table(15) := '7A11EB50E101E2263ED0FC496A37B82BF3263877A106DE5DB50DFE59B229A4BDFAFA06A8A969C05399E1CFCB22469DF00099ADDCDC076E81857977E3F3B01B60F4A8819D5A62227D79D76C2FCDEB4F7880186B7D42659E68136E1E08797327C2F34FDFDD';
wwv_flow_imp.g_varchar2_table(16) := 'A9F5EF475F5E017C45C9473F3092F6457880DA0723B7CD57400264BEE651D5A30428AAD2697E301220D3340F7CADC6B917DCEE66D3BCD0BB23E101E2216EE31B1A5D50F09BB721F7D1370CB357FEBE29644EB8B7F5E2B975DD767863C325B874E15BA8B9';
wwv_flow_imp.g_varchar2_table(17) := '744A59D3E7BBDBDE35674B6B2FC203D49900FDAEEDD9E9AD76576EC7831DD3233D0542BF5A479ED6B5EFE886BA0BD08833D474139996960A1C47A2DACB55E071B7F80E1064293C408C754C4C7BDD13BB393ABDCDEECAAD78A863163E36A57D97576CB300';
wwv_flow_imp.g_varchar2_table(18) := '0A37D45F84A6C66AE891FE13786CDE5DF0C82FA7C2D429E394BA0DF51794B5288B00E189E2BA987E36103C0D97213DBD3BCCCABA1552537D138DA386F705FA5BA06F9788149904C8C46C35E229AB09E1A12EEFB9F326484C74D2A6627B0F7C8DA7310087';
wwv_flow_imp.g_varchar2_table(19) := '53ACEF6BDA14EFE5C270051AF18299CCE170287DBDF77E25D4D63529DB878F9C80CA7D4795EDC4A4AB94B5280B09904999A2D12725391932A7FD1C860E1D08D5D57550B6F663D855F9157CB4FD13C58BE4D4DE10676F1B95949D165F080F100F711B6F05';
wwv_flow_imp.g_varchar2_table(20) := 'ED9B9B7C9F1D4A4E4E82DB26FE0C129C76183D7C008C1C31186A6BEB71E4F95C7193E071C62729DB422CFC4E0A0F1063C1EFC2FC31466CB57AE341F8E67815242527C2A489190A3CADCEC4D9E27C9BE87F4AF73E20223C1480F000851A818C98487C78E1';
wwv_flow_imp.g_varchar2_table(21) := '12F8E644E79F302C5BBF1F3656EC56E0993CC137F290E064DF1CFF1E8E7CFE1FA0DBAE143C6D399CE2FE528EF00041272FBD2712870CEE0B365BE851AF74FD3ED8B4B9B20D9EF8B6EB1A82E7D0A7C7201AE0017C090F1063C19369D444E200FF475B51BF';
wwv_flow_imp.g_varchar2_table(22) := '2BCABBAB2BA162F3DE98808782171E200AC22AF676E96ED8BC653FCEEF7403E5B41574E4E983F33DE29EB6DAEB2D016AAF86CA6D7A4C4AF06CF9E8A002CF24BAE66907CFB7DF9D85B6D316C123D6646128592440A1D4E9C27B04CFD2E53BA13D3C89DD7C';
wwv_flow_imp.g_varchar2_table(23) := '5FFFA1EA04CF27877092104FB529A9D1050FC5173E40544B9AA2402B3CDB761C866E080D8D3C01E1C1A35394BBADE819793024A548801419C25F103C456F6D875678264F1C07C1E0A1D6457BC6453E77C524405D5129C03125CB76C0CE5D9F41B78478BC';
wwv_flow_imp.g_varchar2_table(24) := '60CEE800CF8953E740396D61BDF4B4545C52097EB748EF8A6AC20364E44462B04F1BBEB9741BECD879C4070FCE30B7FFEE17C173E0E0E740F33C7F7CEE01E879751AF85E3466F9B6A269293C409D2543CB44628F009F362478FEBDE72824C427C0E420F0';
wwv_flow_imp.g_varchar2_table(25) := 'C4E31DD84BCFCD82E1437A76E69EF0EF0B0F1063C14F0D5A2712DB7FDAD0E3E5F07AC956688567D2C41BF196DDF76130A2A075E489773AE1C5DFE7C0B0C13E7898F00A5374C12DCAC30B1E78B8EF94AEDB077BF61D83F8F8787C307A232427B5DD519D3A';
wwv_flow_imp.g_varchar2_table(26) := '7D0EE8B4A5C0F36C0E0C1A103BFF13968900859B32EB1CFFFDD95AD8FCC13EB0DBED084F4607784E569D877D78CDD3393CC1474AEB441ABE27C20314EA223A7C3902D7D8BA1D2702F1AD1BC65C0F29496DA7AD93A7CFC3FE039F81D3E184179EC90E38F2';
wwv_flow_imp.g_varchar2_table(27) := '70DFAF1163EDE82CC203C498B17FD95EBCF6F978F75170E0E8D3EFA7BEEB1A42E13B82E7A00F9E17F1B43564E055B4FB0A93D7405748125B3BBEFCEA1CD4D535409F6B7CBFB25175E60254EEFF42197912F07A88E089A56B9E1F675FF811C8E853D8EE7D';
wwv_flow_imp.g_varchar2_table(28) := '5F299A9D3D7B012A36EF843D7B8FC0E9AA33D0BF5F6FF8F31F1E0C78DA522AF817F214E617225657070EFD5709BDB9B9199C4E3B644ECD009A20FCDB4B33A16F9FD65966E590985C083F02199DB59BC70D83C9B78D85E77F9B034BDF781C1E9E3D3E2626';
wwv_flow_imp.g_varchar2_table(29) := '08BBAAAB0800858C8531632FA20998FC79B7C1E8117D42FA11ECCDB68B68F928239846727F0C2B20FC0814C3B9B344E812204BA4415C272440E2E6CE129E0B0B10B3F95CFFE1529D25840CE6C4858BD5FEB78CBDD8F77762FACA9705D3BBD5DEA1CD6607';
wwv_flow_imp.g_varchar2_table(30) := '86B738878F7C0D95078E6B6F50E7169A5BDCB079EB51387FFE32C4D9DB3E64AF7337116F4E588048B9F86EBE89BC454515017F0331D7C0DF46ECACEDF98545F06ED936721312FC7E2AFF88B285D0002526F580E4D45EE0705AEF572D68747426A4404AF7';
wwv_flow_imp.g_varchar2_table(31) := '6B203EC1077A94B1A384A31A20E6B535282D4478E18C4FC624F586F4AB0759CAD2AEBA0E92537A8210DFC6E0D0A8368DAA01C279554B00A4367059AF4D012DB9540D10D8DCAAA96D735D6E5942010DB9540D908DC5C911C812D9D7EE84965CAA06C8CBB8';
wwv_flow_imp.g_varchar2_table(32) := '04487BEE2CD182965CAA06887959F49EC22C9156F39CD0924BD500B998478E40E6E5D8D09EB4E452354069EE4B17312ADF0F1DE3862CC22AD0E4CFA5AA005403B464493EFD7EED5E55BDCA4A565260AF3F97AA7C520D90BFB7EDFEB55C89AB80A61C6A02';
wwv_flow_imp.g_varchar2_table(33) := 'C8065E4D9D8BAB79F478AE35879A00B237D555A294F23A084510B434F973A8DA7D4D002D5BF6701330784F75EF515751B08030774A0E35B8AD0920EA9701BC06F225A4027AE44E33402B8BB22B190379372618429433CA9D56B73503440E70CEE4284442';
wwv_flow_imp.g_varchar2_table(34) := '08647AE54C1780AA7AA7AD43ED4EA1C92280021CE0B43F679ABDD505A0ED2F4F7103674F68F64636608E029C172A39D3A1375D00223F4A4BB2F06E8C2DA26D695656802D2A2BC9A9D0CB43DD00228792BDE79FC1F57E3459C253C094A339B0EDFE1CE9D6';
wwv_flow_imp.g_varchar2_table(35) := '9FAE00D133152FD8660187CB205F5653E02CB8E31EA41CE9E998AE009163AB8AEF3FEE65FC76DC3E8E268B35143861E3EC8EB2A5F79DD5DB1DDD0122075715E71CB2C7B171B8BD154D96C82AB00D7391B1A224EB5323DC3004207274F99B59175D173D77';
wwv_flow_imp.g_varchar2_table(36) := '02E3C5F46F69E62BC0015EC51C64522E8CEADD3080C8E1B56B67794A8B720A196785F8EF163459CC51A0917178B0AC38FB77940323BB3414A056C757966415DBC1339073FE12EE3B89268B310AD064EECBA8F5909525D9AB8DE9A263ABA600445D2E2F9E';
wwv_flow_imp.g_varchar2_table(37) := '75BAAC24E7151C52AF630059B8EF03341C6571298B6A05B0A20718547819DC83DA0E282DCEFE13698DFB4D29A601D41A0D0DA92B8BB33760A077BABC9E34E03009387F8A037B07807F86C7B9D16409AC006A831A3158CE183CCD199B9CD0624F2B2DCA9E';
wwv_flow_imp.g_varchar2_table(38) := 'B1AA28FB7DD2367035E3F69A0E50FB50D62E99555D5A92FD716949CEA2B2E2ACF9A5C53963102C475D8B3DD565F3F471786D83F1F6F3069B2DEE56CE59269E0267C486B14C8A9962270D480BD284B451342ACA9EB7B228FBB5B2A2AC1D6FBD755F2D44F0';
wwv_flow_imp.g_varchar2_table(39) := '15518082C5BD094559BB78D6997796DCFFBF1578FBB962F12F769795647D588653F0B161591F52CC2B3076D280B4204D82E915C9FD9604289282C8BEC3534002149E5EF2E81F292001FA9120F29FE12920010A4FAFE8395AA74824403A0919ABCD488062';
wwv_flow_imp.g_varchar2_table(40) := '35F33AC52D01D249C8586D460214AB99D7296E09904E42C66A3312A058CDBC4E714B80741232769AE918A904A8A31EF25F612A20010A533079784705FE0F0000FFFFF95FF8AD0000000649444154030082F71E991C2B64B40000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(15452399862338046504)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065634Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700000FA4494441547801EC9D7B7054D51DC77F9B405E840402022A414220211114AB01A4B5B6E9685181569D1689ADDAD1B6761C3B753A7DD8A93376C6F69FBE47ABC3';
wwv_flow_imp.g_varchar2_table(2) := 'E0AB4C2BDAEAB4765A9D010B120D0113501E2A2F7924181E41435EBB9B643771CFDDECB97737BBD9BDBB6777CFB9E7CB7036BF7BEFB9E7FECEE7F7FBDE7BEEDEC7E634DCFFCA080A18E89A0339847F20A031010840E3E0A3EB441000B2406B021080D6E1';
wwv_flow_imp.g_varchar2_table(3) := '47E7351600820F02180221073427802380E609A07BF72100DD3340F3FE43009A2780EEDD870074CC00F499138000380A183A128000748C3AFACC0940001C050C1D0940003A461D7DE60420008E02860E0422FB08014412C1B456042000ADC28DCE461280';
wwv_flow_imp.g_varchar2_table(4) := '002289605A2B02108056E1466723094000914430AD15018D04A0555CD1D90409400009824235671280009C1957F42A4102104082A050CD9904200067C615BD4A900004902028A5ABC1F9980420809868B040070210800E51461F6312800062A2C1021D08';
wwv_flow_imp.g_varchar2_table(5) := '40003A44197D8C4900028889060B9C40205E1F20807884B0DCD10420004787179D8B470002884708CB1D4D0002707478D1B9780420807884B0DCD1041C2C0047C70D9D13440002100412CDA849000250336EF05A10010840104834A326010840CDB8C16B';
wwv_flow_imp.g_varchar2_table(6) := '410420004120A56A06CE244C00024818152A3A910004E0C4A8A24F091380001246858A4E2400013831AAE853C20420808451A1A20A04ECFAA8850086877D34E0E9A1FEDE73D4DBDDA15C71F79DA7C1813E1A1919B11B5FD48F43C0F102F07A2E50F7A7ED';
wwv_flow_imp.g_varchar2_table(7) := 'D4DFD74903DE5E1A1AF42857BC9E6EEAEB394BDD5D6D3434E48913522CB643C0D10270F77F4AEEBE4F027BCE613B4CA4AD3BECF751EF858E80907BA4F55135C71C2B009F6F80BCEE2E1E8FFAEB97D0430FACA1477F718712253F2F8FFBFEF5552B68F6EC';
wwv_flow_imp.g_varchar2_table(8) := '997CBABFB793D85181CF80913401C70A6020306C0851F9C6ADD7D177EFBA8E967EEE32AAAEBC4889929BEB0AB94FE5B3A7D3DADB5650F582397C9E3B705E0011701C491B0E124038039F6F90CFB8766925B7553656DD7435442038808E15C0B07F88A39A';
wwv_flow_imp.g_varchar2_table(9) := '5252C06D558C585FF84417C10555BA259D9F8E158095744E8E399CB0CE97D9768DE3321341D58272EEBE3B70A2EFF540041C880D430B01D8E0A14CD5D5375D431041EAE18200526798B5162082D4D14300A933CC6A0BAB575E43550B66731F301CE22812';
wwv_flow_imp.g_varchar2_table(10) := '3220808430495C2970AEB07A655D6038142E028FE51A88C4DE67DD350820EB2110E040141178D855F0FE4F0434EEEC262000A7C47754040BE69B4702AFFB02B9218271230C018C8B47B1850111ACB9A98E2082C4E3060124CE4A8D9A9A8920D5A04000A9';
wwv_flow_imp.g_varchar2_table(11) := '1294717D2E824BB977180E71146106041086C34113860896068643E122C015E3F0186B218061051F072828C8B7442AC927C1A288C0D3DF45D6FBA42C1BD1D2D44200390AF6B262EE2C9E909DE7FBB86DDB30445047F32A2E36561D1919260FAE11182CD8';
wwv_flow_imp.g_varchar2_table(12) := '8782A9C1DC767E997BD90CDEC9A69DEF535FDF009FB66DB85C7463FD12BE9A6F2885B6782BCE30141680330210AB17375C5F43A5A5C5C6E2F653E768FDB3AFD1C64DDB68D3CB4D4995575FDB6DB4C53EFC7EF3590936AD73D14200B1EEAD9739F0A52505';
wwv_flow_imp.g_varchar2_table(13) := 'F4B31F7D8DCAA69670373B3B2F5047C7B9A4CAE9D3E7783BCC1851110A735C708100040315D95CC59C32FADD630DB4F2863A2A2E2E14D934DA1A25A0850046FBAAE49FC2828974F71DCB69C39FEFA3277E7B6F4A0FF45B1FB45712461A9CD642002A7E0B';
wwv_flow_imp.g_varchar2_table(14) := '142DD6D3CA8A527AA0DFFAA03D51925FAD46734CE1795A0840E1F844771D738511800084A144432A128000548C1A7C164600021086120DA948000250316AF05918010840184A34940902A2B7010188268AF69422A08500EC5EF5DFF2E641BAF7C10DB4EE';
wwv_flow_imp.g_varchar2_table(15) := 'DEC7A52CCC37E6A3DD4C0BE7E08ABBBADF3F44FD7DE789FDBE42D7F9E3D4DB7DDA716FA5D6420071231D51E195FFEC20B7DB1B31579E49E61BF3319D1EB10767BA3F6D23F6966DBF7FD0F88D85A14137B90382E8E93A45C3C3BE746E3E636D6B2180F03D';
wwv_flow_imp.g_varchar2_table(16) := '5F7CB6CBEB6AE257CA728D15CB6AD3E6014B72779FF94A95FCFC3C9A715119B9460F1A3EDF40E06870266DDBCF64C35A08C0EEAD10F7ACBB96363DF3A0D4E5AEB5CB6DE7492881C75B910D79BC96DF56B862D17CFAC17D37D3B7D75D4F0DDFACA7C2A2E0';
wwv_flow_imp.g_varchar2_table(17) := '9BB6FD011138E1C11A8504305ED8B04C0401F6CB336CC8136AEBEAAB16D20DF58B29740FD1AC99A5B4EAABCB428BC9E780DF2B83007838F536FA7BCFD180D7FCEDB1AB9654D397AEAB1903654E7919158D1E057C961F211953519119108022814AA79BC1';
wwv_flow_imp.g_varchar2_table(18) := 'E4EFE59B58726515D57F31FA39C6E0A09F3C9EE0239539AE5CBE8EAA0604A06AE404F9DD67ECF9CDE49F3AB52490FC97C76C7D6BE381C03742C15BA97327E6C7ACA7CA020840954809F77384FA7ACED0A0D74C7EB689AEAE1EDABAFD0033C794C6A683F4';
wwv_flow_imp.g_varchar2_table(19) := 'FE07C7F8FC82C2526EAB6A40002A442E0D3EF6F59CA5C1817EDEF2AC99D3B8FDDEBE23B4FDED837C9A198D3B0E51CBEE0F996994A249D368C2041C010C18F8508F00BBA815F2FA8A45D5F4F9E557D2C2AA8AD02C6ADDF321BDDD7CC8986EDA75845A5A3F';
wwv_flow_imp.g_varchar2_table(20) := '306CF6915F504205455398A97CC11140F910A6D68145B555B4A032F8FAC4CB6B2AA8AAF232DEE0AE960FE89FFF6AA69DBBCC21111BF64C9A7C11AFA3BAA18500547C35623A12CBEF0F9EBC86DAAE5D389FAA2D3FAFC4E62F5E544995F3E630D3286DEDE6';
wwv_flow_imp.g_varchar2_table(21) := '155FB6D72F2A9E6ECC77CA871602B07B25D829C10DF5C33F3C427F7A6A0B0D0C9A2FC4AA5D584935D566A287EAB2BF4B16CFA74993C25FC3C2F6FC6CDCCF963BA96821002705CC6E5F8603C9FFF8FA376857EB41BE6A4D354B7E73A8C317048C111AA1D6';
wwv_flow_imp.g_varchar2_table(22) := 'F70E537FBF273015FC6F247F96F6FC410FD2F7A98500ECDE0CB74592DBA193BDEDD99A2E4F3EB36D4CF2D72E8C9EFC6CBDDDEF1DA193274F31D3284E4E7ED6412D04C03A6AA7B05B8DD92DC776D649475DE603F325D9B69FD8B095D88B7543EBB33DFF78';
wwv_flow_imp.g_varchar2_table(23) := 'C9BF67EF61AD929F71D14200768F0032DD0E9DEC6DCF4F3CBDCD76F21F3FA1CF9E9F253F2B5A08C0EE49F03D12DD0E6DF7B66736E637F6FCCDE6579789ECF9754C7E6D04C03AAA4361C9CFC6FC76863DEFEE3D42BA263FCB09898F00CC3D9444098C04C6';
wwv_flow_imp.g_varchar2_table(24) := '79C924FFB113ED7C134E3FE1E51DB51810800586AA264BFEF5CF37DA1AF3B33DBFEEC9CFE20D01300A0A1723F9FFDA48DBDFDEC77B116FCC8FE4E7A8080230592867F1E47F0BC99F6CF0208064C965793D24BF9800400062388A6D254E6BD192BFAA6A1E';
wwv_flow_imp.g_varchar2_table(25) := '8D77910BC39EE8502180E85CA49DCBEEE75CCFC6FC96614FD582B9B4B8666E4C9F23939F552C9C643E00C3A6752D1080429167C9FFECDF9A687B64F2D7CE8BD98B68C91FB3B2860B200045821E4AFE37B6EDE11E1B7B7E243FE7918C010124432DC3EB88';
wwv_flow_imp.g_varchar2_table(26) := '48FED5372FA3A242F59FE1158D5E0B01042E92DAE29689DBA1EDDCEAFCDCDF9B28953DFF9A9B9753C3ED4BC92E075BD00455CE74335A08C02E54760B32BB15D9EE7A76EAB3F6D976E2ADF3DC0B3B68CBD6E4873D2CF9D7DD5E176F33DA2ED7420076F77C';
wwv_flow_imp.g_varchar2_table(27) := '99BA1D3ADEADCE1B5F6CA6CDFFDFCD93D3EE981FC9CFD1C534B41080ACB7438F77ABF3C69776D2EB5B5A79E0EC263F1BF347EEF913793B34DFA026861602502D9646F26F6EE16E2793FC6CCCCF1B80119380160250E9B528AFBEBE8F5EB7267F55052D1E';
wwv_flow_imp.g_varchar2_table(28) := 'E7ABCEBDFB8F92F5AECE35B7044F78A345DCEE50305A1B4E9B279100D287D6EE10287D9E8CDFF2D1E3E7E9A5571A792563CF5F53C1A7230D96FC478FB5F1D9C6B0E7B6D827BC18027154DCD04200BCB7121BECFE9EBF3CBD39F05525FBD69F8C97538DBB';
wwv_flow_imp.g_varchar2_table(29) := 'E73FF01185277FEC3DBFC4DDCEBA6B5A084085215073EB093A7326F8BB5C25259389BD9C2A5676EC65C9FFD149BE3838EC89BDE70F55C4102844C2FCAB85005418023536992F9FAD987B8919A1086BEFFBC7E8A825F957072E72AD1B67D8635D1D43202B';
wwv_flow_imp.g_varchar2_table(30) := '8DA0AD8500825D95F7B3DF3D48FB0E98EFDD2FBF744654678D3DFFD1137C191BF337E02217E7918C010124434DF03AEFEC391918FB071B9D3E7D1AE5E74D0C4E8C7EFAFC7E6A79F7D0983D3FBEEA1C0594C21F08200578A2566D6E39CC9B2ABF7426B7FD';
wwv_flow_imp.g_varchar2_table(31) := 'FE613AD5D1499BDFD8496D6D1FF3F96CD8833D3FC79192A18500643E09EEEEF5D27ECBF0C7EDF1D0D1E31DB463E77EFAF77FDFA45D2DFBC9E30DFE281D8BF49D6BBF4CC9263F4E8219C1F0A28500643EF96B7DD7FC1E9F85E6D0E1E3B477DF413A7DB693';
wwv_flow_imp.g_varchar2_table(32) := '4DF272F1AC69F4E8C36B69D58D8BF83C18A913D04200A9634A5F0BCDEF047F8628D616D873BE0F7CEF16FAC3AF1BA87A7EF493E358EB627E7C025A0840E62340FBC7E17B7A16B2AAF9B3E9EE3BBF424FFEFE3E7AE4276BE80BCB623FF2C8EA275A64E490';
wwv_flow_imp.g_varchar2_table(33) := 'A8EFE9AAA78500643E07585EB730F0AD4F1E55565C42DF5A5B6F24FDAF1EBE9556D6D7D2D4298542E38E7380B138B51080CC17C2BED3B0829E7FEAFBF4D82F6FA75B6EBC5C78D25B438E23809546D0D64200C1AEE21304C6128000C632C11C8D0840001A';
wwv_flow_imp.g_varchar2_table(34) := '051B5D1D4B208B0218EB0CE68040A609400099268EED49450002902A1C7026D30420804C13C7F6A422000148150E389369028E1580CB6576CDEBF5659AEBF8DBCBD252B7C7BCABD4E57265C90BB9366B66895C7EA5EC4DEE04F345B06DA7BA526E4FF506';
wwv_flow_imp.g_varchar2_table(35) := '4EB49B0C2658D8A8DEAF54FD77B000F2389B175E6EA2CE4FFAF9B46E46778F9736BEF816EFB675E7C0676A6A385600EC376F5D39B946584F9C3C4D3FFCE9B3F4E34736D16FFEF83FADCACF1FFD07DDFFD006FAF060F02D126C68585834C5E0820F22C70A';
wwv_flow_imp.g_varchar2_table(36) := '202790FC934B2FA69C9C093CCE1D1DE78DA7AFD81358BA9493ED6779FF59F21797CEA29CDCF0678E79050D0DC70A80C5928D754BCBCA29BFB0945C2E477795753766617DCF2B984C53CAE6D0C4898531EB6562816CDB707C56B0E04F2A9E4E53A757104B';
wwv_flow_imp.g_varchar2_table(37) := '80C9532E219D4AE9D472A3EFC59367902B705424FC0B23E07801587BCB0EFD6C0FA853C99D607E196065013B48402B0104BB8C4F1030094000260B581A128000340C3ABA6C12C8A000CC8DC2020159084000B244027E648500049015ECD8A82C04200059';
wwv_flow_imp.g_varchar2_table(38) := '22013FB2420002C80A766C54160210402622816D484B0002903634702C130420804C50C636A4250001481B1A3896090210402628631BD2128000A40D8D331C93BD171080EC11827F69250001A4152F1A979D0004207B84E05F5A09400069C58BC6652700';
wwv_flow_imp.g_varchar2_table(39) := '01C81E21F89756026914405AFD46E320208400042004231A51950004A06AE4E0B710021080108C684455021080AA9183DF4208400042304634824965084000CA840A8EA6830004900EAA68531902108032A182A3E9200001A4832ADA54860004A04CA8D4';
wwv_flow_imp.g_varchar2_table(40) := '7054352F2100D522067F8512800084E24463AA118000548B18FC154A0002108A138DA9460002502D62F0572801810210EA171A03818C1080003282191B91950004206B64E0574608400019C18C8DC84A0002903532F02B230420001198D186B204200065';
wwv_flow_imp.g_varchar2_table(41) := '4307C7451080004450441BCA128000940D1D1C174100021041116D284B00025036747238AEBA179F010000FFFF1FE5520A00000006494441540300820C9588177D99F70000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(15452400212096046508)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065634Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9D0B7C54D59DC7FF672609213C04224240E5110A28585050511E5ABB765DAAF2082004106D9597BAF4B375FBB03E82A2626B77ED475702EB';
wwv_flow_imp.g_varchar2_table(2) := 'AEB60A282401DADAD6767745283EA1A0A2455494A7804020E49DCC3D7BCE247367328F6492DC7BEEB9737FC33D731F73E79CFFFFFB3FFFDF3DF7DEC9C5477881000878960004C0B3A187E320400401402F00010F1380007838F870DDDB04A4F710004901';
wwv_flow_imp.g_varchar2_table(3) := '05043C4A0002E0D1C0C36D109004200092020A0878940004C0A38187DBDE2610F21E02102281390878900004C0834187CB20102200010891C01C043C480002E0C1A0C3656F1388F41E02104903CB20E0310210008F051CEE824024010840240D2C8380C7';
wwv_flow_imp.g_varchar2_table(4) := '0840003C1670B8EB6D02D1DE4300A289601D043C440002E0A160C35510882600018826827510F01001088087820D57BD4D209EF710807854B00D043C420002E09140C34D1088470002108F0AB68180470840003C1268B8E96D0289BC8700242283ED20E0';
wwv_flow_imp.g_varchar2_table(5) := '01021080A820DF73CF1F3ADC76DB866ED317AFEB3D73F1C60BE6DEFDDB01F90B8ABE317BC1BA8B672D2AFAE69CF9C597E52FDA300A453F06323632463256326632763286D3452C654C656CA3C2EDF9554F0AC02DF337E4E62F28993A7B51C9D2FC85451B';
wwv_flow_imp.g_varchar2_table(6) := '4567D999BFB0F8B028FC645D55756DA6519A6EF8BFF219810381FABA7DC4D85ECEFC1F31CEDE377CB483B8B11D453F06323632463256326632763286329632A632B632C6A21C6E8879D1C6601F107D217F51F1402FAA812704207FF1869122E80F88F286';
wwv_flow_imp.g_varchar2_table(7) := '0874B9DF677C468C1773CE1F24629344671949447D44C1E40D027D1A62CE2605FB80E80BC4E973D937441FD92CE6F7CF59503222555034E7474A0AC0F4E9EB3284C24F14C17C56940364183B05848745992002DD49CC3181402C014EB26F5C23FAC82306';
wwv_flow_imp.g_varchar2_table(8) := 'E3BB8410ECCB5F58F2D4EC05EBBF2DFB54EC17DCBF25A50460CEE27583662D2A7E2C2DDB2F87EDAF8AF02C12E50251308140EB09701A40C49770E6FB1FD9A7C4C1E451D9C75A5F91BEDF70BD004C5FBCAEF3EC8545DF136ABDD530FC9F324E3F65447DF5';
wwv_flow_imp.g_varchar2_table(9) := '450ECBDC48A0B14FDD27FBD8AC85255B8418DC26FB9E1B7D89B4D9D502307B61F194F480FF6D4EECBFC4B06D5CA463580601BB0830E2E345DDCF8B8B8B9BF31716FDA358D6766AC930570AC09C85EBAFCD5F58FC16272A2146C35A72129F83804D044611';
wwv_flow_imp.g_varchar2_table(10) := 'B13FC9BE28FB24B9F0E52A0190432E017BAD41BED705EB31A26002011D088C917D72F6829217651FD5C1A0646D708D00CC5CBCFE6A31E47A5F383653144C20A01D01CEF81CD147C5DD830D6264A09D79710D728500E42F28B9D567048FFA9EFCB146DCC8';
wwv_flow_imp.g_varchar2_table(11) := '61A3AE0472891B6FCA3EEBB481C9B4AFB900702686FC8F12E3BF16CE6488820904DC402043F6D9FC05C58FE86EACB602207F78216EED150980F789820904DC4780D1FDA20FFF5AF6655D8DD75200AE2D783D2D3DDB574C9C4DD5151CEC0281A40870BA35';
wwv_flow_imp.g_varchar2_table(12) := '2DDBBF5EF6E9A4F657BC939602D0F768E96F88D88D841708A40001467473DFAF4A9F57E94AB26D692700E2BC6939273E2B5907B01F08B88180BC4320FBB66EB66A2500B31715FF8018FD583748B007042C2120FA76B08F5B52993595682300B317168FE5';
wwv_flow_imp.g_varchar2_table(13) := '9C7E698D5BA80504F42420FAF893B3E69768F3B3752D04405E25E544F2569F16F6E8D97560558A10F0331F7F5EF679BBFC694DBD5A245C7A0FBFFC5BFDDCD6188E7D41C0C5040635F679C75D705C00E62E2C194E8CEE759C040C00019504449F9F3D7FE3';
wwv_flow_imp.g_varchar2_table(14) := '252A9B8CD796E3021020639930CC2F0A2610F012013FF7D53BFE4B41470540FE810FC967F2115E20E045026C92D517045B4BD15101F01BBE5FB4D660EC0F02A944405C10942360C75C724C00662D2A9A2CAEFC5FED98E7681804F42070CDAC0525373865';
wwv_flow_imp.g_varchar2_table(15) := '8A6302C038FB81534EA35D10D0890063FC274ED9E38800E4DF55DC4F383C41144C2000024413E6DEB16E407B41B4E5FB8E080005E876612C130513088000110BA4F9E791032F070480CBC4BFCD015FD12408E84B80D1AD44C1DC506AA3720198BDA8E44A';
wwv_flow_imp.g_varchar2_table(16) := 'E1613F51308100088408701AD0981BA12D4AE6CA05801B3499F00201108821C039B5F96E404C65496E502F004CBD9349B2C06E20E02801E6406E28158099776FEA232E007CD351CA681C043425204600574C9FBFEE1C95E62915005F7DFD7784734203C4';
wwv_flow_imp.g_varchar2_table(17) := '3B2610008168022CDD97F64FD11BED5C572A0022F3F1BFF9D8194DD4ED7A028CF8B5AD75A23DFB2B1500623492F0020110484C40718E2813808282029F38C7C1F97FE2D0E3131020912397C85C5185429900EC3D3E42267F47558EA11D10702981AC4F8E';
wwv_flow_imp.g_varchar2_table(18) := '0C1FACCA766502C0021CE7FFAAA28A765C4D80F97C499F2AB7D7515F7B2B48FAFB8C2B732A699BB02308E84880ABCB156502C089FA135E2000022D13607C68CB3B59B3874A01E86D8DC9A80504529B0027A6EC60A94C0018110420B5FB2DBCB38840B2B9';
wwv_flow_imp.g_varchar2_table(19) := '6245734A04A0F1B646B61506A30E10F000811E8D3963BBAB4A04E06F072EED243C49130513088040CB04D2771CC9C96C79B7F6EFA144007A18069EFBDFFE58A1060F11C8AE3D2F4385BB4A042090C99538A30218DA000115045ACA19AB6C502200DCE018';
wwv_flow_imp.g_varchar2_table(20) := '01581531D4E30902AA72468900D4A7D5E2FCDF13DD164E5A454055CE28110032323102B0AA67A01E6F105094334A04801B0401F046B785971611682E672C6A22588D1201C848C345C0206DBC8140B204D2D55C37532200B5C93A9D42FB1946802A2B4E52';
wwv_flow_imp.g_varchar2_table(21) := 'D9E923547AE20B3AF5F5E7AE2DD2FEB3678E087F4E11E73C85A2A4B12B5CCDA8598900688CD916D3EA6AABE84CE941AAAE3C4DF5755522690C5BDA51552917E351E9537565A9F0EB00D5D7D7A86A1AEDD84C0002603160991CF268C9C508C0E2AAB5A8CE';
wwv_flow_imp.g_varchar2_table(22) := '08D48B51CD61AAABADD4C21EAF1961B5BF10000B8972313C2E2F3B66D698D33B9BE6CEBA8EEEFFD10C2AB86FA6ABCAB8AB869B7E5C34F4421A3F7604F9FD8DDD45F879F6CC57545B534178B99B406344DDED842ED6D7D5569011A80B9AD3A37B575A5E70';
wwv_flow_imp.g_varchar2_table(23) := '0B4DFC8761346C482F1A92DBD355E5DC73BB06FD906F8CA5D115A306D22DD3AEA10E1DD2E5A660292F3B0A11089270EF1B04C0C2D8C9E17FA8BA2B2F1F4219E9A975F733A75737CA9B349E32333B84DCA4F2B3C72002260DF72D40002C8C59A03E7CBFE3';
wwv_flow_imp.g_varchar2_table(24) := 'DCEC2E16D6AC4F5539BDCFA1A9378F0D8B80381D68180994EB63648A5A62875B10004BA9866F91F97CCCD29A75AAAC4104C685454018577EF63846028283DB260880DB22A689BD39BDBB8A91408408C891004E0734894EF26640009267853DA308241601';
wwv_flow_imp.g_varchar2_table(25) := '9C0E44A1D2761502A06D68DC6158500426458D04C4ADD0DA1A88809511B4AB2E08805D643D546F4E2F713A102902C2F7728880A0A0FF0401D03F46AEB01022E08A30C51809018841820D6D259048046AAACFB6B54A7CCF660210009B017BADFA78225021';
wwv_flow_imp.g_varchar2_table(26) := '6E114204DADE13ECFC2604C04EBA1EAD1B22E09EC04300DC132B57590A117047B82000EE88932BAD4C2C0265AEF427158D8600A4625435F2498A40F41F10559CFD9AF03B81E48264F75E1000BB09BBB4FECC0EE13FFBE5BC7D4F34EADDAB4BCC5F114A11';
wwv_flow_imp.g_varchar2_table(27) := '908F4D73299E94311B029032A1B4D6917E1784FF2FD753A5EDBF8D171281F4F4066191A2528BDB83D606AD0DB54100DA00CD0B5FE9777E0FD3CD63C74ED2C79F1C31D7DBBA204560FCD5E1270DD5D555B5B52A7CCF220210008B40C656E3EE3F07EEDEAD';
wwv_flow_imp.g_varchar2_table(28) := '238D8D782CD81F5F7B87D695BC49FFB7E563DABC754F9B4BE999F063C4EAEBAA63B1618B4940C50204C036CAE16703D8D684CD15CF9F378106F4CF315B3978E818EDDCF509EDD8F9F736979DBBF69AF5C9D300CEDDCFC974C8850B100017064D95C919E9';
wwv_flow_imp.g_varchar2_table(29) := '7E2AF8C914BAFEBACB6C6C12026023DC16AB8600B488C8DB3B4811F8DEECB1F4D843B369C9A29B68EECCEBE896BC096D2EDFBDE18A28A0EE3E558A72C675AB1000D785CC1983075CD883C68CEE4F13AF1F4693278E6873F9CEB78645398011401490E0AA';
wwv_flow_imp.g_varchar2_table(30) := 'AA3708802AD268070434240001D0302830090454118000A8228D764040430210000D830293BC4D40A5F7100095B4D1160868460002A05940600E08A824000150491B6D8180660420009A0504E6789B806AEF2100AA8937D3DEEE3D4769C94F5FA459DF7F';
wwv_flow_imp.g_varchar2_table(31) := '5AFB72E792E768F3B6CF9AF126D98F92FB25A07C8088FCBF064E9FDA4FA527BFA4B3678E524D159E2C942CE544FB410012917160FB1FFFB28B8E1F3FED40CBAD6FB2BCBC8AD66FD8D6FA2FB6F21B86512F92FD08C9E497226004EA891B01AAABADA08AF2';
wwv_flow_imp.g_varchar2_table(32) := 'AFA9ACF410050275ADAC15BB87084000422434985F3662800656246FC2E8518393DFB971CFD83FFE4BFC536099FC65A70F8B644FFCDC80FAFA9AA040F0D88A1B5BC4AC39021080E6E828FEECDB1386D0334F7E9F0AEE9BA97D7972D93CBA7DD65516108A';
wwv_flow_imp.g_varchar2_table(33) := '7F0A104A7E431CF1438D7C73F820FAFEBC1BE8AEF937D1982B87136BFCAADCA7AAE2646837D7CE9D301C02E004F566DACCEE9E4543727B6A5FFAE6746DC68BC41F859236BC47EC08205EF2CB84BFFEBA4BA8DB391D2933338DC65EF90D9A306E84594DAD';
wwv_flow_imp.g_varchar2_table(34) := '38253057B09034010840D2A8B0A30A0289925F267C74FBA3C4295346465A70B31C05E0342088A2556F108056E1C2CED613681CC78B8A1B92FF08C96416ABC1E9F2D117078FF6C19598B7F077E5479C07E40CA515042000AD80855DED20D0700AD090FC87';
wwv_flow_imp.g_varchar2_table(35) := '45F287AFE85F3EEA229A70F590848D7EB4E710D5D6D6073F67CC473E5FC36820B8C1656F4E990B01708A3CDA6D24C0C810B7F5CA4E1F11C9DF90CC8D1F10C55E30A0D0EBE4A90ADABCF5FDD02AF9D33A98CB58489E0004207956D8D306025CDCE72F13B7';
wwv_flow_imp.g_varchar2_table(36) := 'FA8C38F7F2DFDBFE316DD9B627A6D5D2D395F44AF116AAA9A96DF84C0845C74EDD1B96F1DE2A02108056E1C2CE5613283B238FFCE161FFE0DC7ED4B97327B399F776FC9DDEDDB1CF5C97C9BFB6E80DAAAA0A3F52BC53E79E949EDED1DC070BC913800024';
wwv_flow_imp.g_varchar2_table(37) := 'CF0A7BDA4020F2829F4CFE4B86E7D235E32EA5ACAC70426FDDF63EEDFAF00099C95F1991FC5DCEA30E995D6CB04C5D954EB6040170923EDA36090C1ED49F64F2CB0D991D328222D031337C5EFFBFAFEFA035EB36535593E4EF89E497C0DA512000ED8087';
wwv_flow_imp.g_varchar2_table(38) := 'AFB69E405D5DECADBA60F20F1BD8A4B2AC8E9974EDF85194D921D3DC5E5D5D632E77EA2293BF6D3F46322BC1024100D0099411A8ACAAA3A757FDB9497B43060FA04BA2923FB4435656265D3A32F63660A7E0B01FC91FE2D49E3904A03DF4F0DDA4099457';
wwv_flow_imp.g_varchar2_table(39) := 'D4D2C34F6CA0FD078E9ADF91E7FCC32F4AFC07501562B8FFB75D4DEF0274EEDA2BA586FD260C871620000E818FD7AC8ECF0378F0B1123A7EA23C9EB9496FABA8ACA565BFD848FB0F1E33BF23933F74CE6F6E8C5890C9FFFA961DE2565F78D82F933FA343';
wwv_flow_imp.g_varchar2_table(40) := 'E788BDB0D85E021080F612B4F0FB3A3E0FE0D3CF0FD39BEF7CDE662F65F23FFC4454F2475CF08B5731923F1E157BB64100ECE1DAA65A757C1E407ABA9F865DD4B74DFE9C2DAFA1A562D87FE050C4915F267F82737ED908925F5250572000EA58B7D8928E';
wwv_flow_imp.g_varchar2_table(41) := 'CF0358F9D49DF48D81E7B6687BF40EC123FFCF37D2C143C7CD8FE25DED373F140B31C9CF18A5F2B05FB8ECF80401703C044D0DD0ED79001D33D39B1A98C49ABCE057F078091D3ADCCEE4EFD28B70CE9F04F076EC020168073C7C3596804CFEA5CB45F21F';
wwv_flow_imp.g_varchar2_table(42) := 'F9DAFC706833B7FAE44E718FFCC1E40FFF2458EE87623D010880F54C3D5B63D9D91A2A585E71798BF500000DFA494441544C87A2927F580BB7FA9A5CED97C37E24BFB23E040150863AB51B92C9FF9048FEC3474E988ECA233F92DFC4D16441971508802E';
wwv_flow_imp.g_varchar2_table(43) := '9170B11DA1E43F7A34FC604E24BF3B020A0170479CB4B5D2AAE4EFD2B5B7B8E087737ED5818600A8269E42EDB529F92BAA29FA9C5F267F7A46560A91718F2B1000F7C44A2B4BE327FF406AF69C5F26FFD6A89FF776398FBC96FC3A051202A053345C624B';
wwv_flow_imp.g_varchar2_table(44) := 'FCE41F2092BF7F420F2A64F26FD9DEE4B7FD726724BFA4E05C810038C7DE952D9F2EABA6879617516B2EF89D2DAF14C37E91FCB58DCFF073A5E7A96934042035E36A8B57C1E47F7CBD48FE5366FD2D5DED97C9BF590EFB91FC26339D1620003A4543635B';
wwv_flow_imp.g_varchar2_table(45) := '42C91FF9BF17279BFCB5B50D0FFD648CD12DD3AE89F2B2E97FEE11F561CAADEAE6100440A388A87C1EC09D4B9EA3CDDB3E4BCAFB3362D8BFF489626A4FF2CB86FE79E18D74F5E503E5624469F88F41223660512101088042D82D35A5F27900E5E555B47E';
wwv_flow_imp.g_varchar2_table(46) := 'C3B6964C2299FC0DE7FCAD1FF6878EFCB291258B6EA231A3135F2494FBA0A827000150CF3C618BAA9F07307AD4E084B6C80F4ACF54D183E29CFFD8B152B91A2CAD1DF6CB2FDDB3E04633F9390EF81289360502A04D2888543E0FE0C965F3E8F6595725F4';
wwv_flow_imp.g_varchar2_table(47) := 'FED4E94A5ABABCFDC3FE7BE4B0FF8A0109DBF1D2073AFA0A01D02C2AAA9E07D03727F153754F9656D2838F16D1B1E36D3FF233C668C9E29BC5397FD3E4179B3523EE6D732000DE8E7F8CF7C173FEC78AE8E4A933E6674387E45273BFF00BDDEA8B3CE7BF';
wwv_flow_imp.g_varchar2_table(48) := '7BFE7769CCA87E661D8917701720311BFB3F8100D8CFD8352D0402063DB5E2B526C97FD1D041346C68E2448E4E7E79849717FCAE4E7AD88F8B024E7610088093F4356BFB777FDE4D7BF61E30ADBA581CF92F1E72A1B91EBD5076B692E48F7C228FFC8BEE';
wwv_flow_imp.g_varchar2_table(49) := '98685EF08BDE5FAEC75E04F4C60840FAAE638100E81815076C92FF65D7AB7F7CD76C39A7774FBAA88523FF1B7FDD41A1E49747FEBBE64FA4F16372CD3AE22DC8FD9A6EC708A0290FB56B1000B5BCB56D6DDB3BFBA8BCA22A681F638C2E1B3934B81CEFAD';
wwv_flow_imp.g_varchar2_table(50) := 'AC3CFE917FDC95CD27BFAC0B230049419F0201D027168E5AF2F6F6BD66FBFD2EEC43991DE23F0DF88C18F6BFB1B5F547FE50E5425B428B986B400002A041109C36413EC3FF83DDFB4C332EE8DBCB5C8E5C9017FCB6440DFB17DF39919239F247D6D37439';
wwv_flow_imp.g_varchar2_table(51) := 'F54F019AFAABD71A0440AF783862CD3B3BBEA4D0D03C3D2D8D7AF63C27C68E13A7CA483EC927F29CBFFDC91FD30C3628260001500C5CC7E6DE7E2F3CFC3FFFFC1C62E29FB4B33E10A003878ED3B6B73FA037B66EA7BABAD05FF5115997FC4C3685E21001';
wwv_flow_imp.g_varchar2_table(52) := '08806DE0DDD1B1E50F7F3EFCE80B93C2C953A78349FFD6BBBB69D3EFDFA0F776ECA6A3C7C28FFA963BDE3DFFC6360FFB43230D590F8AF3042000B6C5C01DE7B6EFEDDCDF844059D9D960D21FF92AFCDF7A8576C8EE710E15DC379392FF914FE89BDE9DEB';
wwv_flow_imp.g_varchar2_table(53) := 'EE390440F708D96CDF5BEF8687FFF19AEA949549DFBE7624DDFFA319F4CC2F6EA521B93DE3ED96F436DC05481A95921D21004A30EBD90817E3F1BF7FD27404202DED764E17BAE1FACBE90191F42B7F7507DD31773C0D1B12FFCE80DCBF7DC51D23A5F6F9';
wwv_flow_imp.g_varchar2_table(54) := 'A8EFB72100FAC6C676CB1863943B2027D84EAFF3BAD3A4EF5E45CB1EC8A715FF761BCD9B39862E1649EFF7597B2D43684EB0BDF09BB5F587EBC55232042000C9504AE17D1EF9591EFDF2D179F4D4E37368E6D4D194DB3F3B85BD55EB9A1B5A8300B8214A';
wwv_flow_imp.g_varchar2_table(55) := '36DBD8A777579B5B08572F061DE195E0124E0182181C7A830038041ECD82800E0420003A4401368080430420000E8147B3A94DC02DDE4100DC1229D8090236108000D800155582805B084000DC1229D8090236108000D80015557A9B809BBC8700B8295A';
wwv_flow_imp.g_varchar2_table(56) := 'B015042C260001B01028F3A599B55556D69ACB58081328AF087361CC474C94F0A758524DC0A7BAC1546E2FCD9F61BAB7FFE0D7E63216C204F61F3C69AEA4A5773097B1E00C01088085DC33323B136B3CA2BDBB7D0F6D79EB730B6B777F55FBF69FA2A28D';
wwv_flow_imp.g_varchar2_table(57) := '6F9A8E74C854F71364B3519B17DC563D04C0C288F9C42940C7ACEE668D2B9EFB03DD7ED72A5AFAC4267AECDF5FF56C59F6CBDFD35DF7FE9A7EF6F06A3A555A16E49396DE91323A740E2EE3CD390210008BD967667523D9B943D55657D704FFB79D0F77EF';
wwv_flow_imp.g_varchar2_table(58) := '23AF968F3EFEC24C7CC985F9FCD4A94B4FB988E2300108800D01E8DA2D873A76EA4114FBA76FE4F5577A461675EB7E01F9FDF1FFDF01AFF351EDBF4F7583DE688F913C15E89EDD9FBA9CD387B23A6507D7E5364F1621869DBBF6A26ED9FD048F1C922380';
wwv_flow_imp.g_varchar2_table(59) := '54EC076EF4498D00300AB8114E7B6D66E282607A464792A7057244E0D922AE8BC8F37D9F2F7C9BB4BD6C53FEFBF52C7CBFD44667D508401DF3A400D81837549DE204C4B14349CE28110055CEA4789F807B5E22E0AB4E1D012045CE78A97FC057BD08586D';
wwv_flow_imp.g_varchar2_table(60) := '4D5A7D46BDD575C6AB4FC908409533F11CC43610702301E65373DAAC46006A7D556E0C026C0601A708F8AB53E8226045FFBA4AA740A25D107023015539A36404B0BE6086BCA551E3C640C066106889800D9FD734E68C0D5537AD528900343679B4718E19';
wwv_flow_imp.g_varchar2_table(61) := '088040F30494E58A3201608C9439D53C5B7C0A02DA13F8529585CA0480730E01501555B4E36E020A0F96CA048038DBE3EEA8C07A10882560CB1683526F04408CED22BC4000045A26A03057948D00B86140005A0E3DF6000152992BCA0460489FDD7B456C';
wwv_flow_imp.g_varchar2_table(62) := '0D5130810008242650D9982B89F7B0F013650250505020929F7D6AA1EDA80A041C256047E3E26ED9870DB96247EDB1752A138060D38CE3342008026F2090800027A539A2540098C136135E20000289097096BA024001FE7BE1391705130880402C011E48';
wwv_flow_imp.g_varchar2_table(63) := 'F7FF3676B37D5B948E00563F97774864FF07F6B9839A41400D013B5A91B9F1F233938ED85177A23A950A80348271FA939CA38000083425E0446E2817001F3320004DE38E35100812603EDA488A5FCA0520CB38B54DF8B85F144C2000026102070EF7EAB1';
wwv_flow_imp.g_varchar2_table(64) := '3DBCAA6649B900AC5AB5A04EB8F682289840C095046C32FAF9CD05DF52F21CC048FB950B40B0713F3D2FE6E29A8778C704022050EF3702FFED0406470460CD7FE4C953803F3BE130DA0401FD08F0575F5C35E3801376392200D2511F19CBE51C0504BC4E';
wwv_flow_imp.g_varchar2_table(65) := 'C047FC29A7183826002F154E97BF0A7CCD29C7D12E08B485800DDF79AD31176CA8BAE52A1D1300699A8FB31FCB390A0878950033FCFFEAA4EF8E0AC04B2BA7BE4FC4373909006D83807304F8A6D5AB267FE85CFB448E0A8074DCE733EE15F37251308180';
wwv_flow_imp.g_varchar2_table(66) := '770830AA0818FE1F3AEDB0E302F0D2B3333E638C1E701A04DA0781960858F93933D8BDAFAC9AF2B99575B6A52EC705401A5D7B22F03431FAAB5C4601010F10D8B67AE5D4421DFCD44200D6AF9F11F0B1C0ED02084E0504044C294C2038F4F7CDD3C5432D';
wwv_flow_imp.g_varchar2_table(67) := '0440C290A7029CF86D62D910051308A4220183719AABC3D03F04571B019006AD2D9C562C44E06772190504742260852DE25AD70F5717E66DB0A22EABEAD04A00A4534204961327F9B70272150504528400FBD5EA15798EFDE22F1144ED04401ADA999F58';
wwv_flow_imp.g_varchar2_table(68) := '20E67F11051308B89E0027DA30B8F707FFA2A3235A0A80FC93E1CE46C66462BC444768B009049227C037753132E61414C8C7E227FF2D557B6A2900D2F955AB6EAA5CB3226F1A715A26D75140C029026D6D97337A7C4D61DE14D997DB5A87DDDFD356001A';
wwv_flow_imp.g_varchar2_table(69) := '1C677CCDCABC07883379DB24D0B00DEF20A03D815A223667ED8ABCFBC49C93C62F9FC6B699A6AD5939F53786C1C712B14F082F10D09A00FFD0E07CEC9AC2A9ABB536B3D138570880B4F5E555D3DEC9A83E33522C2F15453E564CCC3081803604649F7CA4';
wwv_flow_imp.g_varchar2_table(70) := 'B37172D4CB2BA7297FB65F5B29B84600A4832FBC707BF59AC2BC8240800D2746BF93DB5040C04E0249D4CDC518BFC8E70B5C2CFAE683F2027612DFD1661757094088DA2BFF3975AFB8407833231A27B6C9A70C8B192610504B8013DB6C101FB5B6306FBA';
wwv_flow_imp.g_varchar2_table(71) := 'FC25ABDAD6AD69CD950210727D7561DE36A1BAE318A3ABC4B61745A911051308D84940F6B1D5F2E0B3B670EAB75E2E9CB6D3CEC6ECAEDBD5021082B37A45DEDB42086EE546C6F9E28E817CC28AE37F6619B20DF39421B04F24FD8F651F137D6D8E3CF8A4';
wwv_flow_imp.g_varchar2_table(72) := '8267292100A140AC5D75D30971C7E04911A04144FC0611B067C5670745C10402AD2620BE20FBCE0ACED977449FCA1549FF73D9C7C4F69499524A0022A3B2A670DA6BAB0BF3EE1281BBD0C7D94871D1503E74648B985744EE876510300930927D638B587F';
wwv_flow_imp.g_varchar2_table(73) := '907CBE4B65DF1165F1DA955353F667E9292B002288E6249F3D282E1A2E13C1BC46CC3B0B11C815A70A798CB187493E9390F35D6267A5FF2BAB680F9373048E5030E67C53B00F709617307C8364DF08F691C2BC47D63C3B45F609E72C54D4B22704209AA5';
wwv_flow_imp.g_varchar2_table(74) := '08F43E71AA50B27AC5D487D6144E9BBC66E534A9F67D45F059767AC7CC8C6A5FF73A5F20C7F0F92FF4A7A50F149D6530E381619CF1113E834611F38D46D18F818C8D8C918C15713E58C64EC650C652C654C656C65894BE0D319F3639D807564E2D794583';
wwv_flow_imp.g_varchar2_table(75) := 'C77345F75315EB9E1480E6C03EFDF4C49A175E98727AFDB3338EBEFCECE4832F3E73F317A2B37CBA7AE58C8FD7AE98F6C14BABF2FEB666C5941D28FA3190B1913192B1923193B193315C2F6229632A63DB5CEC233FF3CA3204C02B91869F201087000420';
wwv_flow_imp.g_varchar2_table(76) := '0E146C0201AF1080007825D2F01304E2108000C481824DDE26E025EF21005E8A367C05812802108028205805012F1180007829DAF01504A2084000A28060D5DB04BCE63D04C06B1187BF20104100021001038B20E035021000AF451CFE82400401084004';
wwv_flow_imp.g_varchar2_table(77) := '0C2C7A9B8017BD87007831EAF019041A0940001A416006025E240001F062D4E13308341280003482C0CCDB04BCEA3D04C0AB9187DF202008400004044C20E055021000AF461E7E8380200001101030799B8097BD87007839FAF0DDF30420009EEF0200E0';
wwv_flow_imp.g_varchar2_table(78) := '650210002F471FBE7B9E0004C0F35DC0DB00BCEEFDFF030000FFFF480BD1A400000006494441540300857C9AD3A57A5DAD0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(15452400792839046514)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000001F3494441547801EC94B94B035110C6BF158D8917DA88B746524525222A78375A6825D8D9D9D95AFA4709565AA88D20788BA2222278C683804173ED66739809BB';
wwv_flow_imp.g_varchar2_table(2) := '2181DDB7A32902B281092F339399DFFBDEBC57B6B8BC962EA595A1C41F1BC056C05680A540B553C1CC64ABA9B95B252872E84F179A05303AD48DF9399FA9B9AAAA313EDC89B812FE35040B8053B5B7A70D631908558D71D273392C8034D2B93F182D1AEA';
wwv_flow_imp.g_varchar2_table(3) := '5D383EBD872CC7E1F5D41AA598FA58001224D30214585C18C2F2D244D6BADD4DE4621B0B4057E0E13988F58D7343A318754D6B62D151A8F128B984C602903405BADA1B4C079162D449929019C60806FA1AD1D6E22297D05800BA02C24A5A505513F0799B';
wwv_flow_imp.g_varchar2_table(4) := 'E17F0FE2F9C5FA6AB200B4DA20998D8E80FC947376E147E053412299C4FB870C87B38EDC42630148164740F21F9E3D61EFF01E915014D7B701382A6B848DF5200B20A54D16ED345F81CDEDEB6C9D9DDD5B1C1C3F405154C84A0C158EAAAC9FF3C502A0C1';
wwv_flow_imp.g_varchar2_table(5) := 'A262B4D3FC177176DA8BFD93479C5FFA118D2A981AF3A0D7DB41A96C630188AAED1FDDE1EB3B8CF1110F06FBDB45A986B1A201067C9D585D99CD3CC36EC306564E16803E8446C526333B775696E742FA71E51C160B16C0E5CD9BE1EB973F90FAFAE2EAD5';
wwv_flow_imp.g_varchar2_table(6) := 'A265619805F01648616BD7CF32CA2D6C21FEC5021097282E6A03D80AFC7F05ACEEC80F000000FFFFE6A2913B000000064944415403005269321060A718FD0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(15452399618384046497)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065632Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDD077C1CE59DF0F1FF36595DB2244BB2E91DD36CAABBE1B0433F5A020402A126402E81BB1CEFE525E593CB9BC225C785408E231748EE42F2';
wwv_flow_imp.g_varchar2_table(2) := '262F841E08394A08B86087506C0C04126CE382BAD5DBAEB4FBCEB342605BDA9D59EDECEE33F3FC8CD792769E9979FEDFFFA0F9CF336583975CF7608217066C036C036C036C036C03666D0341E10F020820800002081826204201605CCA09180104104000';
wwv_flow_imp.g_varchar2_table(3) := '010A00B6010410400001048C1350013302A0147821800002082060980005806109275C0410400001D305C6E2A7001873E05F0410400001048C12A000302ADD048B0002082060BAC078FC1400E3127C450001041040C020010A0083924DA80820800002A6';
wwv_flow_imp.g_varchar2_table(4) := '0B7C143F05C047167C8700020820808031021400C6A49A4011400001044C17D8397E0A809D35F81E010410400001430428000C4934612280000208982EB06BFC1400BB7AF01302082080000246085000189166824400010410305D60F7F829007617E167';
wwv_flow_imp.g_varchar2_table(5) := '0410400001040C10A0003020C984880002082060BAC0C4F82900269AF00E020820800002BE17A000F07D8A091001041040C07481C9E2A700984C85F7104000010410F0B9000580CF134C780820800002A60B4C1E3F05C0E42EBC8B000208208080AF0528';
wwv_flow_imp.g_varchar2_table(6) := '007C9D5E824300010410305D2055FC1400A964781F0104104000011F0B5000F838B984860002082060BA40EAF8290052DB3005010410400001DF0A5000F836B504860002082060BA40BAF82900D2E9300D0104104000019F0A5000F834B1848500020820';
wwv_flow_imp.g_varchar2_table(7) := '60BA40FAF82900D2FB30150104104000015F0A5000F832AD04850002082060BA805DFC140076424C470001041040C0870214003E4C2A212180000208982E601F3F0580BD112D104000010410F09D000580EF524A400820800002A60B38899F02C089126D';
wwv_flow_imp.g_varchar2_table(8) := '104000010410F099000580CF124A380820800002A60B388B9F02C09913AD104000010410F095000580AFD249300820800002A60B388D9F02C0A914ED104000010410F0910005808F9249280820800002A60B388F9F02C0B9152D114000010410F08D0005';
wwv_flow_imp.g_varchar2_table(9) := '806F5249200820800002A60B64123F0540265AB4450001041040C0270214003E4924612080000208982E9059FC14009979D11A0104104000015F085000F8228D04810002082060BA40A6F15300642A467B0410400001047C204001E08324120202082080';
wwv_flow_imp.g_varchar2_table(10) := '80E90299C74F0190B91973208000020820E079010A00CFA7900010400001044C17984AFC14005351631E0410400001043C2E4001E0F104D27D0410400001D305A6163F05C0D4DC980B0104104000014F0B5000783A7D741E01041040C07481A9C64F0130';
wwv_flow_imp.g_varchar2_table(11) := '5539E6430001041040C0C30214001E4E1E5D4700010410305D60EAF153004CDD8E39114000010410F0AC000580675347C711400001044C17C8267E0A806CF498170104104000018F0A5000783471741B01041040C07481ECE2A700C8CE8FB91140000104';
wwv_flow_imp.g_varchar2_table(12) := '10F0A400058027D346A711400001044C17C8367E0A806C05991F0104104000010F0A5000783069741901041040C07481ECE3A700C8DE9025208000020820E039010A00CFA58C0E2380000208982EE046FC14006E28B20C0410400001043C264001E0B184';
wwv_flow_imp.g_varchar2_table(13) := 'D15D0410400001D305DC899F02C01D479682000208208080A70428003C952E3A8B0002082060BA805BF15300B825C972104000010410F0900005808792455711400001044C17702F7E0A00F72C59120208208000029E11A000F04CAAE8280208208080E9';
wwv_flow_imp.g_varchar2_table(14) := '026EC64F01E0A626CB420001041040C0230214001E4914DD4400010410305DC0DDF82900DCF5646908208000020878428002C01369A2930820800002A60BB81D3F0580DBA22C0F0104104000010F085000782049741101041040C07401F7E3A70070DF94';
wwv_flow_imp.g_varchar2_table(15) := '25228000020820A0BD000580F629A2830820800002A60BE4227E0A805CA8B24C0410400001043417A000D03C41740F01041040C07481DCC44F01901B57968A000208208080D60214005AA787CE2180000208982E90ABF829007225CB72114000010410D0';
wwv_flow_imp.g_varchar2_table(16) := '58800240E3E4D0350410400001D30572173F0540EE6C5932020820800002DA0A5000689B1A3A860002082060BA402EE3A700C8A52ECB4600010410404053010A004D1343B710400001044C17C86DFC1400B9F565E908208000020868294001A0655AE814';
wwv_flow_imp.g_varchar2_table(17) := '0208208080E902B98E9F0220D7C22C1F0104104000010D052800344C0A5D4200010410305D20F7F15300E4DE9835208000020820A09D0005807629A1430820800002A60BE4237E0A807C28B30E0410400001043413A000D02C21740701041040C07481FC';
wwv_flow_imp.g_varchar2_table(18) := 'C44F01901F67D682000208208080560214005AA583CE2080000208982E90AFF82900F225CD7A104000010410D048800240A364D0150410400001D305F2173F0540FEAC5913020820800002DA08500068930A3A820002082060BA403EE3A700C8A736EB42';
wwv_flow_imp.g_varchar2_table(19) := '00010410404013010A004D12413710400001044C17C86FFC1400F9F5666D08208000020868214001A0451AE8040208208080E902F98E9F0220DFE2AC0F0104104000010D0428003448025D4000010410305D20FFF15300E4DF9C35228000020820507001';
wwv_flow_imp.g_varchar2_table(20) := '0A8082A7800E2080000208982E5088F829000AA1CE3A11400001041028B00005408113C0EA11400001044C17284CFC1400857167AD08208000020814548002A0A0FCAC1C01041040C0748142C54F01502879D68B000208208040010528000A88CFAA1140';
wwv_flow_imp.g_varchar2_table(21) := '0001044C17285CFC140085B367CD082080000208144C8002A060F4AC1801041040C0748142C64F0150487DD68D000208208040810428000A04CF6A11400001044C17286CFC140085F567ED08208000020814448002A020ECAC74A240C27A8B97881F0CAC';
wwv_flow_imp.g_varchar2_table(22) := '54F21701046C050ADD8002A0D019306CFD8944424646866578A84706FA3BA4AFA7597ABBD5ABC5FACAABB7DB0F06CDC9BCF6F7B6C9D060B7C4A28392888F1AB6A5132E02FA0B5000E89F23CFF7306EFDF28F0EF7495F6FABB5937F5FD44E7FA0AF438606';
wwv_flow_imp.g_varchar2_table(23) := 'BA243ADC6FED2078C5A2FE3250795545DE60FF0EE9B7F2DED3DD64E5BE495441101F8D797E9B260004B21728FC1228000A9F035FF740ED04BA3BB75A3BFD16890EF5CA486C48E2A3239248C47D1D37C18D09A83CC7E323326A8DFAC4A20332D0D72E5D3B';
wwv_flow_imp.g_varchar2_table(24) := 'B6C88035FA93B04683C65AF12F020814428002A010EA06AC73D43ACAEBB586F6FBAD61E08435026040C8849881801AFDE9E9DC26B1D8600673D11401FF08E8100905800E59F0591FD4915E9FB5F357C3DA3E0B8D705C14181D8D8ADA4E8606BBAC112175';
wwv_flow_imp.g_varchar2_table(25) := 'F1A38B0B67510820602B4001604B44834C04D4907FAF75BE57FD72CF643EDA9A2990B04E050DF47558A7889AAD2280D342666E052646AD47CC14007AE4C117BD5057F70F0E74FA221682C8AF4072D4A8A759D4F502F95D336B43C05C010A007373EF7AE4';
wwv_flow_imp.g_varchar2_table(26) := 'EA482E3E3AE2FA7259A01902B1E8A00CF4B50BD78C98916F93A3D425760A005D32E1F17EA8F3B823195CD0555F5F2DC71D7D909CBAFC1839FB8C13E49C33E7F1F288C159A71D2FCBFF66AEECB377BDED563B6B668D84C3CE7FCDA8DB077BAD91008A005B';
wwv_flow_imp.g_varchar2_table(27) := '5A1A2090B580F3FF33B35E150BF0AB803A721BECB71FFA0F874372D49107C935579C215FFCBBB3E4F39F5D2E575CBC482EFEF83CF9E4F927F0F288C1A72E982F575FBA443E7BC57269A8AF4EBB599FB6EC682BCF67C859A7CFB36D3BBEA091D890A86746';
wwv_flow_imp.g_varchar2_table(28) := '703A605C84AFFE12D0271A0A007D72E1D99E0C0D768ABA982B5D00B53515F28F5F38476EFEFBD364D99203649F3DA7CBB4A270BA5998A6B9C0FEFBD4CAAC99D353F63210084A301C9190F53AE4A05972C9854BE5983907A46CBFF384587440FA7BADD301';
wwv_flow_imp.g_varchar2_table(29) := '092E0CDCD985EF1170538002C04D4D0397A52EFC1B1989A68DBCB4649A7CF57F9D2F738FD8236D3B267A4F20144CFD2B4415003B47140C86E46F961E29271C3F7BE7B7537EAF6E2355CF92E074404A2226785040A72EA7FEBF57A75ED2176D054663C369';
wwv_flow_imp.g_varchar2_table(30) := '8FFE0301910B3FBE441AEB2BB58D818EE548C0CAFD84255B1BC492F987C809C71E3261D2646FA8EB4AFAFBDAB83B60321CDE43204B010A802C014D9F7D341E13AB0248C9306B569D7CECA443534E67828102AA085878981C7FCC418E82571706F6F7B65A';
wwv_flow_imp.g_varchar2_table(31) := '9B19A7031C81D1486301BDBA4601A0573E3CD69B84D87DB0CBDC23F693A0F50BDF6381D1DD5C0B58A3034B171D6E8D041CEC684DB1E8A0A8D301711E2BEDC88B46083811A00070A2449B490512095500A4B9EFDFDAF1EFBDD78C49E7E54D04C4DA3E962C';
wwv_flow_imp.g_varchar2_table(32) := '544580B31122753A60A0AFDD3A1DC0470BB3F5785340B75E5300E896118FF5279E48FDCB381808494545A9C722A2BB7915B04602962C9CED7824203ADC277D3D2D9C0EC86B9258995F052800FC9AD97CC4658D0048BACF70B17EB95B7FF3D113D6E16501';
wwv_flow_imp.g_varchar2_table(33) := '6B235992BC26C0D9E9003512D0D7C36383BD9C7233FBAE5FD41400FAE5C4333D52FBFE44DA0A40D428AFF007015B01EB74C0D2C5D6E980E39C9D0E50D704A8D301DC22682B4B0304520A5000A4A461020208E45B60C982D932EFF8C31CAD363ADC2FBD9C';
wwv_flow_imp.g_varchar2_table(34) := '0E706445A3C20BE8D8030A001DB3429F103055C03A1DB0583D27C0E148803A1DA06E118CC7D35C8C6AAA257123602340016003C4640410C8B3805504242F0C745804A89180B1C706AB935279EE2BAB43C091809E8D2800F4CC0BBD42C078814C4E078C3D';
wwv_flow_imp.g_varchar2_table(35) := '36B849B826C0F8CD06800C04280032C0A2290208E451C01A09C8F87400CF09C86382589553015DDB5100E89A19FA850002225611A04E07CC73F80142D1E13EE9EF6D13B1B93BC56AC05F048C17A000307E13000001FD0516CF3F549C160163A7035A7862';
wwv_flow_imp.g_varchar2_table(36) := 'A0FE6935A487FA864901A06F6EE81902088C0B5823018B171C2A2738BC3050150103FD1D5C1330EEC757042611A000980485B71040404F814C2E0C8C0EF54A5FF25304B93B40CF6C9AD12B9DA3A400D0393BF40D01047615502301EA39010EAF09884507';
wwv_flow_imp.g_varchar2_table(37) := 'A4BF97D301BB22F2130263021400630EFC8B00025E11B08A8025199C0E880EF74BF2B1C189B85722A49FBE11D03B100A00BDF343EF10402085C0928C1E1BDC277DEAB1C1F1D49F5E996235BC8D806F0528007C9B5A0243C0E702D648807A4E80F3BB03AC';
wwv_flow_imp.g_varchar2_table(38) := 'D3013C27C0E71B855EE1E9DE1B0A00DD3344FF104020B5802A02ACD301CE3F40A8CF3A1DD02689041706A646658A29021400A6649A3811F0B1801A09987FC2E18E2254D704F4F5340B8F0D76C445A3290BE83F230580FE39A28708206027608D042C9A7F';
wwv_flow_imp.g_varchar2_table(39) := '70060F0BB24E07F477F0B0203B57A6FB5A8002C0D7E9253804CC12500F0B9A7FFC618E8256CF09E8E739018EAC6894B98017E6A000F04296E823020838165834FF106B24C05911A09E13D0D7C373021CE3D2D057021400BE4A27C1208080FA00A1C50B54';
wwv_flow_imp.g_varchar2_table(40) := '1130DB11068F0D76C444A38C04BCD19802C01B79A297082090A140F27480D30B033F7C6C300F0BCA9099E61E16A000F070F2E83A0208A4175894BC30D0F9E980FEDE362E0C4C4FCA5407025E694201E0954CD14F04109892C0D8E90067454074B84F929F';
wwv_flow_imp.g_varchar2_table(41) := '22C87302A664CD4CDE12A000F056BEE82D02084C41401501F3E71DE968CEB1BB035A24C1670738F2A2D1EE02DEF99902C03BB9A2A708209085C0A279074AF216C140C07629D1E4070875080F0BB2A5A281870528003C9C3CBA8E000299092C5A70885504';
wwv_flow_imp.g_varchar2_table(42) := '387B62E0F0508FF4F777582BE0B1C116027F1D0A78A919058097B2455F1140206B8145F30F5F6F59AB000010004944415492F9271CE16839EA74405F4FAB703AC011178D3C264001E0B184D15D0410C85E205904387D62A0BA30B0CF3A1DC03501D9C3FB';
wwv_flow_imp.g_varchar2_table(43) := '7E09DE0A9002C05BF9A2B70820E09240F27480C30B03D5E98081BE7697D6CC6210D0438002408F3CD00B04FC27E08153E7C90B03D5E9000717060E5B2301EAD1C1FE4B1411B925E0B5E55000782D63F417018D0482C1D4BF4212E2810AC0B2747C3A2091';
wwv_flow_imp.g_varchar2_table(44) := '90FE3EF5A0A0116B2EFE22E07D81D4FFF77A3F36224000811C0B14154552AFC1DA61468763A9A76B34453D31708183D301F1D11119E054804699D3A92BDEEB0B0580F772468F11D046A0BCAC34655FD495F3ED3B7A534ED76DC242F59C0007A703A2D101';
wwv_flow_imp.g_varchar2_table(45) := '51D704E8D67FFA8340A6021400998AD11E01043E14A8ABAB924020F5AF918D9B9B3F6CEB856F1C9D0EB0463606FB3BB935D00B09CD631FBDB8AAD4FFE77A311AFA8C0002791598D9502D813405C09FDFDE224DCD9D79ED53B62B5B34EF609973D4016917';
wwv_flow_imp.g_varchar2_table(46) := '138F8F081704A62562A2070428003C9024BA8880AE02331B2BA4B8B8286DF79E5BB1C15B9FB0171059B6F408292D491FD7C848346DDC4C3449C09BB1520078336FF41A012D04A65795C87EFBD6A7ED4B5353BB3CFC9BB59E2A0202C1A01CE5601480CF0A';
wwv_flow_imp.g_varchar2_table(47) := '489B7A266A2E4001A07982E81E023A0B144F0BCB69CBE688DD6DF49BDF6B919FDEFB8CBCF5F6D6642190B0CEA3EB1C9775825FF6D9B3266D17D5CEDF2BB73AA60D8489590B78750114005ECD1CFD4640138163E7EE2D071EB0AF6D6FBA7B06E4B7FFF327';
wwv_flow_imp.g_varchar2_table(48) := 'AB1078569E7AF65559F3D25FE495D736CB2BEBF47ABD6CF5E94FAF6E94ADDBD33FF96F7434268978DC366E1A20A0AB000580AE99A15F087844C03A652E179D3F5F4ACBCA1DF5B8BBA75F36BCF99EAC7A71833CF7C2ABF2DCF37ABDFE60F5E9F995EB65F5';
wwv_flow_imp.g_varchar2_table(49) := '9AB7D3C6138F8F483C319AB60D134D10F06E8C1400DECD1D3D47401B81C30F99219F3877A10443691E0CA44D6F5DEA883A8DA15E2E2D8EC520906F010A807C8BB33E047C2A70FAC987C8659F3C490201737EAD24F884409F6ECDCEC3F2724B73FE4FF572';
wwv_flow_imp.g_varchar2_table(50) := '96E83B021E1138EDE443E5B3579E2EE515551EE931DD44C05C010A0073734FE408E444E0A445FBCBB5572E97597BEC2962777B80F007012F0B78BBEF1400DECE1FBD47404B81E3E6CC92AF7CF134B9E0BC93A4BCDCD9C5815A0642A710F0B10005808F93';
wwv_flow_imp.g_varchar2_table(51) := '4B68081452A0A6BA44CE3FF308B9E3BB97CA97BEF8093965F909B2D75E7B48D1B41231EA62C142268175E754C0EB0BA700F07A06E93F029A0B94144764EEE133E58A4F9E20FFF0B953E486EBCE902B3FB54CCE3B7B899CB2ECB8B1D7F2E3AD02418FD769';
wwv_flow_imp.g_varchar2_table(52) := '1F3B41CE3C6DBEEC31AB51388521FCF1B10005808F934B6808E82410080464667DB91C7BD42C597EE24172E13973E5CA4B168CBD2E9E2F576AF2BAFC93F3E4D20B8E97AF7FE96C99D5502BFC41607201EFBF4B01E0FD1C12010208E4406068784402C150';
wwv_flow_imp.g_varchar2_table(53) := '0E96CC2211D0438002408F3CD00B0410D04C201E4F583D52CF39B4BEF01781DD04FCF02305801FB2480C08208000020864284001902118CD11400001044C17F047FC1400FEC823512080000208209091000540465C344600010410305DC02FF15300F825';
wwv_flow_imp.g_varchar2_table(54) := '93C481000208208040060214001960D11401041040C07401FFC44F01E09F5C12090208208000028E0528001C53D11001041040C074013FC54F01E0A76C120B0208208000020E0528001C42D10C01041040C074017FC54F01E0AF7C120D0208208000028E';
wwv_flow_imp.g_varchar2_table(55) := '0428001C31D10801041040C07401BFC54F01E0B78C120F0208208000020E0428001C20D10401041040C07401FFC54F01E0BF9C1211020820800002B6021400B644344000010410305DC08FF15300F831ABC4840002082080808D0005800D109311400001';
wwv_flow_imp.g_varchar2_table(56) := '044C17F067FC1400FECC2B5121800002082090568002202D0F13FD24101B89CBE0504CFA06A2BC343450B95139F2D336472CFE10F06B1414007ECD2C717D28F0E63B2D72D74F9F939BBEF20BB9F91BBF92AF7DEB3E5E1A1AA8DCA81CDD7DEFF3F2D74DED';
wwv_flow_imp.g_varchar2_table(57) := '1FE68F6FC6041289B88C8C0C4B2C3A2043835DD2DFDB2A7D3D2DD2677D1DECDF21C343BD32121B92787C646C06FE45C0468002C00688C9DE1678CBDAF9FFF0478FCB0BAB36486B7BB7B4B4764B734B172F0D0D546E548E7EFFFC7AB9FDAEC7E5DDCD1DDE';
wwv_flow_imp.g_varchar2_table(58) := 'DEF85CECFDF0608FF4F5344B6FD7FBD2DBDD24037D1DC91D7E74B84FA2D68E7F70A0335910F4746D97DEAE265105417C34E6620F4C5E947F63A700F06F6E8D8F2C161B95FB1F5E2B5DDD03C65B780DA0BDA3577EFDC85A19198D7BADEBAEF6373ADC2F3D';
wwv_flow_imp.g_varchar2_table(59) := 'D64EBDBFAFCD3AF21F14350A60B782D1D1A8A882A0BB735BB21070328FDD3299EE4F010A007FE695A82C81FE819875C4CF51A445E1C9BF4D2D1D3260E5D0939DCFB2D371EBE85D1DF1AB617E35AC3F95C5A91DBF2A04D472A6BA8CA9ACD76FF3F8391E0A';
wwv_flow_imp.g_varchar2_table(60) := '003F6797D8440201E10F025E1250E7F9BBADA37E75F4AF76E2D9F63D161D4C8E220C0FF564BB28E6F799000580CF124A381F09949546A46146CD476FF09DA7046636D44AA995434F753ACBCEAA9D75AF759E3F111FCD724913671FE8DF619D46E074D844';
wwv_flow_imp.g_varchar2_table(61) := '9974EFF87B1A0580BFF36B74749148482E3C6F9E5457951AEDE0C5E0EB6A2BE48273E7493864CEAFA8586C3079A19F1B47FD93E55C1515EAE24091C4649379CF400173FEEF3230B9842C32FBE006B9E1BAB364E9A2C3A5BEAE4A1AEAABA4B1A19A978606';
wwv_flow_imp.g_varchar2_table(62) := '2A372A47279F7894DC78FD5972C0BEB5C66CC2C99D7F77B3A38BFCB24151A71706FA3BB3598451F3FA3D580A00BF6798F89245C0F5579D2CB77EFB52B9E5EB17CB37BF7A112F0D0D546E548E3EF3E913E5C0FDEA8CD97233DAF90702B2F75E33E5F4534E';
wwv_flow_imp.g_varchar2_table(63) := '90CB2E5E265FB8EE6FE59A2B4E93F3CE5E2AC71F3B5B42E1B0ADDBD040A7A8EB0B6C1BD2C0F7021400BE4F31018E0B44C24129298E487969112F0D0D546E548EC4A03F6AE7AFEEEB7732EC1F0C85AC91ACB9F28973E6CB6187EE21F5332AA5A8282C5595';
wwv_flow_imp.g_varchar2_table(64) := '25B2BF355AB274D1A1D629AFA5525E51692B3834D89DF3D106DB4E68DFC0FF1DA400F07F8E891001043414884507A4CF1AF6B7F6C4B6BD0B8723D68EDF3ACA3F665F09A4F9AD3D6B66955CF6C9A5525959957699A31F3C51306D2326FA5E20CDA6E4FBD8';
wwv_flow_imp.g_varchar2_table(65) := '09100104102888C0486C48FA7A5AAC7DBFFD838E2245D3E4E3E72E96BDF6AC76D4D7D292889CBA6CAE04D2540A6AC4616424EA6879A63632216E0A0013B24C8C0820A08D80DAF9F7763739DEF97FE29C45B2E72C673BFFF120F7DEAB468E3CF280F11F27';
wwv_flow_imp.g_varchar2_table(66) := 'FDAA1E3634E904DE34468002C0985413280208145A20161D14A73BFFA2A222F98475E4AF86F5A7D2EFC30F999576360A80743C664CA3003023CF4489000205168865709F7F9135EC7FE1F94B6556A3FD057DA9C2AAAC281509A47E12663CA11E36C43301';
wwv_flow_imp.g_varchar2_table(67) := 'C4E03F140006279FD01140203F02C99D7FB7B3FBFCD5CEFF82F39748437D45569D0B874312B0FE4BB59044829D7F2A1B53DEA7003025D3C4890002051150C3FE7D0E77FED38AA7C9851F5F2A8D59EEFC55A03BBA062461FDA7BE9FEC150C86ADB703D68B';
wwv_flow_imp.g_varchar2_table(68) := 'BFA60A5000989A79E24600819C0BA823FFDE1E6717FC4D2B2E968BAC61FF8619E5AEF4ABADAD5B24CD517E28A40A005756E5B38598130E058039B926520410C8A380DAF9AB23FF743BE1F1EE141797C845D691FF8C3A7776FEF178425E5DBF717CF1937E';
wwv_flow_imp.g_varchar2_table(69) := '0D878B277D9F37CD11A0003027D7448A000279121851F7F93B1CF62F8A84E5C2F316C88CDA32D77AF7D2CB9BA4A323F533FF03C19084C245AEADCF4F0B322996A049C1122B020820E0AEC0C473E86AE7DFEBF03EFFF1BEC4D30CD58FB771FAB5A5AD4756';
wwv_flow_imp.g_varchar2_table(70) := 'AFDD90B67928189670785ADA364CF4BF000580FF734C8408209023814070D75FA1B1E880E3FBFCC7BB148D8DC8AF1F5A252DADD639FBF137A7F8B5ADBD4F1EB096158FAB5BFC522F2452542A816028750363A79815F8AE5BAF59B1132D02082090954060';
wwv_flow_imp.g_varchar2_table(71) := 'A7DBEC62C9FBFC9D3DDE77F7950E47A3F2EB8757496B6BCFEE931CFFDCDADE2BF75BCB181A1E4A3B4F285424D34AA6FE7C81B40B67A2A70428003C952E3A8B00023A098CDF66A73E5EB7CFE139FF54FD1F1E1E96FB1E7A41D48E3C559B54EFAB23FFFB1F';
wwv_flow_imp.g_varchar2_table(72) := '5A29438303A99A7CF87E69459D0483DC01F021C84EDF98F62D05806919275E0410702C10080452B7B5A6A9217FB5F3EFEF6D9544C2FE837D522F6C6C4A341A93FB1F5C21CD2DCE4F07345BA306F75985C3F050FA237FB58669C595128994A86F79212014';
wwv_flow_imp.g_varchar2_table(73) := '006C04082080404A81344FCB4B246468A04BFA7A9C3DE12F14B27EDD5A4543CA557D30418D04FCFAE195A276EC1FBC95F24B4B6BAF3CF8F06A191E1A4ED9667C4238522C2565D3C77FE4EB0401F3DEB0B648F3822662041040C08980B58F77D2CCB64D28';
wwv_flow_imp.g_varchar2_table(74) := '1492F9271C264B171D2381409A51850F96148D46E5FE079E4F5B04B4B4F5C9FD0FAD90A1E1C10FE64AFD2510084A6959AD0419FA4F8D64E0140A0003934EC80820903F01B5F35FB270AE34D6CF9019B555B268FE911254A301365D888D8CC803D6D1FD64';
wwv_flow_imp.g_varchar2_table(75) := '2301DB9BBAE4FE075F9068D4FEC85FEDF4CB2B1B448D00D8ACD2E8C926064F016062D689190104F222A076FE8B17CC91DA9A2A6B7D6347FE0DF575B278FE1C0906C77EB626A4FC3B6C1DDDABDBFADE6FFEE8EE00B5F37FE8B1358E76FE8160484ACB6B45';
wwv_flow_imp.g_varchar2_table(76) := 'DDF69772254C30568002C0D8D413380208E45220140AC99285474B5D6DF584D5CCA89B9E9CE6A808880EC9038FAC946DDB3BAC57973CF8C82A895A85C18485EEF6861AF65747FE45D3CA779BC28F1305CC7C8702C0CCBC13350208E450607CE75F5B93FA';
wwv_flow_imp.g_varchar2_table(77) := '7E7B55182C5E7094049D9C0EB086FA1F7A74B53CF8D82A89C5A2B63D0F06C3525651CF15FFB6526637A000303BFF448F00022E0BA89DFFE2E4B07FEA9DFFF82A67D4D5CA9205474B286CFF543E754DC088839DBF3AF22F2DAF93A269EE7DB6C0787FFDFA';
wwv_flow_imp.g_varchar2_table(78) := 'D5D4B828004CCD3C712380405A81B1E1F934B7014E327728947AD87F92E6C9B7EA6AABAC2260AE842391E4CFD9FC130886A4BCAA919D7F368806CD4B016050B2091501049C0B442241198D8F389E21140ECB9245C74ABA61FF540BABADA992C5F38F94B0';
wwv_flow_imp.g_varchar2_table(79) := 'B58C546DECDE0F06AD617FEBC89F07FDD849ED3EDDDC9F2900CCCD3D912380401A8137FFDC2CCD2D3BD2B4F86852481DF95B43F9B5D3A77EC15D6D4DB5A853072107D7047CB4E6B1EFD4B07F59C50CEBC87FEAEB1F5B12FF9A2440016052B6891501041C';
wwv_flow_imp.g_varchar2_table(80) := '096C6FEA96DFFC6EAD8883270185AC9DFFD2E4917F85A365A76B545B53290B4E982DE10C8A0075E45F5ED9C8AD7EE960D34C3379120580C9D9277604109820D0D4D223B7DCF6B06C7EAF6DC2B4DDDF503BFFC50BE64A4D1647FE1396690DE5EFFE5EAA9F';
wwv_flow_imp.g_varchar2_table(81) := 'D5CE7FEC3E7F9EEF9FCA88F7530B5000A4B6610A02081826B0F1BD76F9C15D4F484747AF6DE46AE73F769F7F956D5BA70D3ABBFB64F5DA376464D4FE8385C686FDEB19F6778A3B693BB3DFA400303BFF448F00021F086CDDDE2977FFEC19D9B2B5FD8377';
wwv_flow_imp.g_varchar2_table(82) := '527F19DFF9AB21FBD4AD329BD2D9D52B2B56BD26EA763FBB39D591BF7AC84FA488237F3B2BA6A716A000486DC3149F09C446E232381493BE8128AF1C180C0CC664349ED96D73BA6C62EA79FBDFBDFDD10C86FDD5E37D2B5DEB7E6777AFAC5CBD4E62B198';
wwv_flow_imp.g_varchar2_table(83) := 'ED3203411EEF6B8BE4B081E9CD28004CDF020C88FFCD775AE4AE9F3E27377DE51772F3377E255FFBD67DBC72607A73AF82000010004944415470F33FFF52FEE96BBF947B7EFE82BCBBD9FE285A974D4F0DFB7FFFCE4C87FD273EDE77AAF1A89DFF8A95AF';
wwv_flow_imp.g_varchar2_table(84) := '4AD4E1437ED4913F8FF79DAA36F3ED2C4001B0B306DFFB4EE02D6BE7FFC31F3D2E2FACDA20ADEDDDD2D2DA2DCD2D5DBC7260D0DADE23EF37EF9067FFB04E7EF01F8FCBEB6F3569BF3D6DDDDE951CF6DFBACDBE6051F7E8AB73FE6E0FFBAF5CB5CEF1B0BF';
wwv_flow_imp.g_varchar2_table(85) := 'BAD58FFBFCDDDAAC580E0500DB806F0562B151B9FFE1B5D2D53DE0DB18750DACBDA3571E7864ADAEDD4BF6ABB5BD57BE7787B3617FB5F357F7E8BBB9F3EFEAEE9315AB5F737CE43FF6785FEEF34F268F7F5C11A00070859185E828D03F10B38EF83B74EC';
wwv_flow_imp.g_varchar2_table(86) := '9A117D6AEBE892B8A6D704A861FF7FBDE337D26E8D5AD82543EDFC972C9C2BB535EE5DEDBFA3B3475E58F98AE373FE3CDED72E4B994F670E110A00B6027F0B0402FE8E8FE83216D8B2AD53EEB9F759D9B6BDC376DEF19D7FCD74F72EF8533BFF956BD63B';
wwv_flow_imp.g_varchar2_table(87) := '1FF6E7F1BEB679A2C1D4042800A6E6C65C1E10282B8D48C38C1A0FF4D49F5D9C515B2D631FA8A34F7C6AD8FFD61F3E269B36B7DA762A273BFFAEB161FF58D4FE237DB9CFDF364559346056254001A01478F952201209C985E7CD93EAAA525FC6A7735075';
wwv_flow_imp.g_varchar2_table(88) := 'B515F28973E769D5C54D5B3AE47BB73F266D190CFBBB7DE4BF62D52B323262FF0143C16058C61EEFCB7DFE5A6D443EEB4CD067F1100E02BB08CC3EB8416EB8EE2C59BAE870A9AFAB9286FA2A696CA8E6950383FABA4A99D55823CB4E9A237FFFB9B3E4C8';
wwv_flow_imp.g_varchar2_table(89) := 'D93377C945217FD8BC7547F26AFFEDEFDB7FB88F3AF25FBCE028717BE7AF86FD9DECFC031FDEE7CFCE3F57DB0CCB1D13A0001873E05F1F0BA822E0FAAB4E965BBF7DA9DCF2F58BE59B5FBD88570E0C6EF9E74BE47BDFBC44AEB96CA91CB06F9D365B941A';
wwv_flow_imp.g_varchar2_table(90) := 'F6BFEDCEC7331AF6579FCCE756003B3A7B9357FB3B1DF6E73E7FB7E4598E9D0005809D10D37D23100907A5A43822E5A545BC7260505A12915050AF8B2ED5B0FF777FF0A8B4B6758BDD1F75E4AFAEF677FDC8FFC5758E87FDCB2AEA85FBFCED3295ED74E6';
wwv_flow_imp.g_varchar2_table(91) := '1F17A0001897E02B0208F84A400DFBDF73EF33F27E53A76D5C6AE7EFFEB07FAFAC7C71BDC41C3EE14F7DAA5FD1B432DBBED20001B7042800DC9264390820A08D405B479FDC7ED713B27193F3ABFDDD1DF6EFB186FD5F75B6F3B7CEF98FDDE7CF437EF2B1';
wwv_flow_imp.g_varchar2_table(92) := '01B18E8F0428003EB2E03B0410F081801AF6FFCEF71F4E3EEED92E1C75E49F9361FF35EB9D0FFB739FBF5D9A989E23010A801CC1B2580410C8BF80DAF9DFFDB367A4B9B9CB76E56AE7BF78C11C77AFF6CFF83EFF19C207FBD8A6CAC5062C6A67010A809D';
wwv_flow_imp.g_varchar2_table(93) := '35F81E01043C2BA086FDEFF8CFDF6678B5BFBB8FF7757A9FBFBAD56FEC3E7F9E51E1D90DCE071DA700F04112090101D305D4057FDFF9376BD8BF5047FE9D3D92D17DFE65B51229E23EFF7C6FB7AC6F57010A805D3DF80901043C26B0E9BD0EB9FB674F4B';
wwv_flow_imp.g_varchar2_table(94) := '738BB3617F75CEDFD50FF6C960D85F020129AFA89769C5151E53A6BB7E14A000F063568909014304D4437EFEFDEE2733BADADFF5FBFC57BFE6E882BFE4B07F458375E4CFB07F61364FD6BABB0005C0EE22FC8C00029E1050C3FEDFBEF5E1C2DEE7BFC6F9';
wwv_flow_imp.g_varchar2_table(95) := '7DFE65E575C27DFE9ED8B48CE924058031A9265004FC23A086FD7FFCDF4F67F4843F77EFF3578FF77D559C3FDEB7D1DAF9739F7F21B740D63D51800260A209EF208080C602ADED7D72E73DBFCBE86A7FD787FDD7AC733CEC5F5631C31AF6E7823F8D3729';
wwv_flow_imp.g_varchar2_table(96) := '63BB4601606CEA091C01EF096CD9D629DFFAD707A5609FEAD7D537F678DF68D4162F1008CAD8B03F47FEB658396FC00A2613A000984C85F71040403B818DEFB5CB8FFEEB29696BEFB1ED9B7AC8CFD8D5FED5B66D9D36D8D1D923EA3E7FA7CFF657F7F9F3';
wwv_flow_imp.g_varchar2_table(97) := '901FA7BAB42B8400054021D4592702086424D0D2D62B77FDE4A9020FFBBFEE78D8BFB4BC8E61FF8C329CDBC62C7D72010A80C95D781701043411D8BABD53BE75EB43B26D7B876D8FC68FFC5D3DE76F0DFBAF78719DC4A2C3B6EB17EEF3B737A285360214';
wwv_flow_imp.g_varchar2_table(98) := '00DAA4828E2080C0EE021BDFEB90FFF8C9FF48BB8361FF48382C6AD8DFCD9D7FC70E6BD87FF5AB32128BEDDEB5093FABFBFC2B2A1BAD237FEEF39F8053D03758792A010A805432BC8F00020515686EED911FFDF429D9FC5E9B6D3FD4CE7FF142773FD847';
wwv_flow_imp.g_varchar2_table(99) := 'EDFC938FF775B2F30F04A534F9785F76FEB6C9A28136021400DAA4828E2080C0B8C0F8B0FFD66DEDE36FA5FCAA76FE4B161D2D35D3DDFB609F8ECE3E59913CF2B7BFDA3F39EC6F1DF9F378DF94292AE804569E5A800220B50D531040A00002EF6E1E1BF6';
wwv_flow_imp.g_varchar2_table(100) := 'EFE8E8B55D7B241291A58B8F91E9D5EE3D5B3F79E46FEDFC4747476DD7AF86FDD5B3FDF9601F5B2A1A68284001A06152E81202A60A34B5F4C88FFFDBF9B0FF126BD8BFBACABDFBEC3B76F4CACAE4437EECCFF9AB1C151757F2843F05A1ED8B8EA513A000';
wwv_flow_imp.g_varchar2_table(101) := '48A7C3340410C89BC0F6A62EF9CEBF3D2C5BB63A1FF69F5E5DE95AFFD4CE7FC5EA571C5DF037BED250B868FC5BBE22E039010A00CFA58C0E23E03F0175B5FFBFDFFD3B69EFB07FC8CFD839FFB9EE0FFBAF794D9C0CFBEFAC1F08F02B74670FDDBEA73FE9';
wwv_flow_imp.g_varchar2_table(102) := '05D87AD3FB30150104722CF07E73B735ECFF740657FBAB9DBF8B47FE9DEAF1BEEB323AF21F274924E2E3DFF21501CF095000782E65741801FF08A89DBF1AF67F6F8BB35BFDC6AEF67771E7AFEEF35FF5B28C8C383BE7EF1F79132221463B010A003B21A6';
wwv_flow_imp.g_varchar2_table(103) := '2380404E04D4B0FF1DFFF9A4A873EF762B50C3FE8B17AA23FF0ABBA68EA777583B7F759F7FA6C3FE8E574043043417A000D03C41740F013F0AA80BFEEEFED9D3E2FCC87FAED44C77F1C8DF1AF65FB15A3DE1CFC17DFE7E4C80013111A2BD000580BD112D';
wwv_flow_imp.g_varchar2_table(104) := '1040C0450175ABDF2DB73DE2F89CFFD2C5C78ABB57FBABC7FBBE92F1057F2E12B02804B410A000D0220D7402013304D4437E7E70D713E2E8213FE1B0A861FFEAAA32D7703E1CF61F19716999019796C362DC1560694E0428009C28D1060104B216508FF7';
wwv_flow_imp.g_varchar2_table(105) := 'BDE7DEA733BACFDFD561FF1DBD8E1FEFAB6EEFABAF6F907024FD7DFE81000540D61B060B2898000540C1E85971BE05622371191C8A49DF40D4C8978A5D19E4DB5DAD4F7DB0CF776F7FD4F1B0BFBADADFF5C7FB3ABCCF3F1C89C8CD5F3C4F2EB960BECCA8';
wwv_flow_imp.g_varchar2_table(106) := 'AD56DD4FF94A241229A731A17002ACD99900058033275A7958E0CD775AE4AE9F3E27377DE51772F3377E255FFBD67D46BE54ECCAE0EE7B9F97BF6EB27FDA9E5B295757FB7FFFCE4C86FDE758E7FCDDBCDAFF83C7FB3AF854BF8875C47FD5A5CBE5C8C366';
wwv_flow_imp.g_varchar2_table(107) := 'C9DE7B4C97502864C340016003C4648D052800344E0E5DCB5EE02D6BE7FFC31F3D2E2FACDA20ADEDDDD2D2DA2DCD2D5D46BE54ECCAE0F7CFAF97DBEF7A5CD4F9F8EC85D32F410DFBABABFD9D7CAA5F381C92258BE64A8D9B9FEAB763EC82BF11073BFF60';
wwv_flow_imp.g_varchar2_table(108) := '302CE79FB3584E5A7C6032A8929248F22BFF784D80FE3A15A000702A453BCF09C462A372FFC36BA5AB7BC0737DCF7587DB3B7AE5D78FAC9591D1DC3DC9AEA5AD57BE77C763CE87FD93F7F9BB78AB9FB5F3777A9F7F281C91CF5F7B869C7BFAE1327E563F';
wwv_flow_imp.g_varchar2_table(109) := '1EE7E83ED7DB21CB2FAC00054061FD597B0E05FA0762D6117F470ED7E0ED4537B574C88065948B2836BED72EB7FEF037D2DE6EFF6C7F75E4BF78E11C778FFCD57DFE2FBE262331FBFBFCCB4A8BE573D79C2E0B8EDB67178A5C1647BBAC881F5C156061CE';
wwv_flow_imp.g_varchar2_table(110) := '0528009C5BD1D28B025CA59DF7AC6DD9D629F7DCFBAC6CDB6E5F7CA927FC2D5978B4BB3B7FEBC87FC5EA5764D4C1AD7EC5C5C572F9A73E260B8FDF75E7AFD0128C0028065E3E16A000F071724D0FADAC34220D336A4C674819FFCC865A29B58C523698C2';
wwv_flow_imp.g_varchar2_table(111) := '84D6F63EEBC8FF31D9B4B9D5766EB5F35FBCF0286BE75F69DBD669834CEEF30F4722F2856B4F9725F3F775BA78DA692F40073311A000C8448BB69E1288444272E179F3A4BAAAD453FDCE4767EB6A2BE48273E74938E4DEAF804DEF75C8F76E7F54DA321A';
wwv_flow_imp.g_varchar2_table(112) := 'F6AF762DDCF60CEEF32F2B2B91CF7FF64C39E6A83D5D5B3F0B42C06B02EEFDDFEFB5C8E9AF1102B30F6E901BAE3B4B962E3A5CEAEBAAA4A1BE4A1A1BAA8D7CA9D895C1C9271E25375E7F961CB06FAD6BDBC0E6AD3BE4EE7B9F91EDEFEFB05DA63AF2777B';
wwv_flow_imp.g_varchar2_table(113) := 'D8BFADA35B56AE7E4D4647476DD75F5C52620DFB2F9379C7EC65DB9606DE12A0B79909500064E6456B0F0AA822E0FAAB4E965BBF7DA9DCF2F58BE59B5FBDC8C8978A5D197CE6D327CA81FBD5B996C9D6F65EB9EDCEC73318F63FD2D561FFF68E1E59B566';
wwv_flow_imp.g_varchar2_table(114) := 'BDB5F38FD9C6140A85E5EFAE395596CCDBCFB62D0D10F0BB000580DF334C7C1F0A44C24129298E48796991912F15BB321017FFA861FFEFFEE051696DEBB65DEAD8D5FEEA3EFFE9B66D9D36503BFF15AB5F95D111FB9D7F59A935EC7FED9972DC5C8EFC9D';
wwv_flow_imp.g_varchar2_table(115) := 'FA7AAB1DBDCD548002205331DA23804052400DFBDFF3F367E4FDA6CEE4CFE9FE191BF6573B7FF72EF84B0EFBAF5927F1B8FDB07F6969A97CFA929365FEB17BA7EB26D310304A8002C0A874132C02EE08B475F4C9ED773D211B3739BBDA7FC9A239D6B07F';
wwv_flow_imp.g_varchar2_table(116) := '953B2BB796A22EF85BF5A235ECEFE0C85F5DEDFF396BD87FE982FDAD39F9EB5701E2CA5C8002207333E640C068814D5B76C82DDF7F24F938653B0835ECBF74D15C995EEDDECE5F1DF9AF58F58A8C8EDA0FFB575595CB3F7EE16C3976CE9E765D653A02C6';
wwv_flow_imp.g_varchar2_table(117) := '095000189772024660EA02DB9ABAE527F73E2B4DCDCE86FD4F5C74B45457BB3BECBF6ACDEB8E86FD2B2ACAE4726BD87FEEE1B3A61E30737A44806E4E458002602A6ACC83808102C3D111F9D14F9E92773735DB463F7EE4EFE6CE5F0DFBAF7C719D8C8ED8';
wwv_flow_imp.g_varchar2_table(118) := '3FDE371C0ECB67AF3C65C2E37D6D3B4E03040C12A0003028D9848AC054054646E3F29FFFF5ACA39DBFBAE02F1747FEEA6AFFF8E8886D089595E572D30DE7C8710CFBDB5AF9A501714C4D8002606A6ECC85805102BF7B6683BCF8C7776C63563B7F75C19F';
wwv_flow_imp.g_varchar2_table(119) := '9B47FEEA9C7F72D8DFC1CE5F9DF3BFEAB2653287617FDB5CD100010A00B6010410482BB0E64F9BE497BF7E216D1B35717CD8DFCD0BFED47DFEC927FC3919F68F44E4BAAB4F9579C770AB9FCA87392F229DAA0005C054E5980F010304D479FFFFFABFCF49';
wwv_flow_imp.g_varchar2_table(120) := '2291481B6DC4DAF99EB4E438D72FF85BE9F03EFF0A6BD8FF9F6E3C47B8E02F6D9A9888C02E021400BB70F0030208EC2CF0FB17DE949E9EFE9DDF9AF07D201094C50BE6485565D98469537DA3B5BD5BC62EF87376ABDFD5D6B0FF91B3674E7575CCE76101';
wwv_flow_imp.g_varchar2_table(121) := 'BA3E75010A80A9DB312702BE16E8EB8FCA63BF7DC936C679C71F2E35D35DBED5EFC5D7C4C9057FC5D38AE5FAAB4F63D8DF364B344060A20005C04413DE4100014BE0F9D56F4B57F780F55DEABF071FB4AFEC31D3BD0F166A6BEF1475CEDFC9E37DA75B45';
wwv_flow_imp.g_varchar2_table(122) := 'C7976F3A57E61CCE917FEA0CF97D0AF165234001908D1EF322E053811D5D83B2F2C5B7D246A79EAF7FC46CF5A97A81B4ED9C4E54F7F9AF586D1DF93B78B6FFF4E91572F5A797C941FBCF70BA78DA2180C06E021400BB81F023020888ACDBB05536BFD792';
wwv_flow_imp.g_varchar2_table(123) := '9662F621FB4920E0CECE5FDDEAA71EEF6B77B1A1EA507171B15C7BE5A972EC517BAA1F79192C40E8D909500064E7C7DC08F852E04FAF6E4C1B57794585ECBD973B47DFC961FF179D7DAA5F5575B97CE5A6F318F64F9B1D2622E04C20E8AC19AD1040C014';
wwv_flow_imp.g_varchar2_table(124) := '81FE81A8BCBBF1FDB4E11E7CE05E120C64FFEBA3B5AD5B5E58F5AAA30BFEEA6A2AE5BAAB4E9503F773EF9A83B44132517301BA97AD92D4A9A7000010004944415440F6FF0767DB03E6470001AD0436BCF5BEF4F4A6BEF52F100CC85EB3B2DF09AB61FF55';
wwv_flow_imp.g_varchar2_table(125) := '6BD7398ABDB8A444AEBDFA54E13E7F475C3442C09100058023261A216086403C9E90956BDE9674CFFD99D9D820EAC376B21151F7F9AF5AB3DED191BFBAC5F0ABD6B0FF11873666B34AE6F59900E1642F400190BD214B40C037025D3D83B27E439AF3FF81';
wwv_flow_imp.g_varchar2_table(126) := '80EC39AB3EAB78933BFF175F93D111FB87FC3436D4C8F5D79C2A07EC5B9BD53A99190104260A50004C34E11D048C15787753BB44A3A93F712F18084963C3F429FB34B776CAAA0C1EEF7BCDE5CB8523FF2973FB78464273438002C00D459681800F04E2D6';
wwv_flow_imp.g_varchar2_table(127) := 'B8FFABEB37A58DA47E46B544C2A1B46D524D7C7753B3BC689DF377F284BFEAEA72F9DF7F7FB61C7E4843AAC5F13E020864294001902520B323E01781A6E61EF9F3DBDBD286B3D79E999F871F8DC7E58FAFFC455E5BFFA6C4ADEFD3AEC09AD8D858237FF7';
wwv_flow_imp.g_varchar2_table(128) := '993364FF7D18F6B738F83B89006FB9234001E08E234B41C0F3026FBDD3244D2D3B52C6110E17C9AC46E7C3FFEAA13EDBDEEF96DF3FBF4EB66EDD9A72B93B4FA8AAAA906B2E5B660DFB73E4BFB30BDF23900B010A805CA8B24C043C28F0EAFACD697BDDD8';
wwv_flow_imp.g_varchar2_table(129) := '50E7E8EA7F75C4BF655B9B3CFDDCCBB2F6A597A5A7A733ED72C727AA4F13FC921AF6E76AFF7112BE4E2AC09B6E095000B825C97210F0B0807AF8CFC64DE91FFED3D8586D4538F9A37F87A251D9B2AD55D6BCF486FCE6C995F2D2CBAF4B6F6F8FD5DED9DF';
wwv_flow_imp.g_varchar2_table(130) := '998DB5F2F96BCF94FDF6AE713603AD1040206B010A80AC09590002DE1758FFE676E9EE49FDF01F15E1E0C080C413A3EA5BEB9590A1E1A86C7AAF5956FDF14D79F2A9B5F2D22B6FC8F6F75B647424F55D04D68C13FED6D7D7C9679257FB33EC3F01873726';
wwv_flow_imp.g_varchar2_table(131) := '08F0867B021400EE59B224043C29A0AEFE5F65F3F01F15D81B6F6D96F5EBFF2C6FFF65B33CB7E26579E2772BE595D7DE94E6A666898FC624EDD383D40226791D33F760F9E697CF97D907D74F3295B710402097021400B9D465D9087840A0A777485E7F23';
wwv_flow_imp.g_varchar2_table(132) := 'FDF9FFF130DEDDDC221BDEDC283B76381FDE1F9F7797AF81807CFC9CC572C3B5CBA5B262DA2E93F80181D4024C71538002C04D4D9685800705366FE99068D43A82CF53DF4B4B8BE533579C221FFFDBB932AD686ACF14C85357590D02BE16A000F0757A09';
wwv_flow_imp.g_varchar2_table(133) := '0E81F40289E4C37F9C1DFDA75F92FDD4D2921239FFEC4572FBBF7C5A4E5E7CB00402935F5068BF245A982A40DCEE0A5000B8EBC9D210F09440736BAF35FCBF25A77D6E68A891F3CE5E28DFFFCEA572C139C748791943FE390567E1083814A00070084533';
wwv_flow_imp.g_varchar2_table(134) := '04FC28F0CE5F5BA4A9B9C3F5D0C261F599017572D1F94BE54B379E2D179E73AC545516BBBE1E16689200B1BA2D4001E0B628CB43C043026FBDB3DDB5DE06024139E4E07DE48A4F2DB78EF62F97DBBE73B19C7BE61C99D950E1DA3A58100208B8274001E0';
wwv_flow_imp.g_varchar2_table(135) := '9E254B42C073021D1DDD59F5B9AEA65216CE9B2DD75C7E8AFCEB372F95AFDE74969C7AF26C99515B96D572991981DD05F8D97D010A00F74D592202DE11C8F03A3C75DD9E7A64EF51471C20575CFA31B9E9C673E4FAAB4F96654B0F913D66564938C4AF14';
wwv_flow_imp.g_varchar2_table(136) := 'EF249F9E9A2EC0FFADA66F01C46FB4407DBD8347EF5A7BFD92925239EE9843E586EBFE56FEEDDB97CACDFF70869CFA3787CA3E7B56B3D3377A0BCA57F0AC2717021400B9506599087844E0A2F34E9045F3674FDADBBDF6A89353971F23FFE7CB17C9BFDF';
wwv_flow_imp.g_varchar2_table(137) := 'FA69F9E2E796CBFCE3F695B2D2A249DBF3260208784B8002C05BF9A2B708B82A50593E4DAEBEEC44B9EAB26532F7A8FDE5D083F79153961F27377EEE6CB9E986B3E5F24F2E9483F69F21A5C5110904323C5FE06A4F5998C902C49E1B010A80DCB8B25404';
wwv_flow_imp.g_varchar2_table(138) := '3C235062EDDC3F76D261F2A51BCF90AF7FE96CB9F2E20532FFD87DA4BEAE8C9DBE67B2484711C85C8002207333E640C0A7021CE1FB34B11E0F8BEEE74A80022057B22C170104104000018D052800344E0E5D430001044C1720FEDC095000E4CE96252380';
wwv_flow_imp.g_varchar2_table(139) := '00020820A0AD000580B6A9A163082050788144E1BB60740F083E97021400B9D465D90820E0698104FB7F4FE78FCEA717A00048EFC35404104000810209B0DADC0A5000E4D697A5238000020820A0A50005809669A15308208080E902C49F6B010A805C0B';
wwv_flow_imp.g_varchar2_table(140) := 'B37C0410400001043414A000D030297409010410305D80F8732F4001907B63D68000020820808076021400DAA5840E21800002A60B107F3E042800F2A1CC3A104000010410D04C800240B384D01D041040C07401E2CF8F0005407E9C590B020820800002';
wwv_flow_imp.g_varchar2_table(141) := '5A09500068950E3A83000208982E40FCF912A000C89734EB4100010410404023010A008D92415710400001D305883F7F021400F9B3664D08208000020868234001A04D2AE80802082060BA00F1E7538002209FDAAC0B0104104000014D0428003449845F';
wwv_flow_imp.g_varchar2_table(142) := 'BB110804FC1A1A71F95C20911019198DDB44C9F66D0394D1641AE757800220BFDEBE5A5B2010904020F52694B07E838EC6ADDFA2BE8A9A604C1118B576FEC3C3D194E1AA6D3F104CBDFDA79C9109086822C0D6AB4922BCD88D402020A1505852FEB10A80';
wwv_flow_imp.g_varchar2_table(143) := 'DEDEC19493998080CE02834351E9EF4FBDFD0643110906C33A87E0B1BED1DD7C0B5000E45BDC57EB0B48283C4D52FD4924E2D2DCD2956A32EF23A0B5406FDF908C8CC452F631A40A8000BF42530231417B01B65EED53A47707C35601A0864253F5F29DBF';
wwv_flow_imp.g_varchar2_table(144) := '6E4F3589F711D05AE02FEF368B2A62537532142E924030946A32EF672840F3FC0B5000E4DFDC576B0C59058004022963FAF33B5B64DD1B4D29A73301011D057AFB86E5B91736A4ED5A285494763A1311D05D800240F70C69DEBF50286CEDFF531700EA42';
wwv_flow_imp.g_varchar2_table(145) := 'AADBEE7C42B66CE35480E6A9A47B1F08F40F44E58E1F3F235DDDBD1FBC33F997B0350230F914DECD5C80390A2140015008755FAD332045456569231A1E1E94DBEEFAADBCFD6E5BDA764C44A0D0024DADBDF21F3F794E36BCB1316D57D4D17F301449DB86';
wwv_flow_imp.g_varchar2_table(146) := '8908E82E10D4BD83F44F7F8169255512B4B91ABAB9B943BEF12FF7C92F1F582BDD3D43FA07450F8D1288C64665D51F37CACD5FFFA5BCF2DA3B69630F04825252363D6D1B26662640EBC208500014C6DD576B0D594742256535B63125E209F9CD937F947F';
wwv_flow_imp.g_varchar2_table(147) := 'F8F2CFAC62E021F9F97DABE589A75E97279FD920BF7DFA755E18E46D1B78F299B1EDED81C75E96EFFEE009F9C23FFDB7DCF9E32764381AB5DD8EA795544AD1B472DB7634404077010A00DD33E491FE4D2B2E9788CDA980F1500607A3F2E7BF6C97DF3EF5';
wwv_flow_imp.g_varchar2_table(148) := 'B2FCE2BE3FC8BDBF7A4E7EFEFFFEC00B83BC6D03F7FE6A6C7B7BF0D1D5F2DAEB1BA5A767401289F12D34F5D770789A145B235EA95B30257301E62894000540A1E47DB7DE809495D78ADDA900DF854D4046099456CC601B372AE3FE0E9602C0DFF9CD6B74';
wwv_flow_imp.g_varchar2_table(149) := 'EAA2A8F2AA4609706F745EDD5959EE05D479FFD2F23A512300B95F9B596B20DAC209500014CEDE976B56BF202B2A1B25180AFB323E82324F4015B46AE7CFD0BF79B9F77BC414007ECF7001E20B478AA5BA666F292DAB1509A47E4680F00701CD05A61557';
wwv_flow_imp.g_varchar2_table(150) := '48F5F4BD447DD5BCAB1EED1EDD2EA400054021F57DBDEE801497564B55F59ED6D7E9A28A8260D01A15A020F075D6BD1E5CC03A7DA546B1D40EBF72FA9E5256512FEA3DAFC745FF11984C8002603215DE734D20142EB246026AA4B27A0F51D7079496D648';
wwv_flow_imp.g_varchar2_table(151) := 'A4A874EC976A20F0D17AD4F7BC4430C88F817CF42710084A3852922C54CB2B1AA4C2DA56D58E5F1502C29F9C0AB0F0C20A500014D6DFA8B5AB5FA86A54A0A26AA6758A601FA9B28656CB2B1B45FDACAE1BE06559280F5E92F36DC1DA062BAA6659DBE1DE';
wwv_flow_imp.g_varchar2_table(152) := '32BD6E3FAB409D952C542345251208EC54981AF57F28C19A264001605AC6358937100848281491A26965A246047895E2608D0CE5773B2891602822FC299400EB2DB4000540A133C0FA114000010410288000054001D0592502082060BA00F1175E8002A0';
wwv_flow_imp.g_varchar2_table(153) := 'F039A007082080000208E45D800220EFE4AC10010410305D80F87510A000D0210BF4010104104000813C0B5000E4199CD521800002A60B10BF1E0214007AE4815E2080000208209057010A80BC72B332041040C07401E2D745800240974CD00F04104000';
wwv_flow_imp.g_varchar2_table(154) := '0104F228400190476C5685000208982E40FCFA085000E8930B7A82000208208040DE042800F246CD8A10400001D305885F27010A009DB2415F104000010410C8930005409EA0590D02082060BA00F1EB254001A0573EE80D0208208000027911A000C80B';
wwv_flow_imp.g_varchar2_table(155) := '332B410001044C17207EDD04280074CB08FD410001041040200F0214007940661508208080E902C4AF9F0005807E39A147082080000208E45C800220E7C4AC00010410305D80F87514A000D0312BF4090104104000811C0B5000E41898C523800002A60B';
wwv_flow_imp.g_varchar2_table(156) := '10BF9E0214007AE6855E2180000208209053010A809CF2B270041040C07401E2D755800240D7CCD02F0410400001047228400190435C168D000208982E40FCFA0A5000E89B1B7A86000208208040CE0428007246CB8211400001D305885F67010A009DB3';
wwv_flow_imp.g_varchar2_table(157) := '43DF104000010410C8910005408E60592C02082060BA00F1EB2D4001A0777EE81D0208208000023911A000C8092B0B450001044C17207EDD05280074CF10FD43000104104020070214003940659108208080E902C4AFBF000580FE39A287082080000208';
wwv_flow_imp.g_varchar2_table(158) := 'B82E4001E03A290B440001044C17207E2F08500078214BF411010410400001970528005C06657108208080E902C4EF0D010A006FE4895E228000020820E0AA000580AB9C2C0C010410305D80F8BD224001E0954CD14F0410400001045C14A00070119345';
wwv_flow_imp.g_varchar2_table(159) := '21800002A60B10BF77042800BC932B7A8A0002082080806B021400AE51B220041040C07401E2F79200058097B2455F11400001041070498002C025481683000208982E40FCDE12A000F056BEE82D020820800002AE085000B8C2C84210400001D30588DF';
wwv_flow_imp.g_varchar2_table(160) := '6B0214005ECB18FD450001041040C005010A001710590402082060BA00F17B4F8002C07B39A3C7082080000208642D40019035210B400001044C17207E2F0A500078316BF4190104104000812C052800B2046476041040C07401E2F7A600058037F346AF';
wwv_flow_imp.g_varchar2_table(161) := '114000010410C84A8002202B3E66460001044C17207EAF0A5000783573F41B0104104000812C042800B2C06356041040C07401E2F7AE000580777347CF11400001041098B20005C094E99811010410305D80F8BD2C4001E0E5ECD177041040000104A628';
wwv_flow_imp.g_varchar2_table(162) := '400130453866430001044C17207E6F0B5000783B7FF41E010410400081290950004C898D9910400001D30588DFEB0214005ECF20FD470001041040600A02140053406316041040C07401E2F7BE000580F7734804082080000208642C4001903119332080';
wwv_flow_imp.g_varchar2_table(163) := '0002A60B10BF1F042800FC9045624000010410402043010A800CC1688E000208982E40FCFE10A000F0471E89020104104000818C04280032E2A23102082060BA00F1FB458002C02F99240E0410400001043210A000C8008BA608208080E902C4EF1F010A';
wwv_flow_imp.g_varchar2_table(164) := '00FFE49248104000010410702C4001E0988A8608208080E902C4EF27010A003F65935810400001041070284001E0108A6608208080E902C4EF2F010A007FE5936810400001041070244001E088894608208080E902C4EF37010A00BF6594781040000104';
wwv_flow_imp.g_varchar2_table(165) := '1070204001E000892608208080E902C4EF3F010A00FFE59488104000010410B015A000B025A20102082060BA00F1FB518002C08F592526041040000104BE86470400000262494441546C0428006C80988C000208982E40FCFE14A000F0675E890A010410';
wwv_flow_imp.g_varchar2_table(166) := '400081B402140069799888000208982E40FC7E15A000F06B66890B0104104000813402140069709884000208982E40FCFE15A000F06F6E890C0104104000819402140029699880000208982E40FC7E16A000F07376890D01041040008114021400296078';
wwv_flow_imp.g_varchar2_table(167) := '1B010410305D80F8FD2D4001E0EFFC121D020820800002930A50004CCAC29B08208080E902C4EF77010A00BF6798F810400001041098448002601214DE420001044C17207EFF0B5000F83FC744880002082080C004010A800924BC81000208982E40FC26';
wwv_flow_imp.g_varchar2_table(168) := '085000989065624400010410406037010A80DD40F811010410305D80F8CD10A0003023CF44890002082080C02E021400BB70F00302082060BA00F19B224001604AA689130104104000819D04280076C2E05B041040C07401E237478002C09C5C13290208';
wwv_flow_imp.g_varchar2_table(169) := '208000021F0A50007C48C13708208080E902C46F9200058049D926560410400001043E10A000F800822F08208080E902C46F9600058059F9265A041040000104920214004906FE410001044C17207ED30428004CCB38F1228000020820600950005808FC';
wwv_flow_imp.g_varchar2_table(170) := '450001044C17207EF3042800CCCB39112380000208202014006C0408208080F10200982840016062D6891901041040C078010A00E33701001040C07401E237538002C0CCBC13350208208080E1021400866F00848F0002A60B10BFA9021400A6669EB811';
wwv_flow_imp.g_varchar2_table(171) := '400001048C16A000303AFD048F0002A60B10BFB9021400E6E69EC811400001040C16A0003038F9848E0002A60B10BFC902140026679FD811400001048C15A0003036F5048E0002A60B10BFD902FF1F0000FFFFF4C444830000000649444154030057C4B1';
wwv_flow_imp.g_varchar2_table(172) := 'FFA6C2129D0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(15452400483209046511)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/admin
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(15819772801874846428)
,p_name=>'Admin'
,p_static_id=>'admin'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select 1 from md_users_v where role=''ADMINISTRATOR'' ',
    'and upper(username) = upper(:APP_USER)')))).to_clob
,p_version_scn=>'SH256:gjXipjkVe1oXB5rGiHFGMiJJioDARZdJLnIvkU4LflI'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20260910104509Z')
,p_updated_on=>wwv_flow_imp.dz('20260910104509Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(15452402481191046519)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select 1',
    '  from MD_USERS_V u',
    ' where upper( u.USERNAME ) = upper( :APP_USER )',
    '   and u.ROLE = ''ADMINISTRATOR''')))).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:d6Rm0tK2R2pkt0vlPS_eS4QWfVmZYURkUNnpHkMM98g'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20261106081038Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/payroll_analyst
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(15819771877941839648)
,p_name=>'Payroll Analyst'
,p_static_id=>'payroll-analyst'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select 1 from md_users_v where username = :APP_USER and',
    'ROLE in (''APPROVER'', ''DIRECTOR'', ''OPERATIONS_MANAGER'', ''M&A_MANAGER'', ''ADMINISTRATOR'', ''CONTROLLER'', ''M&A_ANALYST'', ''OPERATIONS_ANALYST'', ''SUPPORT'', ''ANALYST'')')))).to_clob
,p_version_scn=>'SH256:p6TaJNwSmcXqRGwvHLVZ1z-2KSyzxDmZfRTRHPZcpWE'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20260910104401Z')
,p_updated_on=>wwv_flow_imp.dz('20260910104401Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/payroll_manager
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(15819770379871832534)
,p_name=>'Payroll Manager'
,p_static_id=>'payroll-manager'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select 1',
    '  from MD_USERS_V u',
    ' where upper( u.USERNAME ) = upper( :APP_USER )',
    '   and u.ROLE IN (''OPERATIONS_MANAGER'',''APPROVER'',''DIRECTOR'',''ADMINISTRATOR'' )')))).to_clob
,p_version_scn=>'SH256:SU9siQ539cR1d0dFIYOrYd-l8I5-lpDSeBy1ooHhVOM'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20260910104250Z')
,p_updated_on=>wwv_flow_imp.dz('20261113095228Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(15452410894332046643)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(15452410894332046643)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(15452411483840046655)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(15452411117455046652)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/desktop_theme_styles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(15452414843989046668)
,p_lov_name=>'DESKTOP THEME STYLES'
,p_static_id=>'desktop-theme-styles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.name d,',
'       s.theme_style_id r',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = :app_id',
'   and t.application_id = s.application_id',
'   and t.theme_number   = s.theme_number',
'   and t.is_current     = ''Yes''',
' order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:BV99rFiD2E3hUCMQwqdJUP9mSBtytAbj6XTz8AGFmsA'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/timeframe_4_weeks
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(15452432650152046977)
,p_lov_name=>'TIMEFRAME (4 WEEKS)'
,p_static_id=>'timeframe-4-weeks'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select disp,',
'       val as seconds',
'  from table( apex_util.get_timeframe_lov_data )',
' order by insert_order'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'SECONDS'
,p_display_column_name=>'DISP'
,p_version_scn=>'SH256:MHjq8a1C6UKgUTdUiXoLyw_rytnwJPhwCeLln9D4WW8'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/user_interface/lovs/user_theme_preference
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(15452415584747046710)
,p_lov_name=>'USER_THEME_PREFERENCE'
,p_static_id=>'user-theme-preference'
,p_lov_query=>'.'||wwv_flow_imp.id(15452415584747046710)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:DLn_dOJ7xpnm9CVvk5HeeBDxUDGi5ktqZfERlWXvyAE'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(15452415869333046711)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Allow End Users to choose Theme Style'
,p_lov_return_value=>'Yes'
,p_static_id=>'yes'
);
end;
/
prompt --application/shared_components/user_interface/lovs/view_as_report_chart
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(15453082231597047131)
,p_lov_name=>'VIEW_AS_REPORT_CHART'
,p_static_id=>'view-as-report-chart'
,p_lov_query=>'.'||wwv_flow_imp.id(15453082231597047131)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:-NiiYPWYjIc3Pc-aCWde6UlxvjCf8ukbfArqZU7onD4'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(15453082879262047132)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Add Chart Page'
,p_lov_return_value=>'CHART'
,p_static_id=>'chart'
,p_lov_template=>'<span class="fa fa-pie-chart" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(15453082489308047132)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Add Report Page'
,p_lov_return_value=>'REPORT'
,p_static_id=>'report'
,p_lov_template=>'<span class="fa fa-table" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(15452402814857046526)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(15452397197941045641)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20261006121128Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(15453102965689047216)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13334834739290534366)
,p_short_name=>'All Incidents'
,p_static_id=>'all-incidents'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261006121128Z')
,p_updated_on=>wwv_flow_imp.dz('20261006121128Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13227936090056458303)
,p_short_name=>'Audit Logs'
,p_static_id=>'audit-logs'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20260929091347Z')
,p_updated_on=>wwv_flow_imp.dz('20260929091347Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(12864117894371408894)
,p_short_name=>'Bulk Upload'
,p_static_id=>'bulk-upload'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
,p_created_on=>wwv_flow_imp.dz('20261124140939Z')
,p_updated_on=>wwv_flow_imp.dz('20261124140939Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(12827112389975731838)
,p_parent_id=>wwv_flow_imp.id(12864117894371408894)
,p_short_name=>'Bulk Upload PORT Action'
,p_static_id=>'bulk-upload-port-action'
,p_link=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143639Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(12803577048085356605)
,p_parent_id=>wwv_flow_imp.id(12864117894371408894)
,p_short_name=>'Bulk Upload PORT Incident'
,p_static_id=>'bulk-upload-port-incident'
,p_link=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143705Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(12847853953449456336)
,p_parent_id=>wwv_flow_imp.id(12864117894371408894)
,p_short_name=>'Bulk Upload PORT Transaction'
,p_static_id=>'bulk-upload-port-transaction'
,p_link=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:::'
,p_page_id=>12
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143716Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(15452397344309045645)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(12822533328231777805)
,p_short_name=>'My Work Queue'
,p_static_id=>'my-work-queue'
,p_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>9
,p_created_on=>wwv_flow_imp.dz('20261106125701Z')
,p_updated_on=>wwv_flow_imp.dz('20261106125701Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(15453059041265662015)
,p_short_name=>'Create / Edit Incident'
,p_static_id=>'open-incidents'
,p_link=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20260831070604Z')
,p_updated_on=>wwv_flow_imp.dz('20260928131109Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(13209703075637775439)
,p_short_name=>'Open Incidents'
,p_static_id=>'open-incidents-2'
,p_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>5
,p_created_on=>wwv_flow_imp.dz('20260928131139Z')
,p_updated_on=>wwv_flow_imp.dz('20260928131139Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(12887954510885722199)
,p_short_name=>'Recovery Dashboard'
,p_static_id=>'recovery-dashboard'
,p_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>7
,p_created_on=>wwv_flow_imp.dz('20261112062244Z')
,p_updated_on=>wwv_flow_imp.dz('20261112062244Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(15452398066558045663)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.1'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>2599349576570175875
,p_default_page_template=>4073832297226169690
,p_default_dialog_template=>2101883943284197310
,p_error_template=>2102634289808461002
,p_printer_friendly_template=>4073832297226169690
,p_login_template=>2102634289808461002
,p_default_button_template=>4073839297780169708
,p_default_region_template=>4073835273271169698
,p_default_chart_template=>4073835273271169698
,p_default_form_template=>4073835273271169698
,p_default_reportr_template=>4073835273271169698
,p_default_wizard_template=>4073835273271169698
,p_default_menur_template=>2532939663579242476
,p_default_listr_template=>4073835273271169698
,p_default_irr_template=>2102002977963900996
,p_default_report_template=>2540130677583398057
,p_default_label_template=>2320077351817916916
,p_default_menu_template=>4073839682315169711
,p_default_list_template=>4073837480889169704
,p_default_top_nav_list_temp=>2528231041045349458
,p_default_side_nav_list_temp=>2469215554099805162
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2127905476394690047
,p_default_dialogr_template=>4502917002193490937
,p_default_option_label=>2320077351817916916
,p_default_required_label=>2528236951996823187
,p_default_navbar_list_template=>2849019392706229583
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.1/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4073840274158169736,2000,'universal-theme',8842.261)
,p_version_scn=>'SH256:sNQTWrmqUbC9_09M0mHw2HL-DYZFga0bHhMw_8MocDY'
,p_version_scn_master=>'SH256:WOPVC8vP1TPWUxczh2dJ4mCZcNGSTzA1cn8DjR2oQjY'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260921085620Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(15452396482305045628)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(15452401093833046516)
,p_build_option_name=>'Feature: Activity Reporting'
,p_static_id=>'feature-activity-reporting'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:lzgblhVTHdsLZ2SVZQtKCpccbHJ-NIdtYcemlW_ATts'
,p_feature_identifier=>'APPLICATION_ACTIVITY_REPORTING'
,p_build_option_comment=>'Include numerous reports and charts on end user activity.'
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065149Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(15452401771762046516)
,p_build_option_name=>'Feature: Theme Style Selection'
,p_static_id=>'feature-theme-style-selection'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:QRbJopHL0jPGfJBmzVDfxlGvtK3A5q4-lkLWnG9Vv6I'
,p_feature_identifier=>'APPLICATION_THEME_STYLE_SELECTION'
,p_build_option_comment=>'Allow administrators to select a default color scheme (theme style) for the application. Administrators can also choose to allow end users to choose their own theme style. '
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065149Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/open_door_for_testing
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(15452981110176584610)
,p_name=>'Open Door for Testing'
,p_static_id=>'open-door-for-testing'
,p_scheme_type=>'NATIVE_OPEN_DOOR'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:2MYbCxRHBLih6powmeJBsl_-vrUqNwTP9TQsPSLkiEM'
,p_created_on=>wwv_flow_imp.dz('20260831065310Z')
,p_updated_on=>wwv_flow_imp.dz('20260928163909Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(15452396834397045633)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20260831065141Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/security/authentications/single_sign_on_sso
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(15452981287507584660)
,p_name=>'Single Sign On (SSO)'
,p_static_id=>'single-sign-on-sso'
,p_scheme_type=>'NATIVE_SAML'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'uppercase_username', 'Y',
  'use_saml_attributes', 'INSTANCE')).to_clob
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:KP7WctyR5flV-c6o7pqgL4VWlKC3FqH86GEZym7EWBc'
,p_created_on=>wwv_flow_imp.dz('20260831065311Z')
,p_updated_on=>wwv_flow_imp.dz('20261009035737Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/data_loads/create_port_action
begin
wwv_flow_imp_shared.create_load_table(
 p_id=>wwv_flow_imp.id(12834510643652395610)
,p_name=>'Create PORT Action'
,p_static_id=>'create-port-action'
,p_target_type=>'COLLECTION'
,p_collection_name=>'PORT_ACTIONS'
,p_data_profile_id=>wwv_flow_imp.id(12834508421030395552)
,p_loading_method=>'APPEND'
,p_commit_interval=>200
,p_error_handling=>'ABORT'
,p_skip_validation=>'N'
,p_version_scn=>'SH256:pqlHdDC2kxUSr1IzHtKa-2283zlZPR7mTLSgkgzCZEw'
,p_created_on=>wwv_flow_imp.dz('20261120072047Z')
,p_updated_on=>wwv_flow_imp.dz('20261120083622Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile(
 p_id=>wwv_flow_imp.id(12834508421030395552)
,p_name=>'Create PORT Action'
,p_format=>'XLSX'
,p_encoding=>'utf-8'
,p_default_xlsx_sheet_name=>'sheet1.xml'
,p_has_header_row=>true
,p_created_on=>wwv_flow_imp.dz('20261120072046Z')
,p_updated_on=>wwv_flow_imp.dz('20261120083622Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12834508864666395603)
,p_data_profile_id=>wwv_flow_imp.id(12834508421030395552)
,p_name=>'C001'
,p_static_id=>'c001'
,p_sequence=>1
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'PORT_ID'
,p_created_on=>wwv_flow_imp.dz('20261120072047Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072047Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12834509256031395606)
,p_data_profile_id=>wwv_flow_imp.id(12834508421030395552)
,p_name=>'C002'
,p_static_id=>'c002'
,p_sequence=>2
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'ACTION_TYPE'
,p_created_on=>wwv_flow_imp.dz('20261120072047Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072047Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12834509702913395607)
,p_data_profile_id=>wwv_flow_imp.id(12834508421030395552)
,p_name=>'C003'
,p_static_id=>'c003'
,p_sequence=>3
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'ACTION_DATE'
,p_created_on=>wwv_flow_imp.dz('20261120072047Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072047Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12834510028828395608)
,p_data_profile_id=>wwv_flow_imp.id(12834508421030395552)
,p_name=>'C004'
,p_static_id=>'c004'
,p_sequence=>4
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'ACTION_CHANNEL'
,p_created_on=>wwv_flow_imp.dz('20261120072047Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072047Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12834510427123395609)
,p_data_profile_id=>wwv_flow_imp.id(12834508421030395552)
,p_name=>'C005'
,p_static_id=>'c005'
,p_sequence=>5
,p_column_type=>'DATA'
,p_data_type=>'CLOB'
,p_selector_type=>'NAME'
,p_selector=>'ACTION_COMMENTS'
,p_created_on=>wwv_flow_imp.dz('20261120072047Z')
,p_updated_on=>wwv_flow_imp.dz('20261120083622Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/data_loads/create_port_incident
begin
wwv_flow_imp_shared.create_load_table(
 p_id=>wwv_flow_imp.id(12803442647976312372)
,p_name=>'Create PORT Incident'
,p_static_id=>'create-port-incident'
,p_target_type=>'COLLECTION'
,p_collection_name=>'PORT_INCIDENT'
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_loading_method=>'APPEND'
,p_commit_interval=>200
,p_error_handling=>'ABORT'
,p_skip_validation=>'N'
,p_version_scn=>'SH256:jtgS-puRXZrrvA3ZWC8lpMa4p7S_9DEoLCvUewpA0qU'
,p_created_on=>wwv_flow_imp.dz('20261117081154Z')
,p_updated_on=>wwv_flow_imp.dz('20261120083701Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile(
 p_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'Create PORT Incident'
,p_format=>'XLSX'
,p_encoding=>'utf-8'
,p_default_xlsx_sheet_name=>'sheet1.xml'
,p_has_header_row=>true
,p_created_on=>wwv_flow_imp.dz('20261117081154Z')
,p_updated_on=>wwv_flow_imp.dz('20261120083701Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804019704981475504)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C001'
,p_static_id=>'c001'
,p_sequence=>1
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'OVERPAYMENT_DATE'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112915Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804020119127475521)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C002'
,p_static_id=>'c002'
,p_sequence=>2
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'PAYROLL_STATUS'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804020537991475522)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C003'
,p_static_id=>'c003'
,p_sequence=>3
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'SOURCE'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112915Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804021096639475522)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C004'
,p_static_id=>'c004'
,p_sequence=>4
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'OVERPAYMENT_TYPE'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804021605515475523)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C005'
,p_static_id=>'c005'
,p_sequence=>5
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'COUNTRY'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804022053532475524)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C006'
,p_static_id=>'c006'
,p_sequence=>6
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'EMPLOYEE_ID'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112915Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804022581243475524)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C007'
,p_static_id=>'c007'
,p_sequence=>7
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'EMPLOYEE_NAME'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804023071254475525)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C008'
,p_static_id=>'c008'
,p_sequence=>8
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'TERMINATION_DATE'
,p_created_on=>wwv_flow_imp.dz('20261117112546Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804026406385493554)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C009'
,p_static_id=>'c009'
,p_sequence=>9
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'PERSONAL_EMAIL_ADDRESS'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804026726105493565)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C010'
,p_static_id=>'c010'
,p_sequence=>10
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'EMPLOYEE_AGREEMENT_DATE'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804027259862493566)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C011'
,p_static_id=>'c011'
,p_sequence=>11
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'INITIAL_GROSS_AMOUNT_LC'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804027741911493566)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C012'
,p_static_id=>'c012'
,p_sequence=>12
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'HR_LETTER_SENT'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804028249425493567)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C013'
,p_static_id=>'c013'
,p_sequence=>13
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'INFORMED_LEGAL'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804028773973493567)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C014'
,p_static_id=>'c014'
,p_sequence=>14
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'IS_401K'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804029278475493568)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C015'
,p_static_id=>'c015'
,p_sequence=>15
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'CROSS_TAX_YEAR_NET_AMOUNT'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804029781263493569)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C016'
,p_static_id=>'c016'
,p_sequence=>16
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector_type=>'NAME'
,p_selector=>'REPORT_REFERENCE'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261117112846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12804030308466493569)
,p_data_profile_id=>wwv_flow_imp.id(12803435262001312301)
,p_name=>'C017'
,p_static_id=>'c017'
,p_sequence=>17
,p_column_type=>'DATA'
,p_data_type=>'CLOB'
,p_selector_type=>'NAME'
,p_selector=>'COMMENTS'
,p_created_on=>wwv_flow_imp.dz('20261117112846Z')
,p_updated_on=>wwv_flow_imp.dz('20261120083701Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/shared_components/data_loads/create_port_transaction
begin
wwv_flow_imp_shared.create_load_table(
 p_id=>wwv_flow_imp.id(12847840053713450489)
,p_name=>'Create PORT Transaction'
,p_static_id=>'create-port-transaction'
,p_target_type=>'COLLECTION'
,p_collection_name=>'PORT_TRANSACTIONS'
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_loading_method=>'APPEND'
,p_commit_interval=>200
,p_error_handling=>'ABORT'
,p_skip_validation=>'N'
,p_version_scn=>'SH256:kfMh8_hUh2hJHGXODA9oVWBadXYIlXQnLNeJ08oTmYY'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045636Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile(
 p_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'Create PORT Transaction'
,p_format=>'XLSX'
,p_encoding=>'utf-8'
,p_default_xlsx_sheet_name=>'sheet1.xml'
,p_has_header_row=>true
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12847837886876450482)
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'C001'
,p_static_id=>'c001'
,p_sequence=>1
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'PORT_ID'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12847838294175450485)
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'C002'
,p_static_id=>'c002'
,p_sequence=>2
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'TRANSACTION_TYPE'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12847838674048450486)
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'C003'
,p_static_id=>'c003'
,p_sequence=>3
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'TRANSACTION_DATE'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12847839039795450487)
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'C004'
,p_static_id=>'c004'
,p_sequence=>4
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'RECOVERY_METHOD'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12847839434936450487)
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'C005'
,p_static_id=>'c005'
,p_sequence=>5
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>32767
,p_selector_type=>'NAME'
,p_selector=>'TRANSACTION_AMOUNT_LC'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(12847839883058450488)
,p_data_profile_id=>wwv_flow_imp.id(12847837239532450431)
,p_name=>'CLOB001'
,p_static_id=>'clob001'
,p_sequence=>6
,p_column_type=>'DATA'
,p_data_type=>'CLOB'
,p_selector_type=>'NAME'
,p_selector=>'TRANSACTION_COMMENTS'
,p_created_on=>wwv_flow_imp.dz('20261123045635Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20260831065149Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065149Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'PORT'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Payroll Analyst presentation 01: page-local native Universal Theme styling. */',
'.t-Body-content:has(.ffa-pa-region) {',
'  background: var(--ut-body-background-color, var(--ut-component-background-color));',
'  background: color-mix(in srgb, var(--ut-component-background-color) 94%, var(--ut-component-text-default-color));',
'}',
'.ffa-pa-region { margin-bottom: .75rem; border-radius: var(--ut-component-border-radius, .5rem); }',
'.ffa-pa-card {',
'  border: 1px solid var(--ut-component-border-color);',
'  background: var(--ut-component-background-color);',
'  color: var(--ut-component-text-default-color);',
'}',
'.ffa-pa-card > .t-Region-header {',
'  background: var(--ut-component-highlight-background-color, var(--ut-component-background-color));',
'  background: color-mix(in srgb, var(--ut-component-background-color) 96%, var(--ut-component-text-default-color));',
'  padding: .5rem .875rem;',
'  flex-wrap: wrap;',
'  gap: .375rem;',
'}',
'.ffa-pa-card > .t-Region-header > .t-Region-headerItems { padding-block: 0; min-width: 0; }',
'.ffa-pa-card > .t-Region-header > .t-Region-headerItems--title { padding-inline: 0; }',
'.ffa-pa-card > .t-Region-header > .t-Region-headerItems--buttons { flex-wrap: wrap; gap: .375rem; max-width: 100%; }',
'.ffa-pa-card .t-Region-title { font-size: 1.0625rem; font-weight: 600; overflow-wrap: anywhere; }',
'.ffa-pa-card .t-Region-body { padding: .5rem .875rem; }',
'.ffa-pa-overview {',
'  padding: .5rem .875rem;',
'  border-inline-start: .25rem solid var(--ut-palette-info, var(--ut-component-border-color));',
'  background: var(--ut-palette-info-shade, var(--ut-component-highlight-background-color));',
'  color: var(--ut-component-text-default-color);',
'}',
'.ffa-pa-overview .t-ContentBlock-title { font-size: 1.75rem; line-height: 1.3; margin-block: 0 .25rem; }',
'.ffa-pa-overview .t-ContentBlock-body { padding: 0; }',
'.ffa-pa-overview p { margin-block: .25rem; line-height: 1.4; }',
'.ffa-pa-form {',
'  --a-field-input-font-size: .9375rem;',
'  --a-field-input-padding-y: .5rem;',
'  --ut-field-padding-y: .25rem;',
'  --ut-field-label-padding-y: .125rem;',
'}',
'.ffa-pa-form .t-Form-fieldContainer { padding-block: 0; }',
'.ffa-pa-form :is(.t-Form-labelContainer, .t-Form-inputContainer) { padding-block: .125rem; min-width: 0; }',
'.ffa-pa-form :is(.apex-item-text, .apex-item-select) { min-height: 2.5rem; }',
'.ffa-pa-form .apex-item-textarea { font-size: min(var(--a-field-display-font-size, .875rem), .875rem); }',
'.ffa-pa-form .apex-item-display-only { color: var(--ut-component-text-default-color); overflow-wrap: anywhere; }',
'.ffa-pa-report .t-Report-cell { padding-block: .5rem; vertical-align: middle; }',
'.ffa-pa-report .t-Report-colHead { padding-block: .5rem; }',
'/* Keep native table structure and all columns; wide reports scroll horizontally. */',
'.ffa-pa-report .t-Report-wrap { max-width: 100%; overflow-x: auto; }',
'.ffa-pa-report .t-Report-cell { overflow-wrap: anywhere; }',
'.ffa-pa-report .ffa-pa-status {',
'  display: inline-block;',
'  padding: .25rem .75rem;',
'  border-radius: 2rem;',
'  border: 1px solid var(--ut-component-border-color);',
'  background: var(--ut-component-highlight-background-color, var(--ut-component-background-color));',
'  color: var(--ut-component-text-default-color);',
'  font-size: .8125rem;',
'  line-height: 1.4;',
'  font-weight: 600;',
'  white-space: nowrap;',
'}',
'.ffa-pa-report .ffa-pa-status--success {',
'  border-color: var(--ut-palette-success, var(--ut-component-border-color));',
'  background: var(--ut-palette-success-shade, var(--ut-component-highlight-background-color));',
'}',
'.ffa-pa-report .ffa-pa-status--warning {',
'  border-color: var(--ut-palette-warning, var(--ut-component-border-color));',
'  background: var(--ut-palette-warning-shade, var(--ut-component-highlight-background-color));',
'}',
'.ffa-pa-report .ffa-pa-status--danger {',
'  border-color: var(--ut-palette-danger, var(--ut-component-border-color));',
'  background: var(--ut-palette-danger-shade, var(--ut-component-highlight-background-color));',
'}',
'.ffa-pa-report .ffa-pa-status--info {',
'  border-color: var(--ut-palette-info, var(--ut-component-border-color));',
'  background: var(--ut-palette-info-shade, var(--ut-component-highlight-background-color));',
'}',
'/* Preview content remains escaped native text, never interpreted as markup. */',
'.ffa-pa-report#file-content-preview .t-Report-cell {',
'  font-family: var(--a-base-font-family-mono, monospace);',
'  font-size: .8125rem;',
'  white-space: pre-wrap;',
'}',
'@media (max-width: 800px) {',
'  .ffa-pa-form .row > .col:has(> .t-Form-fieldContainer) { width: 100%; max-width: 100%; flex-basis: 100%; }',
'  .ffa-pa-card > .t-Region-header > .t-Region-headerItems--buttons { margin-inline-start: 0; }',
'  .ffa-pa-overview .t-ContentBlock-title { font-size: 1.5rem; }',
'}',
'/* Metadata presentation 01: native cards, modal overflow and established action gaps. */',
'.ffa-pa-card.ffa-header-actions > .t-Region-header { column-gap: 1rem; row-gap: .5rem; }',
'.ffa-pa-card.ffa-header-actions > .t-Region-header > .t-Region-headerItems--buttons { gap: .5rem; }',
'.t-Dialog-body:has(.ffa-pa-region) {',
'  padding: .875rem;',
'  background: var(--ut-body-background-color, var(--ut-component-background-color));',
'  background: color-mix(in srgb, var(--ut-component-background-color) 94%, var(--ut-component-text-default-color));',
'}',
'/* Home presentation 01: a task directory, never an automatic dashboard or workflow. */',
'#home-about p { margin: .25rem 0 .625rem; line-height: 1.5; max-width: 85ch; }',
'#home-about p:last-child { margin-bottom: .25rem; }',
':is(#home-tasks, #home-admin-tasks) .t-Cards {',
'  display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: .875rem;',
'  padding: 0; margin: 0; list-style: none;',
'}',
':is(#home-tasks, #home-admin-tasks) .t-Cards::before, :is(#home-tasks, #home-admin-tasks) .t-Cards::after { display: none; }',
':is(#home-tasks, #home-admin-tasks) .t-Cards > .t-Cards-item {',
'  display: flex; float: none; width: auto; max-width: none; min-width: 0; margin: 0; padding: 0;',
'}',
':is(#home-tasks, #home-admin-tasks) .t-Card { width: 100%; min-width: 0; height: 100%; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-wrap {',
'  display: flex; flex-direction: column; height: 100%; min-width: 0;',
'  border: 1px solid var(--ut-component-border-color);',
'  border-radius: var(--ut-component-border-radius, .5rem);',
'  background: var(--ut-component-background-color);',
'  color: var(--ut-component-text-default-color); text-decoration: none;',
'}',
':is(#home-tasks, #home-admin-tasks) .t-Card-title { font-size: 1.125rem; line-height: 1.4; overflow-wrap: anywhere; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-body { flex-grow: 1; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-desc { line-height: 1.5; overflow-wrap: anywhere; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-wrap:focus-visible {',
'  outline: 2px solid var(--ut-palette-primary, var(--ut-component-text-default-color)); outline-offset: 3px;',
'}',
'@media (max-width: 1000px) { :is(#home-tasks, #home-admin-tasks) .t-Cards { grid-template-columns: repeat(2, minmax(0, 1fr)); } }',
'@media (max-width: 640px) { :is(#home-tasks, #home-admin-tasks) .t-Cards { grid-template-columns: minmax(0, 1fr); } }',
'@media (prefers-reduced-motion: reduce) { :is(#home-tasks, #home-admin-tasks) .t-Card-wrap, :is(#home-tasks, #home-admin-tasks) .t-Card-colorFill { transition: none; } }',
'/* Home presentation 02: native About header accent, preserving compact spacing. */',
':is(#home-about, #home-tasks, #home-admin-tasks) > .t-Region-header {',
'  background: var(--ut-region-header-background-color);',
'  color: var(--ut-region-header-text-color);',
'}',
':is(#home-about, #home-tasks, #home-admin-tasks) > .t-Region-header .t-Region-title { color: inherit; }',
'',
'/* Home presentation 03: compact native card headers, larger icons and two task groups. */',
':is(#home-tasks, #home-admin-tasks) .t-Cards {',
'  --ut-cardlist-icon-container-size: 2.5rem;',
'  --ut-cardlist-icon-size: 1.25rem;',
'  --ut-cardlist-titlewrap-padding-y: .5rem;',
'}',
':is(#home-tasks, #home-admin-tasks) .t-Card-icon { width: 2.5rem; height: 2.5rem; line-height: 2.5rem; margin: .625rem auto .25rem; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-icon .t-Icon { --a-icon-size: 1.25rem; font-size: 1.25rem; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-titleWrap { padding: .375rem 1rem .625rem; }',
':is(#home-tasks, #home-admin-tasks) .t-Card-title { margin: 0; }'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124143048Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15819819832241129683)
,p_plug_name=>'About this Application'
,p_static_id=>'about-this-application'
,p_region_name=>'home-about'
,p_region_template_options=>'#DEFAULT#:t-Region--accent2:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'PORT helps Payroll teams manage overpayment cases from identification through recovery and closure. It brings case details, actions, transactions, balances, and audit history in one place.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260928131648Z')
,p_updated_on=>wwv_flow_imp.dz('20260928142611Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15819819860529129684)
,p_plug_name=>'Get Started'
,p_static_id=>'home-tasks'
,p_region_name=>'home-tasks'
,p_region_css_classes=>'ffa-pa-region ffa-pa-card ffa-home-tasks'
,p_region_template_options=>'#DEFAULT#:t-Region--accent2:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors:t-Cards--basic:t-Cards--displayIcons:t-Cards--3cols:t-Cards--animColorFill'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(13209706622937804349)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2888245825625742894
,p_created_on=>wwv_flow_imp.dz('20260928131648Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143048Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452410287958046602)
,p_plug_name=>'Open Cases'
,p_static_id=>'port'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260901104629Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Create New Incident'
,p_alias=>'CREATE-NEW-INCIDENT'
,p_step_title=>'Create / New Incident'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Transaction Logs and Action Logs: wrap headers */',
'#TRANSACTION_LOGS .a-GV-headerLabel,',
'#ACTION_LOGS .a-GV-headerLabel {',
'  white-space: normal !important;',
'  overflow-wrap: anywhere;',
'  line-height: 1.25;',
'}',
'',
'/* Wrap cell content */',
'#TRANSACTION_LOGS .a-GV-cell,',
'#TRANSACTION_LOGS .a-GV-cell .a-GV-cellContent,',
'#ACTION_LOGS .a-GV-cell,',
'#ACTION_LOGS .a-GV-cell .a-GV-cellContent {',
'  white-space: normal !important;',
'  overflow-wrap: anywhere;',
'  word-break: normal;',
'  line-height: 1.35;',
'  height: auto !important;',
'}',
'',
'/* Let rows expand for wrapped comments */',
'#TRANSACTION_LOGS .a-GV-row,',
'#ACTION_LOGS .a-GV-row {',
'  height: auto !important;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20260831070604Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261207090026Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15494620684866667876)
,p_plug_name=>'Actions'
,p_static_id=>'ACTIONS'
,p_region_template_options=>'#DEFAULT#:is-expanded:t-Region--accent11:t-Region--scrollBody'
,p_plug_template=>2665811232373458102
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P2_PORT_ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260903132302Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15494620749677667877)
,p_plug_name=>'Add Action'
,p_static_id=>'ADD_ACTION'
,p_parent_plug_id=>wwv_flow_imp.id(15494620684866667876)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PORT_ACTION'
,p_include_rowid_column=>false
,p_is_editable=>false
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>':P2_PORT_ID IS NOT NULL AND :P2_PAYROLL_STATUS NOT LIKE ''Closed%'''
,p_plug_display_when_cond2=>'PLSQL'
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20261120091424Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15494622703730667896)
,p_plug_name=>'Action Logs'
,p_static_id=>'action-history'
,p_region_name=>'ACTION_LOGS'
,p_parent_plug_id=>wwv_flow_imp.id(15494620684866667876)
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'FUNC_BODY_RETURNING_SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return q''~',
'select PORT_ACTION_ID,',
'       PORT_ID,',
'       ACTION_CHANNEL,',
'       ACTION_COMMENTS,',
'       ACTION_DATE,',
'       ACTION_TYPE,',
'       CREATED_BY,',
'       CREATED_ON,',
'       UPDATED_BY,',
'       UPDATED_ON',
'  from PORT_ACTION',
'  where PORT_ID = :P2_PORT_ID',
'  ORDER BY CREATED_ON DESC',
'~'';'))
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P2_PORT_ID'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20260901134347Z')
,p_updated_on=>wwv_flow_imp.dz('20261120102928Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623120269667900)
,p_name=>'ACTION_CHANNEL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_CHANNEL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Action Channel'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101225Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623219588667901)
,p_name=>'ACTION_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Action Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101225Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623313593667902)
,p_name=>'ACTION_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Action Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101225Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623354938667903)
,p_name=>'ACTION_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Action Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101225Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623480610667904)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101226Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623550387667905)
,p_name=>'CREATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101226Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623855287667908)
,p_name=>'Edit'
,p_source_type=>'NONE'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_LINK'
,p_heading=>'Edit'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>30
,p_value_alignment=>'LEFT'
,p_link_target=>'javascript:void(null);'
,p_link_text=>'<span class="t-Icon fa fa-edit" aria-hidden="true"></span>'
,p_link_attributes=>'id=''&PORT_ACTION_ID.'' class="action_edit" title="Click to edit"'
,p_use_as_row_header=>false
,p_enable_hide=>false
,p_escape_on_http_output=>true
,p_updated_on=>wwv_flow_imp.dz('20260902131715Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494622932948667898)
,p_name=>'PORT_ACTION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ACTION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260902082716Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623035230667899)
,p_name=>'PORT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Port Id'
,p_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260902101225Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623709854667906)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101226Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15494623777441667907)
,p_name=>'UPDATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902101226Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(15494622764188667897)
,p_internal_uid=>2691473426072651825
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>false
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function (config) {',
'    var $ = apex.jQuery,',
'        toolbarData = $.apex.interactiveGrid.copyDefaultToolbar(),',
'        toolbarGroup = toolbarData.toolbarFind("actions3");',
'',
'    toolbarGroup.controls.push({',
'        type: "BUTTON",',
'        action: "show-download-dialog",',
'        icon: "fa fa-download-alt",',
'        iconBeforeLabel: true,',
'        label: "Download"',
'    });',
'',
'    config.toolbarData = toolbarData;',
'',
'    return config;',
'}'))
,p_updated_on=>wwv_flow_imp.dz('20261120102928Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(15510302975057158235)
,p_interactive_grid_id=>wwv_flow_imp.id(15494622764188667897)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261120102928Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(15510303060577158236)
,p_report_id=>wwv_flow_imp.id(15510302975057158235)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510303546560158238)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(15494622932948667898)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510304450766158240)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(15494623035230667899)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510305381892158242)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(15494623120269667900)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>131
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510306272045158243)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(15494623219588667901)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>251
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510307157774158244)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(15494623313593667902)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>110
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510308038859158246)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(15494623354938667903)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>111
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510308977759158247)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(15494623480610667904)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>232
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510309922339158248)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(15494623550387667905)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>96
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510310795701158250)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(15494623709854667906)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>238
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15510311677517158251)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(15494623777441667907)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>100
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15536793541096622573)
,p_view_id=>wwv_flow_imp.id(15510303060577158236)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(15494623855287667908)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>40
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15576157955055965397)
,p_plug_name=>'Add Transaction'
,p_static_id=>'add-transaction'
,p_parent_plug_id=>wwv_flow_imp.id(15576157860330965396)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PORT_TRANSACTION'
,p_include_rowid_column=>false
,p_is_editable=>false
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>':P2_PORT_ID IS NOT NULL AND :P2_PAYROLL_STATUS NOT LIKE ''Closed%'''
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20261120091424Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14877693021698508695)
,p_plug_name=>'Additional Variables'
,p_static_id=>'additional-variables'
,p_region_template_options=>'#DEFAULT#:js-dialog-size600x400'
,p_plug_template=>2674150083631647148
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831095724Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113545Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453058439493662009)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--compactTitle:t-BreadcrumbRegion--useBreadcrumbTitle:t-Form--noPadding:margin-top-none:margin-bottom-none'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_required_patch=>wwv_flow_imp.id(15452396482305045628)
,p_created_on=>wwv_flow_imp.dz('20260831070604Z')
,p_updated_on=>wwv_flow_imp.dz('20260928141900Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15593292369367508301)
,p_plug_name=>'Mark Incident as Invalid'
,p_static_id=>'mark-incident-as-invalid'
,p_region_template_options=>'#DEFAULT#:js-dialog-size600x400'
,p_plug_template=>2674150083631647148
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260903074242Z')
,p_updated_on=>wwv_flow_imp.dz('20260918040839Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15494622419486667893)
,p_plug_name=>'Incident'
,p_static_id=>'open-incident'
,p_region_template_options=>'#DEFAULT#:is-expanded:t-Region--accent11:t-Region--scrollBody:margin-top-none'
,p_plug_template=>2665811232373458102
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901132727Z')
,p_updated_on=>wwv_flow_imp.dz('20260928141925Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453059257954662035)
,p_plug_name=>'Open Incident'
,p_static_id=>'open-incidents'
,p_parent_plug_id=>wwv_flow_imp.id(15494622419486667893)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PORT'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260901132824Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15544642370209590610)
,p_plug_name=>'Transaction Logs'
,p_static_id=>'transaction-logs'
,p_region_name=>'TRANSACTION_LOGS'
,p_parent_plug_id=>wwv_flow_imp.id(15576157860330965396)
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'FUNC_BODY_RETURNING_SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return q''~',
'select PORT_TRANSACTION_ID,',
'       PT.PORT_ID,',
'       PT.CURRENCY,',
'       PT.IS_VOID,',
'       PT.IS_VOID_COMMENTS,',
'       PT.LC_TO_USD_EX_RATE,',
'       RECOVERY_METHOD,',
'       TRANSACTION_AMOUNT_LC,',
'       TRANSACTION_AMOUNT_USD,',
'       TRANSACTION_COMMENTS,',
'       TRANSACTION_DATE,',
'       TRANSACTION_TYPE,',
'       PT.CREATED_BY,',
'       PT.CREATED_ON,',
'       PT.UPDATED_BY,',
'       PT.UPDATED_ON,',
'       CASE WHEN PT.IS_VOID = ''N'' AND P.PAYROLL_STATUS NOT LIKE ''Closed%'' THEN ''fa-ban'' WHEN PT.IS_VOID=''Y'' THEN NULL  END ICON,',
'       CASE WHEN PT.IS_VOID = ''N'' AND P.PAYROLL_STATUS NOT LIKE ''Closed%'' and TRANSACTION_TYPE in (''Payroll write off'', ''LOB write off'') THEN ''fa-edit'' ELSE NULL END EDIT_FLAG,',
'       CASE WHEN ((P.PAYROLL_STATUS NOT LIKE ''Closed%'' and MANAGER_APPROVAL_STATUS = ''Awaiting Approval'' and TRANSACTION_TYPE in (''Payroll write off'', ''LOB write off'') and IS_VOID = ''N'' and TRANSACTION_AMOUNT_USD <= 10000) or ',
'            (P.PAYROLL_STATUS NOT LIKE ''Closed%'' and MANAGER_APPROVAL_STATUS = ''Awaiting Approval'' and TRANSACTION_TYPE in (''Payroll write off'', ''LOB write off'') and IS_VOID = ''N'' and TRANSACTION_AMOUNT_USD > 10000 and LOWER(:APP_USER)= ''adrian.apost'
||'oleanu@oracle.com'')) THEN ''fa-check'' ELSE NULL END APPROVAL_REQUIRED_FLAG,',
'       APPROVED_BY, MANAGER_APPROVAL_STATUS, MANAGER_APPROVAL_COMMENTS',
'  from PORT_TRANSACTION PT INNER JOIN PORT P ON PT.PORT_ID = P.PORT_ID',
'  where PT.PORT_ID = :P2_PORT_ID',
'  ORDER BY CREATED_ON DESC',
'~'';'))
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P2_PORT_ID'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20260902125548Z')
,p_updated_on=>wwv_flow_imp.dz('20261207084150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630482962723131815)
,p_name=>'APPROVAL_REQUIRED_FLAG'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_REQUIRED_FLAG'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Approval Required Flag'
,p_display_sequence=>260
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260910111216Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630482281950131808)
,p_name=>'APPROVED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Approved/ Rejected By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>270
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260910115930Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630483081053131816)
,p_name=>'APPROVE_WRITE_OFF'
,p_source_type=>'NONE'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_HTML_EXPRESSION'
,p_heading=>'Approve / Reject Write-Off'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>220
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'html_expression', '<span class="fa &APPROVAL_REQUIRED_FLAG." > </span>')).to_clob
,p_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:RR,4:P4_PORT_TRANSACTION_ID,P4_PORT_ID,P4_TRANSACTION_AMOUNT_USD:&PORT_TRANSACTION_ID.,&PORT_ID.,&TRANSACTION_AMOUNT_USD.'
,p_link_attributes=>'id=''&PORT_TRANSACTION_ID.'' class="transaction_approve" title="Click to approve"'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_security_scheme=>wwv_flow_imp.id(15819770379871832534)
,p_updated_on=>wwv_flow_imp.dz('20261123114518Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593289813678508275)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593289922646508276)
,p_name=>'CREATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544642814530590614)
,p_name=>'CURRENCY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Currency'
,p_display_sequence=>80
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630480298387131788)
,p_name=>'EDIT'
,p_source_type=>'NONE'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_HTML_EXPRESSION'
,p_heading=>'Edit'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>210
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'html_expression', '<span class="fa &EDIT_FLAG." > </span>')).to_clob
,p_link_target=>'javascript:void(null);'
,p_link_attributes=>'id=''&PORT_TRANSACTION_ID.'' class="transaction_edit" title="Click to edit"'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_updated_on=>wwv_flow_imp.dz('20260910070559Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630480184286131787)
,p_name=>'EDIT_FLAG'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EDIT_FLAG'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Edit Flag'
,p_display_sequence=>240
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260910111217Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593292018356508297)
,p_name=>'ICON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ICON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Icon'
,p_display_sequence=>230
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260910111217Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544642913854590615)
,p_name=>'IS_VOID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_VOID'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Is Void?'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>30
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>1
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544643010239590616)
,p_name=>'IS_VOID_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_VOID_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Is Void Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544643084831590617)
,p_name=>'LC_TO_USD_EX_RATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LC_TO_USD_EX_RATE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Lc To Usd Ex Rate'
,p_display_sequence=>90
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630482526874131810)
,p_name=>'MANAGER_APPROVAL_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'MANAGER_APPROVAL_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Manager Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>290
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260910112839Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15630482422403131809)
,p_name=>'MANAGER_APPROVAL_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'MANAGER_APPROVAL_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Manager Approval Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>280
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260910111217Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593291865516508296)
,p_name=>'MARK_AS_VOID'
,p_source_type=>'NONE'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_HTML_EXPRESSION'
,p_heading=>'Mark as Void'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>200
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'html_expression', '<span class="fa &ICON." > </span>')).to_clob
,p_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:RR,3:P3_PORT_ID,P3_TRANSACTION_ID:&PORT_ID.,&PORT_TRANSACTION_ID.'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_updated_on=>wwv_flow_imp.dz('20260903125540Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593290238817508280)
,p_name=>'PORT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Port Id'
,p_display_sequence=>180
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260902132925Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544642539387590612)
,p_name=>'PORT_TRANSACTION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_TRANSACTION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544643150907590618)
,p_name=>'RECOVERY_METHOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECOVERY_METHOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Recovery Method'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544643277687590619)
,p_name=>'TRANSACTION_AMOUNT_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_AMOUNT_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Transaction Amount LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544643381919590620)
,p_name=>'TRANSACTION_AMOUNT_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_AMOUNT_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Transaction Amount USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112115114Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15544643613806590622)
,p_name=>'TRANSACTION_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Transaction Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593289634472508273)
,p_name=>'TRANSACTION_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Transaction Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593289669342508274)
,p_name=>'TRANSACTION_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Transaction Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593289966333508277)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15593290052121508278)
,p_name=>'UPDATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>170
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260902132330Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(15544642516173590611)
,p_internal_uid=>2741493178057574539
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function(config)',
' {',
' config.defaultGridViewOptions =',
'  {',
'  tooltip:',
'   {',
'   // when the tooltip is integrated with the grid view the content callback',
'   // gets some extra helpful parameters',
'   content: function(callback, model, recordMeta, colMeta, columnDef )',
'    {',
'    var text = null;',
'    if ( columnDef && recordMeta)',
'     {',
'     if ( columnDef.property === "IS_VOID_COMMENTS" )',
'      {',
'      text = model.getValue( recordMeta.record, "IS_VOID_COMMENTS" );',
'      }',
'     else if ( columnDef.property === "TRANSACTION_TYPE" )',
'      {',
'      text = model.getValue( recordMeta.record, "TRANSACTION_TYPE" );',
'      }',
'      if ( columnDef.property === "TRANSACTION_COMMENTS" )',
'      {',
'      text = model.getValue( recordMeta.record, "TRANSACTION_COMMENTS" );',
'      }',
'     }',
'    return text;',
'    }',
'   }',
'  };',
'      var $ = apex.jQuery,',
'        toolbarData = $.apex.interactiveGrid.copyDefaultToolbar(),',
'        toolbarGroup = toolbarData.toolbarFind("actions3");',
'',
'    toolbarGroup.controls.push({',
'        type: "BUTTON",',
'        action: "show-download-dialog",',
'        icon: "fa fa-download-alt",',
'        iconBeforeLabel: true,',
'        label: "Download"',
'    });',
'',
'    config.toolbarData = toolbarData;',
' return config;',
' }',
'',
''))
,p_updated_on=>wwv_flow_imp.dz('20261113100142Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(15599282970667040385)
,p_interactive_grid_id=>wwv_flow_imp.id(15544642516173590611)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261113100142Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(15599283074710040386)
,p_report_id=>wwv_flow_imp.id(15599282970667040385)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(12803151407021029456)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(15593292018356508297)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15593573157857685163)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(15593290238817508280)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599283633538040388)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(15544642539387590612)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599285386634040392)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(15544642814530590614)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599286328072040393)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(15544642913854590615)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>60
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599287176769040395)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(15544643010239590616)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>130
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599288068537040396)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(15544643084831590617)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599288991711040398)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(15544643150907590618)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>170
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599289891685040399)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(15544643277687590619)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>89
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599290755733040400)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(15544643381919590620)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>100
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599292590394040403)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(15544643613806590622)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>146
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599293457043040405)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(15593289634472508273)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>89
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599294366269040406)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(15593289669342508274)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>182
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599295321543040408)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(15593289813678508275)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>252
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599296156886040409)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(15593289922646508276)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>89
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599297093899040410)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(15593289966333508277)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>293.007
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15599298026250040412)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>21
,p_column_id=>wwv_flow_imp.id(15593290052121508278)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>93
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15630263727626031115)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(15593291865516508296)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>65
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15760349913649076218)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>20
,p_column_id=>wwv_flow_imp.id(15630480184286131787)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15760350765961076219)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(15630480298387131788)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15819778904125904758)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>25
,p_column_id=>wwv_flow_imp.id(15630482281950131808)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>250
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15819779789154904764)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>22
,p_column_id=>wwv_flow_imp.id(15630482422403131809)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>121
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15819780638765904766)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>24
,p_column_id=>wwv_flow_imp.id(15630482526874131810)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>180
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15819796573682009218)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>23
,p_column_id=>wwv_flow_imp.id(15630482962723131815)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(15819797479876009220)
,p_view_id=>wwv_flow_imp.id(15599283074710040386)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(15630483081053131816)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>80
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15576157860330965396)
,p_plug_name=>'Transactions'
,p_static_id=>'transactions'
,p_region_template_options=>'#DEFAULT#:is-expanded:t-Region--accent11:t-Region--scrollBody'
,p_plug_template=>2665811232373458102
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P2_PORT_ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260903132243Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15494622010762667889)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_button_name=>'ACTION_CANCEL'
,p_static_id=>'action-cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&P2_PORT_ID.'
,p_created_on=>wwv_flow_imp.dz('20260901132253Z')
,p_updated_on=>wwv_flow_imp.dz('20260910072151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15494622244502667892)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_button_name=>'ACTION_CREATE'
,p_static_id=>'action-create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20260901132253Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095600Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15494622182740667891)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_button_name=>'ACTION_SAVE'
,p_static_id=>'action-save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20260901132253Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095600Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15453286278356662078)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260901132728Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15593292696104508304)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15593292369367508301)
,p_button_name=>'CANCEL_IS_VOID'
,p_static_id=>'cancel-is-void'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20260903074242Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075820Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15453287573473662081)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P2_PORT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261125141503Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(12803159185968081654)
,p_button_id=>wwv_flow_imp.id(15453287573473662081)
,p_action_sequence=>10
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_static_id=>'native-execute-plsql-code'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_return', 'P2_CHECK_IF_CASE_EXISTS_ALREADY',
  'items_to_submit', 'P2_EMPLOYEE_ID,P2_FY_YEAR,P2_OVERPAYMENT_DATE',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'declare',
    '    v_count number;',
    '    l_overpayment_date date;',
    'BEGIN',
    '    l_overpayment_date := to_date(:P2_OVERPAYMENT_DATE, ''MM-DD-YYYY'');',
    '    SELECT COUNT(*) INTO V_COUNT',
    '    FROM PORT',
    '    WHERE EMPLOYEE_ID = :P2_EMPLOYEE_ID',
    '    AND FY_YEAR = :P2_FY_YEAR',
    '    and trunc(overpayment_date, ''MM'') = trunc(l_overpayment_date, ''MM'')   ',
    '    AND IS_VOID_FLAG != ''Y'';',
    '    ',
    '    :P2_CHECK_IF_CASE_EXISTS_ALREADY := V_COUNT;',
    'END;')),
  'show_processing', 'N',
  'suppress_change_event', 'N')).to_clob
,p_stop_execution_on_error=>true
,p_wait_for_result=>true
,p_created_on=>wwv_flow_imp.dz('20261105085009Z')
,p_updated_on=>wwv_flow_imp.dz('20261125141400Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(12803159460747081656)
,p_button_id=>wwv_flow_imp.id(15453287573473662081)
,p_action_sequence=>30
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_static_id=>'native-javascript-code'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if (Number(apex.item("P2_CHECK_IF_CASE_EXISTS_ALREADY").getValue()) > 0) {',
    '    apex.message.confirm(',
    '        "An incident already exists for this employee for the given period. Do you want to create another record?",',
    '        function (confirmed) {',
    '            if (confirmed) {',
    'if (apex.item("P2_SOURCE").getValue() === "GCA") {',
    ' apex.message.confirm("Create this GCA incident? If its initial amount is below USD 1000, it will be automatically written-off and closed.", function(ok) {',
    '  if (ok) { apex.page.submit({request:"CREATE",validate:true}); }',
    ' });',
    '} else { apex.page.submit({request:"CREATE",validate:true}); }',
    '            }',
    '        }',
    '    );',
    '} else {',
    'if (apex.item("P2_SOURCE").getValue() === "GCA") {',
    ' apex.message.confirm("Create this GCA incident? If its initial amount is below USD 1000, it will be automatically written-off and closed.", function(ok) {',
    '  if (ok) { apex.page.submit({request:"CREATE",validate:true}); }',
    ' });',
    '} else { apex.page.submit({request:"CREATE",validate:true}); }',
    '}')))).to_clob
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20261105085009Z')
,p_updated_on=>wwv_flow_imp.dz('20261125140642Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15593292324601508300)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_button_name=>'MARK_INVALID'
,p_static_id=>'mark-invalid'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--danger'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Mark Invalid'
,p_button_position=>'DELETE'
,p_warn_on_unsaved_changes=>null
,p_confirm_message=>'Are you sure you want to mark this incident as invalid?'
,p_confirm_style=>'warning'
,p_button_condition=>':P2_PORT_ID IS NOT NULL AND :P2_PAYROLL_STATUS NOT LIKE ''Closed%'''
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20260903073733Z')
,p_updated_on=>wwv_flow_imp.dz('20261120091315Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15453287165719662081)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_confirm_message=>'Save these changes? If the selected payroll status is Closed, this will close the incident. '
,p_button_condition=>':P2_PORT_ID IS NOT NULL AND :P2_PAYROLL_STATUS NOT LIKE ''Closed%'''
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261120091315Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15593292586094508303)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15593292369367508301)
,p_button_name=>'SUBMIT_INVALID'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit '
,p_button_position=>'CREATE'
,p_confirm_message=>'Are you sure you want to set this PORT incident as Invalid?'
,p_confirm_style=>'warning'
,p_created_on=>wwv_flow_imp.dz('20260903074242Z')
,p_updated_on=>wwv_flow_imp.dz('20260903080232Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15544640208772590588)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_button_name=>'TRANSACTION_CANCEL'
,p_static_id=>'transaction-cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&P2_PORT_ID.'
,p_created_on=>wwv_flow_imp.dz('20260902113844Z')
,p_updated_on=>wwv_flow_imp.dz('20260910072135Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15544640438661590591)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_button_name=>'TRANSACTION_CREATE'
,p_static_id=>'transaction-create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20260902113844Z')
,p_updated_on=>wwv_flow_imp.dz('20260902115143Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15630481833462131803)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_button_name=>'TRANSACTION_SAVE'
,p_static_id=>'transaction-save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20260910071344Z')
,p_updated_on=>wwv_flow_imp.dz('20260910071355Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(12890636409589233852)
,p_branch_name=>'Incident Save'
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15453287165719662081)
,p_branch_sequence=>11
,p_created_on=>wwv_flow_imp.dz('20261113095806Z')
,p_updated_on=>wwv_flow_imp.dz('20261113095806Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15453287988403662081)
,p_branch_name=>'Incident Create'
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15453287573473662081)
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260902101044Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15494625188503667921)
,p_branch_name=>'Action Save'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:RR,:P2_PORT_ID:&P2_PORT_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15494622182740667891)
,p_branch_sequence=>31
,p_created_on=>wwv_flow_imp.dz('20260902095313Z')
,p_updated_on=>wwv_flow_imp.dz('20261113095806Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15544642246030590609)
,p_branch_name=>'Transaction Create'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:RR,:P2_PORT_ID:&P2_PORT_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15544640438661590591)
,p_branch_sequence=>51
,p_created_on=>wwv_flow_imp.dz('20260902125253Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125253Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15576157802672965395)
,p_branch_name=>'Action Create'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:RR,:P2_PORT_ID:&P2_PORT_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15494622244502667892)
,p_branch_sequence=>41
,p_created_on=>wwv_flow_imp.dz('20260902101030Z')
,p_updated_on=>wwv_flow_imp.dz('20261113095806Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15593293749388508315)
,p_branch_name=>'Incident Void'
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15593292586094508303)
,p_branch_sequence=>21
,p_created_on=>wwv_flow_imp.dz('20260903080304Z')
,p_updated_on=>wwv_flow_imp.dz('20261113095806Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15630482165994131807)
,p_branch_name=>'Transaction Save'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:RR,:P2_PORT_ID:&P2_PORT_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15630481833462131803)
,p_branch_sequence=>61
,p_created_on=>wwv_flow_imp.dz('20260910091723Z')
,p_updated_on=>wwv_flow_imp.dz('20260910091723Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15494621220184667881)
,p_name=>'P2_ACTION_CHANNEL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_item_source_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_prompt=>'Action Channel'
,p_source=>'ACTION_CHANNEL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''ACTION_CHANNEL''',
'AND IS_DELETED = ''N''',
'ORDER BY D'))
,p_cSize=>30
,p_cMaxlength=>250
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125117Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15494621334967667882)
,p_name=>'P2_ACTION_COMMENTS'
,p_data_type=>'CLOB'
,p_source_data_type=>'CLOB'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_item_source_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_prompt=>'Action Comments'
,p_source=>'ACTION_COMMENTS'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115708Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15494621370624667883)
,p_name=>'P2_ACTION_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_item_source_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_prompt=>'Action Date'
,p_format_mask=>'MM-DD-YYYY'
,p_source=>'ACTION_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'ITEM',
  'max_item', 'P2_SYSDATE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125117Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15494624030685667909)
,p_name=>'P2_ACTION_EDIT_ID'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_prompt=>'Action Edit Id'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902062554Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15494621521771667884)
,p_name=>'P2_ACTION_TYPE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_item_source_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_prompt=>'Action Type'
,p_source=>'ACTION_TYPE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''ACTION_TYPE''',
'AND IS_DELETED = ''N''',
'ORDER BY D desc'))
,p_cSize=>30
,p_cMaxlength=>250
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260903130950Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453060016269662043)
,p_name=>'P2_AGING'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Aging'
,p_source=>'AGING'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114551Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453060379657662049)
,p_name=>'P2_AGING_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Aging Category'
,p_source=>'AGING_CATEGORY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908110227Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803159349956081655)
,p_name=>'P2_CHECK_IF_CASE_EXISTS_ALREADY'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_prompt=>'Check If Case Exists Already'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261105085008Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453060830635662049)
,p_name=>'P2_COMMENTS'
,p_data_type=>'CLOB'
,p_source_data_type=>'CLOB'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Comments'
,p_source=>'COMMENTS'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cHeight=>4
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14877692370268508689)
,p_name=>'P2_COMPENSATION_ANALYST_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_default=>'SELECT UPPER(:APP_USER) FROM DUAL;'
,p_item_default_type=>'SQL_QUERY'
,p_prompt=>'Compensation Analyst Email'
,p_source=>'COMPENSATION_ANALYST_EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>500
,p_colspan=>3
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831071855Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115030Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453061162014662050)
,p_name=>'P2_COUNTRY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Country'
,p_source=>'COUNTRY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT country d, country r ',
'FROM MD_COUNTRIES',
'where country is not null',
'order by d'))
,p_cSize=>32
,p_cMaxlength=>255
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260910110815Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453061610130662050)
,p_name=>'P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Cross Tax Year Net Amount'
,p_source=>'CROSS_TAX_YEAR_NET_AMOUNT'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115030Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453062023890662051)
,p_name=>'P2_CURRENCY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Currency'
,p_source=>'CURRENCY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14877695218904508717)
,p_name=>'P2_CURRENCY_CODE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'New'
,p_source=>'CURRENCY_CODE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>20
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453062342936662051)
,p_name=>'P2_EMPLOYEE_AGREEMENT_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Employee Agreement Date'
,p_source=>'EMPLOYEE_AGREEMENT_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453062815757662052)
,p_name=>'P2_EMPLOYEE_EMAIL_ADDRESS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Employee Email Address'
,p_source=>'EMPLOYEE_EMAIL_ADDRESS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114647Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453063209425662052)
,p_name=>'P2_EMPLOYEE_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Employee Id'
,p_source=>'EMPLOYEE_ID'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct HCM_PERSON_NUMBER d, HCM_PERSON_NUMBER r',
'from md_Employees EMP ',
'INNER JOIN MD_COUNTRIES CO ON EMP.COUNTRY = CO.COUNTRY_CODE2',
'WHERE CO.country  = :P2_COUNTRY',
'order by to_number(HCM_PERSON_NUMBER)',
''))
,p_lov_cascade_parent_items=>'P2_COUNTRY'
,p_ajax_items_to_submit=>'P2_COUNTRY'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>32
,p_cMaxlength=>100
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260910110815Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453063629397662052)
,p_name=>'P2_EMPLOYEE_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Employee Name'
,p_source=>'EMPLOYEE_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114324Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453064020644662053)
,p_name=>'P2_EMPLOYEE_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Employee Status'
,p_source=>'EMPLOYEE_STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114420Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12851283192429908054)
,p_name=>'P2_ENTITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Entity'
,p_source=>'ENTITY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>250
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261125125908Z')
,p_updated_on=>wwv_flow_imp.dz('20261125125908Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14877695355031508719)
,p_name=>'P2_EX_RATE'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Ex Rate'
,p_source=>'EX_RATE'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453064418977662053)
,p_name=>'P2_FY_YEAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'FY Year'
,p_source=>'FY_YEAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>6
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908110227Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453064738904662053)
,p_name=>'P2_HIRE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Hire Date'
,p_format_mask=>'MM-DD-YYYY'
,p_source=>'HIRE_DATE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114324Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453065214666662054)
,p_name=>'P2_HR_LETTER_SENT_FLAG'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'HR Letter Sent'
,p_source=>'HR_LETTER_SENT_FLAG'
,p_display_as=>'NATIVE_YES_NO'
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115030Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453065628490662054)
,p_name=>'P2_INFORMED_LEGAL_FLAG'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Informed Legal'
,p_source=>'INFORMED_LEGAL_FLAG'
,p_display_as=>'NATIVE_YES_NO'
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115030Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453270417202662059)
,p_name=>'P2_INITIAL_GROSS_AMOUNT_LC'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Initial Gross Amount LC'
,p_source=>'INITIAL_GROSS_AMOUNT_LC'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14877694880126508714)
,p_name=>'P2_INITIAL_GROSS_AMOUNT_USD'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'P2_INITIAL_GROSS_AMOUNT_USD'
,p_source=>'INITIAL_GROSS_AMOUNT_USD'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453065947961662054)
,p_name=>'P2_IS_401K'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Is 401K?'
,p_source=>'IS_401K'
,p_display_as=>'NATIVE_YES_NO'
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115030Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453266436984662055)
,p_name=>'P2_IS_VOID_COMMENTS'
,p_source_data_type=>'CLOB'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15593292369367508301)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Void Comments'
,p_source=>'IS_VOID_COMMENTS'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>8
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260903080216Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453266801249662056)
,p_name=>'P2_IS_VOID_FLAG'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Void Flag'
,p_source=>'IS_VOID_FLAG'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544641560965590602)
,p_name=>'P2_LC_TO_USD_EX_RATE'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_source=>'LC_TO_USD_EX_RATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902124104Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102336Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453267221901662056)
,p_name=>'P2_OVERPAYMENT_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Overpayment Date'
,p_format_mask=>'MM-DD-YYYY'
,p_source=>'OVERPAYMENT_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'ITEM',
  'max_item', 'P2_SYSDATE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261123120916Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453267635998662057)
,p_name=>'P2_OVERPAYMENT_TYPE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Overpayment Type'
,p_source=>'OVERPAYMENT_TYPE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''OVERPAYMENT_TYPE''',
'AND IS_DELETED = ''N''',
'ORDER BY D'))
,p_cSize=>60
,p_cMaxlength=>500
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908110227Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453268008871662057)
,p_name=>'P2_PAYROLL_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Payroll Status'
,p_source=>'PAYROLL_STATUS'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''PAYROLL_STATUS''',
'AND IS_DELETED = ''N''',
'ORDER BY D desc'))
,p_cSize=>32
,p_cMaxlength=>100
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261006163112Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453268346609662057)
,p_name=>'P2_PERSONAL_EMAIL_ADDRESS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Personal Email Address'
,p_source=>'PERSONAL_EMAIL_ADDRESS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114727Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15494621002693667879)
,p_name=>'P2_PORT_ACTION_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_item_source_plug_id=>wwv_flow_imp.id(15494620749677667877)
,p_source=>'PORT_ACTION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260903081348Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453059544187662036)
,p_name=>'P2_PORT_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'PORT ID'
,p_source=>'PORT_ID'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P2_PORT_ID'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260922102036Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15576159940390965417)
,p_name=>'P2_PORT_TRANSACTION_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_source=>'PORT_TRANSACTION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910122553Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544638727710590573)
,p_name=>'P2_RECOVERY_METHOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_prompt=>'Recovery Method'
,p_source=>'RECOVERY_METHOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''RECOVERY_METHOD''',
'AND IS_DELETED = ''N''',
'ORDER BY D'))
,p_cSize=>30
,p_cMaxlength=>250
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_TRANSACTION_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910122122Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453268762466662058)
,p_name=>'P2_REGION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Region'
,p_source=>'REGION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>250
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114610Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544639017982590576)
,p_name=>'P2_REMAINING_GROSS_AMOUNT_LC'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_prompt=>'Remaining Gross Amount Lc'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453269235827662058)
,p_name=>'P2_REPORT_REFERENCE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Report Reference'
,p_source=>'REPORT_REFERENCE'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>1000
,p_cHeight=>4
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261118081858Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453269554846662059)
,p_name=>'P2_SOURCE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Source'
,p_source=>'SOURCE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''SOURCE''',
'AND IS_DELETED = ''N''',
'ORDER BY D'))
,p_cSize=>32
,p_cMaxlength=>250
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260908114551Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14877693105258508696)
,p_name=>'P2_SYSDATE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_prompt=>'Sysdate'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831095724Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453269973004662059)
,p_name=>'P2_TERMINATION_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_item_source_plug_id=>wwv_flow_imp.id(15453059257954662035)
,p_prompt=>'Termination Date'
,p_format_mask=>'MM-DD-YYYY'
,p_source=>'TERMINATION_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260901132728Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544638800311590574)
,p_name=>'P2_TRANSACTION_AMOUNT_LC'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_prompt=>'Transaction Amount LC'
,p_source=>'TRANSACTION_AMOUNT_LC'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910122122Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544638871945590575)
,p_name=>'P2_TRANSACTION_AMOUNT_USD'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_prompt=>'TRANSACTION_AMOUNT_USD'
,p_source=>'TRANSACTION_AMOUNT_USD'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544639044172590577)
,p_name=>'P2_TRANSACTION_COMMENTS'
,p_data_type=>'CLOB'
,p_source_data_type=>'CLOB'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_prompt=>'Transaction Comments'
,p_source=>'TRANSACTION_COMMENTS'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260908115732Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544639224722590578)
,p_name=>'P2_TRANSACTION_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_prompt=>'Transaction Date'
,p_format_mask=>'MM-DD-YYYY'
,p_source=>'TRANSACTION_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P2_PORT_TRANSACTION_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'ITEM',
  'max_item', 'P2_SYSDATE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910122122Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15630479959943131785)
,p_name=>'P2_TRANSACTION_EDIT_ID'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(14877693021698508695)
,p_prompt=>'Transaction Edit Id'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260908120201Z')
,p_updated_on=>wwv_flow_imp.dz('20261112113546Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15544639263675590579)
,p_name=>'P2_TRANSACTION_TYPE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_item_source_plug_id=>wwv_flow_imp.id(15576157955055965397)
,p_prompt=>'Transaction Type'
,p_source=>'TRANSACTION_TYPE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT PARAMETER D, PARAMETER R ',
'    FROM PORT_LOVS',
'    WHERE LOV_TYPE = ''TRANSACTION_TYPE''',
'    AND IS_DELETED = ''N''',
'minus',
'    select distinct transaction_type, transaction_type from port_transaction where port_id=:P2_PORT_ID and is_void =''N'' ',
'    and transaction_type like ''%write off%''',
'    ORDER BY D',
'',
''))
,p_lov_cascade_parent_items=>'P2_PORT_ID'
,p_ajax_items_to_submit=>'P2_PORT_ID'
,p_ajax_optimize_refresh=>'N'
,p_cSize=>30
,p_cMaxlength=>200
,p_read_only_when=>'P2_PORT_TRANSACTION_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910124340Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15544642127755590607)
,p_validation_name=>'Action Channel cannot be empty'
,p_static_id=>'action-channel-cannot-be-empty'
,p_validation_sequence=>50
,p_validation=>'P2_ACTION_CHANNEL'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Action Channel cannot be empty'
,p_when_button_pressed=>wwv_flow_imp.id(15494622244502667892)
,p_associated_item=>wwv_flow_imp.id(15494621220184667881)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260902125117Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125117Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15544641980015590606)
,p_validation_name=>'Action Date is required'
,p_static_id=>'action-date-is-required'
,p_validation_sequence=>40
,p_validation=>'P2_ACTION_DATE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Action Date cannot be empty'
,p_when_button_pressed=>wwv_flow_imp.id(15494622244502667892)
,p_associated_item=>wwv_flow_imp.id(15494621370624667883)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260902125117Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125117Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15544641897168590605)
,p_validation_name=>'Action Type is required'
,p_static_id=>'action-type-is-required'
,p_validation_sequence=>30
,p_validation=>'P2_ACTION_TYPE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Action Type cannot be empty'
,p_when_button_pressed=>wwv_flow_imp.id(15494622244502667892)
,p_associated_item=>wwv_flow_imp.id(15494621521771667884)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260902125117Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125117Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(14877694345470508709)
,p_validation_name=>'Initial Gross Amount should be negative'
,p_static_id=>'new'
,p_validation_sequence=>10
,p_validation=>':P2_INITIAL_GROSS_AMOUNT_LC > 0'
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'Initial Gross Amount LC should be positive'
,p_associated_item=>wwv_flow_imp.id(15453270417202662059)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260901055733Z')
,p_updated_on=>wwv_flow_imp.dz('20260903110828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15593293492572508312)
,p_validation_name=>'Transaction Amount LC is required'
,p_static_id=>'transaction-amount-lc-is-required'
,p_validation_sequence=>90
,p_validation=>'P2_TRANSACTION_AMOUNT_LC'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'#LABEL# must have some value.'
,p_when_button_pressed=>wwv_flow_imp.id(15544640438661590591)
,p_associated_item=>wwv_flow_imp.id(15544638800311590574)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260903075611Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075611Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(12803511395414342895)
,p_validation_name=>'Transaction Amount LC is required'
,p_static_id=>'transaction-amount-lc-is-required_1'
,p_validation_sequence=>100
,p_validation=>'P2_TRANSACTION_AMOUNT_LC'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'#LABEL# must have some value.'
,p_when_button_pressed=>wwv_flow_imp.id(15630481833462131803)
,p_associated_item=>wwv_flow_imp.id(15544638800311590574)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261123113741Z')
,p_updated_on=>wwv_flow_imp.dz('20261123113741Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(12851284159026908064)
,p_validation_name=>'Transaction Amount should not be equal to 0'
,p_static_id=>'transaction-amount-should-not-be-equal-to-0'
,p_validation_sequence=>110
,p_validation=>'P2_TRANSACTION_AMOUNT_LC'
,p_validation2=>'0'
,p_validation_type=>'ITEM_IN_VALIDATION_NOT_EQ_STRING2'
,p_error_message=>'#LABEL# should not be 0'
,p_when_button_pressed=>wwv_flow_imp.id(15630481833462131803)
,p_associated_item=>wwv_flow_imp.id(15544638800311590574)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261126090055Z')
,p_updated_on=>wwv_flow_imp.dz('20261126090055Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(12851284276993908065)
,p_validation_name=>'Transaction Amount should not be equal to 0'
,p_static_id=>'transaction-amount-should-not-be-equal-to-0_1'
,p_validation_sequence=>120
,p_validation=>'P2_TRANSACTION_AMOUNT_LC'
,p_validation2=>'0'
,p_validation_type=>'ITEM_IN_VALIDATION_NOT_EQ_STRING2'
,p_error_message=>'#LABEL# should not be 0'
,p_when_button_pressed=>wwv_flow_imp.id(15544640438661590591)
,p_associated_item=>wwv_flow_imp.id(15544638800311590574)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261126090055Z')
,p_updated_on=>wwv_flow_imp.dz('20261126090055Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15593293327696508310)
,p_validation_name=>'Transaction Date is required'
,p_static_id=>'transaction-date-is-required'
,p_validation_sequence=>70
,p_validation=>'P2_TRANSACTION_DATE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'#LABEL# must have some value.'
,p_when_button_pressed=>wwv_flow_imp.id(15544640438661590591)
,p_associated_item=>wwv_flow_imp.id(15544639224722590578)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260903075611Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075611Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15593293345562508311)
,p_validation_name=>'Transaction Recovery Method is required'
,p_static_id=>'transaction-recovery-method-is-required'
,p_validation_sequence=>80
,p_validation=>'P2_RECOVERY_METHOD'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'#LABEL# must have some value.'
,p_when_button_pressed=>wwv_flow_imp.id(15544640438661590591)
,p_associated_item=>wwv_flow_imp.id(15544638727710590573)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260903075611Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075611Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(15593293203794508309)
,p_validation_name=>'Transaction Type is required'
,p_static_id=>'transaction-type-is-required'
,p_validation_sequence=>60
,p_validation=>'P2_TRANSACTION_TYPE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'#LABEL# must have some value.'
,p_when_button_pressed=>wwv_flow_imp.id(15544640438661590591)
,p_associated_item=>wwv_flow_imp.id(15544639263675590579)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260903075611Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075611Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(14877694502302508710)
,p_validation_name=>'Valid Personal Email Address'
,p_static_id=>'valid-personal-email-address'
,p_validation_sequence=>20
,p_validation=>'regexp_like(:P2_PERSONAL_EMAIL_ADDRESS, ''^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'' )'
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'Please enter a valid email address.'
,p_associated_item=>wwv_flow_imp.id(15453268346609662057)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20260901061054Z')
,p_updated_on=>wwv_flow_imp.dz('20260901061054Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877694177168508707)
,p_name=>'Change of Aging'
,p_static_id=>'change-of-aging'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_AGING'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831122050Z')
,p_updated_on=>wwv_flow_imp.dz('20260831122727Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877694277908508708)
,p_event_id=>wwv_flow_imp.id(14877694177168508707)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Set Aging category'
,p_static_id=>'set-aging-category'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_AGING_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_AGING',
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    'V_AGE NUMBER := :P2_AGING;',
    'V_AGING_CATEGORY VARCHAR2(50);',
    'BEGIN',
    '    select case',
    '         when to_number(V_AGE) between 0 and 60 then ''0-60''',
    '         when to_number(V_AGE) between 61 and 90 then ''61-90''',
    '         when to_number(V_AGE) > 90 then ''90+''',
    '       end INTO V_AGING_CATEGORY',
    '    from dual;',
    '    RETURN V_AGING_CATEGORY;',
    'END;')),
  'suppress_change_event', 'N',
  'type', 'FUNCTION_BODY')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831122050Z')
,p_updated_on=>wwv_flow_imp.dz('20260831122727Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877693330876508698)
,p_name=>'Change of Country'
,p_static_id=>'change-of-country'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_COUNTRY'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831103928Z')
,p_updated_on=>wwv_flow_imp.dz('20261104094931Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15593294007094508317)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_name=>'Hide IS 401K'
,p_static_id=>'hide-is-401k'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_IS_401K'
,p_client_condition_type=>'NOT_EQUALS'
,p_client_condition_element=>'P2_COUNTRY'
,p_client_condition_expression=>'US'
,p_created_on=>wwv_flow_imp.dz('20260903100443Z')
,p_updated_on=>wwv_flow_imp.dz('20261104094930Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15593294063050508318)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_execute_on_page_init=>'N'
,p_name=>'Hide P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_static_id=>'hide-p2-cross-tax-year-net-amount'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_client_condition_type=>'NOT_EQUALS'
,p_client_condition_element=>'P2_COUNTRY'
,p_client_condition_expression=>'US'
,p_created_on=>wwv_flow_imp.dz('20260903100443Z')
,p_updated_on=>wwv_flow_imp.dz('20260903101308Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877693961284508705)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_name=>'Set Currency'
,p_static_id=>'set-currency'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CURRENCY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_COUNTRY',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT  distinct currency_name',
    'FROM MD_cOUNTRIES ',
    'where country = :P2_COUNTRY')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831115255Z')
,p_updated_on=>wwv_flow_imp.dz('20261104094930Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877695258752508718)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Set Currency Code'
,p_static_id=>'set-currency-code'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CURRENCY_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_COUNTRY',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT  distinct currency_code3',
    'FROM MD_cOUNTRIES ',
    'where country = :P2_COUNTRY')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261104094930Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877693368315508699)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Set Region'
,p_static_id=>'set-region'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_COUNTRY',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT  distinct region d',
    'FROM MD_cOUNTRIES ',
    'where country = :P2_COUNTRY')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831103928Z')
,p_updated_on=>wwv_flow_imp.dz('20260831104039Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15593294432951508321)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>80
,p_execute_on_page_init=>'N'
,p_name=>'Show IS 401K'
,p_static_id=>'show-is-401k'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_IS_401K'
,p_client_condition_type=>'EQUALS'
,p_client_condition_element=>'P2_COUNTRY'
,p_client_condition_expression=>'US'
,p_created_on=>wwv_flow_imp.dz('20260903100443Z')
,p_updated_on=>wwv_flow_imp.dz('20261104094931Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15593294518520508322)
,p_event_id=>wwv_flow_imp.id(14877693330876508698)
,p_event_result=>'TRUE'
,p_action_sequence=>70
,p_execute_on_page_init=>'N'
,p_name=>'Show P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_static_id=>'show-p2-cross-tax-year-net-amount'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_client_condition_type=>'EQUALS'
,p_client_condition_element=>'P2_COUNTRY'
,p_client_condition_expression=>'US'
,p_created_on=>wwv_flow_imp.dz('20260903100443Z')
,p_updated_on=>wwv_flow_imp.dz('20261104094931Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877695591741508721)
,p_name=>'Change of Currency code'
,p_static_id=>'change-of-currency-code'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_CURRENCY_CODE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15494620352541667873)
,p_event_id=>wwv_flow_imp.id(14877695591741508721)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Set Exchange Rate'
,p_static_id=>'set-exchange-rate'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_EX_RATE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_CURRENCY_CODE,P2_OVERPAYMENT_DATE',
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    'V_RATE NUMBER;',
    '',
    'BEGIN',
    '    IF :P2_OVERPAYMENT_DATE IS NOT NULL THEN',
    '        SELECT EX_RATE INTO V_RATE FROM MD_EXCHANGE_RATES WHERE CURRENCY_CODE3= :P2_CURRENCY_CODE AND ',
    '        :P2_OVERPAYMENT_DATE BETWEEN DATE_START AND DATE_STOP;',
    '    ELSE    ',
    '        raise_application_error(-20006, ''Please enter overpayment date'');',
    '    END IF;',
    '    RETURN  V_RATE;',
    'EXCEPTION when NO_DATA_FOUND THEN',
    '    raise_application_error(-20006, ''Exchange rate is not available for this country!'');',
    'END;')),
  'suppress_change_event', 'N',
  'type', 'FUNCTION_BODY')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261113102418Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15494620456420667874)
,p_event_id=>wwv_flow_imp.id(14877695591741508721)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_name=>'Set P2_INITIAL_GROSS_AMOUNT_USD'
,p_static_id=>'set-p2-initial-gross-amount-usd_1'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_INITIAL_GROSS_AMOUNT_USD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EX_RATE,P2_INITIAL_GROSS_AMOUNT_LC',
  'plsql_expression', 'nvl(:P2_INITIAL_GROSS_AMOUNT_LC,0) / nullif(:P2_EX_RATE,0) ',
  'suppress_change_event', 'N',
  'type', 'PLSQL_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15630481426160131799)
,p_name=>'Change of edited transaction id'
,p_static_id=>'change-of-edited-transaction-id'
,p_event_sequence=>140
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'a.transaction_edit'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20260910070906Z')
,p_updated_on=>wwv_flow_imp.dz('20261126103526Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630481671969131802)
,p_event_id=>wwv_flow_imp.id(15630481426160131799)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Fetch transaction details'
,p_static_id=>'fetch-transaction-details'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_return', 'P2_PORT_TRANSACTION_ID,P2_RECOVERY_METHOD,P2_TRANSACTION_AMOUNT_LC,P2_TRANSACTION_AMOUNT_USD,P2_TRANSACTION_DATE,P2_TRANSACTION_TYPE,P2_TRANSACTION_COMMENTS',
  'items_to_submit', 'P2_TRANSACTION_EDIT_ID,P2_PORT_ID',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT PORT_TRANSACTION_ID, RECOVERY_METHOD, TRANSACTION_AMOUNT_LC, transaction_amount_usd,  TRANSACTION_DATE, TRANSACTION_TYPE, TRANSACTION_COMMENTS',
    'INTO',
    ':P2_PORT_TRANSACTION_ID, :P2_RECOVERY_METHOD, :P2_TRANSACTION_AMOUNT_LC, :P2_TRANSACTION_AMOUNT_USD, :P2_TRANSACTION_DATE, :P2_TRANSACTION_TYPE, :P2_TRANSACTION_COMMENTS',
    'FROM PORT_TRANSACTION ',
    'WHERE PORT_TRANSACTION_ID = :P2_TRANSACTION_EDIT_ID',
    'and port_id = :P2_PORT_ID;')),
  'show_processing', 'N',
  'suppress_change_event', 'N')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260910070906Z')
,p_updated_on=>wwv_flow_imp.dz('20261126103526Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630481876197131804)
,p_event_id=>wwv_flow_imp.id(15630481426160131799)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_name=>'Hide create transaction'
,p_static_id=>'hide-create-transaction'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15544640438661590591)
,p_client_condition_type=>'NOT_NULL'
,p_client_condition_element=>'P2_PORT_TRANSACTION_ID'
,p_created_on=>wwv_flow_imp.dz('20260910072033Z')
,p_updated_on=>wwv_flow_imp.dz('20260910121828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15819819559982129681)
,p_event_id=>wwv_flow_imp.id(15630481426160131799)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_DISABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_TRANSACTION_TYPE,P2_RECOVERY_METHOD,P2_TRANSACTION_DATE'
,p_created_on=>wwv_flow_imp.dz('20260910121828Z')
,p_updated_on=>wwv_flow_imp.dz('20260910122553Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630481618690131801)
,p_event_id=>wwv_flow_imp.id(15630481426160131799)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Set transaction id'
,p_static_id=>'set-transaction-id'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_TRANSACTION_EDIT_ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_expression', 'this.triggeringElement.id',
  'suppress_change_event', 'N',
  'type', 'JAVASCRIPT_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260910070906Z')
,p_updated_on=>wwv_flow_imp.dz('20260910070906Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630481971445131805)
,p_event_id=>wwv_flow_imp.id(15630481426160131799)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'Y'
,p_name=>'Show save transaction'
,p_static_id=>'show-save-transaction'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15630481833462131803)
,p_client_condition_type=>'NOT_NULL'
,p_client_condition_element=>'P2_PORT_TRANSACTION_ID'
,p_created_on=>wwv_flow_imp.dz('20260910072033Z')
,p_updated_on=>wwv_flow_imp.dz('20260910121828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877693527114508700)
,p_name=>'Change of Employee id'
,p_static_id=>'change-of-employee-id'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_EMPLOYEE_ID'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831105513Z')
,p_updated_on=>wwv_flow_imp.dz('20261125133237Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12851283607516908058)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_execute_on_page_init=>'N'
,p_name=>'Clear Termination date for non Terminated emp'
,p_static_id=>'clear-termination-date-for-non-terminated-emp'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_TERMINATION_DATE'
,p_server_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_server_condition_expr1=>'P2_EMPLOYEE_STATUS'
,p_server_condition_expr2=>'Terminated'
,p_created_on=>wwv_flow_imp.dz('20261125133237Z')
,p_updated_on=>wwv_flow_imp.dz('20261125133237Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12851283659973908059)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>70
,p_execute_on_page_init=>'N'
,p_name=>'disable termination date for non Terminated emp'
,p_static_id=>'disable-termination-date-for-non-terminated-emp'
,p_action=>'NATIVE_DISABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_TERMINATION_DATE'
,p_server_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_server_condition_expr1=>'P2_EMPLOYEE_STATUS'
,p_server_condition_expr2=>'Terminated'
,p_created_on=>wwv_flow_imp.dz('20261125133237Z')
,p_updated_on=>wwv_flow_imp.dz('20261125133237Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12851283785722908060)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>80
,p_execute_on_page_init=>'N'
,p_name=>'enable termination date for Terminated emp'
,p_static_id=>'enable-termination-date-for-terminated-emp'
,p_action=>'NATIVE_ENABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_TERMINATION_DATE'
,p_server_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_server_condition_expr1=>'P2_EMPLOYEE_STATUS'
,p_server_condition_expr2=>'Terminated'
,p_created_on=>wwv_flow_imp.dz('20261125133237Z')
,p_updated_on=>wwv_flow_imp.dz('20261125133237Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877693883602508704)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_name=>'Set Employee Email Address'
,p_static_id=>'set-employee-email-address'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_EMPLOYEE_EMAIL_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EMPLOYEE_ID',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select EMP_EMAIL_ADDRESS',
    'from md_Employees',
    'WHERE HCM_PERSON_NUMBER = :P2_EMPLOYEE_ID')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831114025Z')
,p_updated_on=>wwv_flow_imp.dz('20260831114025Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877693597693508701)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Set Employee Name'
,p_static_id=>'set-employee-name'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_EMPLOYEE_NAME'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EMPLOYEE_ID',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select distinct EMP_FIRST_NAME|| '' '' ||EMP_LAST_NAME ',
    'from md_Employees',
    'WHERE HCM_PERSON_NUMBER = :P2_EMPLOYEE_ID')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831105513Z')
,p_updated_on=>wwv_flow_imp.dz('20260831111404Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877693698514508702)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Set Employee Status'
,p_static_id=>'set-employee-status'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_EMPLOYEE_STATUS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EMPLOYEE_ID',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select CASE WHEN IS_ACTIVE = ''Y'' THEN ''Active'' else ''Terminated'' end',
    'from md_Employees',
    'WHERE HCM_PERSON_NUMBER = :P2_EMPLOYEE_ID')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831110724Z')
,p_updated_on=>wwv_flow_imp.dz('20260831111539Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12851283057602908053)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_name=>'Set entity'
,p_static_id=>'set-entity'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_ENTITY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EMPLOYEE_ID',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select LEGAL_ENTITY_NAME',
    'from md_Employees',
    'WHERE HCM_PERSON_NUMBER = :P2_EMPLOYEE_ID')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261125125908Z')
,p_updated_on=>wwv_flow_imp.dz('20261125125908Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877693828434508703)
,p_event_id=>wwv_flow_imp.id(14877693527114508700)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_name=>'Set Hire Date'
,p_static_id=>'set-hire-date'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_HIRE_DATE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EMPLOYEE_ID',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select to_char(hire_date, ''MM-DD-YYYY'')',
    'from md_Employees',
    'WHERE HCM_PERSON_NUMBER = :P2_EMPLOYEE_ID')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831110952Z')
,p_updated_on=>wwv_flow_imp.dz('20260831112217Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877694938120508715)
,p_name=>'Change of initial Gross Amount LC'
,p_static_id=>'change-of-initial-gross-amount-lc'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_INITIAL_GROSS_AMOUNT_LC'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877695046592508716)
,p_event_id=>wwv_flow_imp.id(14877694938120508715)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Set P2_INITIAL_GROSS_AMOUNT_USD'
,p_static_id=>'set-p2-initial-gross-amount-usd'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_INITIAL_GROSS_AMOUNT_USD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EX_RATE,P2_INITIAL_GROSS_AMOUNT_LC',
  'plsql_expression', 'nvl(:P2_INITIAL_GROSS_AMOUNT_LC,0) / nullif(:P2_EX_RATE,0) ',
  'suppress_change_event', 'N',
  'type', 'PLSQL_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260901122503Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877692447804508690)
,p_name=>'Change of Overpayment_date'
,p_static_id=>'change-of-overpayment-date'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_OVERPAYMENT_DATE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831084118Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877692863354508694)
,p_event_id=>wwv_flow_imp.id(14877692447804508690)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Set Aging'
,p_static_id=>'set-aging'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_AGING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_OVERPAYMENT_DATE',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select ROUND(TO_DATE(SYSDATE,''MM/DD/YYYY'') - to_date(:P2_OVERPAYMENT_DATE, ''MM/DD/YYYY''),0)',
    'from dual')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831093930Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803158996313081652)
,p_event_id=>wwv_flow_imp.id(14877692447804508690)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_name=>'Set Exchange rate'
,p_static_id=>'set-exchange-rate'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_EX_RATE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_CURRENCY_CODE,P2_OVERPAYMENT_DATE',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT EX_RATE FROM MD_EXCHANGE_RATES WHERE CURRENCY_CODE3= :P2_CURRENCY_CODE AND ',
    '        :P2_OVERPAYMENT_DATE BETWEEN DATE_START AND DATE_STOP;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_server_condition_type=>'ITEM_IS_NOT_NULL'
,p_server_condition_expr1=>'P2_COUNTRY'
,p_created_on=>wwv_flow_imp.dz('20261105074305Z')
,p_updated_on=>wwv_flow_imp.dz('20261123093755Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803159091352081653)
,p_event_id=>wwv_flow_imp.id(14877692447804508690)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_name=>'Set P2_INITIAL_GROSS_AMOUNT_USD'
,p_static_id=>'set-p2-initial-gross-amount-usd_1_1'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_INITIAL_GROSS_AMOUNT_USD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_EX_RATE,P2_INITIAL_GROSS_AMOUNT_LC',
  'plsql_expression', 'nvl(:P2_INITIAL_GROSS_AMOUNT_LC,0) / nullif(:P2_EX_RATE,0) ',
  'suppress_change_event', 'N',
  'type', 'PLSQL_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_server_condition_type=>'EXPRESSION'
,p_server_condition_expr1=>':P2_INITIAL_GROSS_AMOUNT_LC is not null and :P2_COUNTRY is not null'
,p_server_condition_expr2=>'PLSQL'
,p_created_on=>wwv_flow_imp.dz('20261105074305Z')
,p_updated_on=>wwv_flow_imp.dz('20261126102603Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877692614072508691)
,p_event_id=>wwv_flow_imp.id(14877692447804508690)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Set Year'
,p_static_id=>'set-year'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_FY_YEAR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_OVERPAYMENT_DATE',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select ''FY'' || to_char(to_date(:P2_OVERPAYMENT_DATE, ''MM-DD-YYYY''), ''YY'')',
    'from dual')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831084118Z')
,p_updated_on=>wwv_flow_imp.dz('20260831113723Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15544641343082590600)
,p_name=>'Change of transaction amount LC'
,p_static_id=>'change-of-transaction-amount-lc'
,p_event_sequence=>110
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_TRANSACTION_AMOUNT_LC'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260902124105Z')
,p_updated_on=>wwv_flow_imp.dz('20261126103526Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15544641443674590601)
,p_event_id=>wwv_flow_imp.id(15544641343082590600)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'set Transaction Amount USD'
,p_static_id=>'set-transaction-amount-usd'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_TRANSACTION_AMOUNT_USD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P2_TRANSACTION_AMOUNT_LC,P2_LC_TO_USD_EX_RATE',
  'plsql_expression', ' NVL(:P2_TRANSACTION_AMOUNT_LC,0) / nullif(:P2_LC_TO_USD_EX_RATE,0) ',
  'suppress_change_event', 'N',
  'type', 'PLSQL_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260902124105Z')
,p_updated_on=>wwv_flow_imp.dz('20261126103006Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15593293554608508313)
,p_name=>'Click Mark as Invalid'
,p_static_id=>'click-mark-as-invalid'
,p_event_sequence=>130
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(15593292324601508300)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20260903075749Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075749Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15593293654638508314)
,p_event_id=>wwv_flow_imp.id(15593293554608508313)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Open Region'
,p_static_id=>'open-region'
,p_action=>'NATIVE_OPEN_REGION'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15593292369367508301)
,p_created_on=>wwv_flow_imp.dz('20260903075749Z')
,p_updated_on=>wwv_flow_imp.dz('20260903075749Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15494625260583667922)
,p_name=>'Hide/ Show action buttons'
,p_static_id=>'hide-show-action-buttons'
,p_event_sequence=>90
,p_condition_element=>'P2_PORT_ACTION_ID'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_created_on=>wwv_flow_imp.dz('20260902095848Z')
,p_updated_on=>wwv_flow_imp.dz('20260902125327Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15576155889839965376)
,p_event_id=>wwv_flow_imp.id(15494625260583667922)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_name=>'Hide create'
,p_static_id=>'hide-create'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15494622244502667892)
,p_created_on=>wwv_flow_imp.dz('20260902095848Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095848Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15576155690382965374)
,p_event_id=>wwv_flow_imp.id(15494625260583667922)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_name=>'Hide save'
,p_static_id=>'hide-save'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15494622182740667891)
,p_created_on=>wwv_flow_imp.dz('20260902095848Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095848Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15576155602624965373)
,p_event_id=>wwv_flow_imp.id(15494625260583667922)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_name=>'Show create'
,p_static_id=>'show-create'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15494622244502667892)
,p_created_on=>wwv_flow_imp.dz('20260902095848Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095848Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15576155991166965377)
,p_event_id=>wwv_flow_imp.id(15494625260583667922)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_name=>'Show save'
,p_static_id=>'showsave'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15494622182740667891)
,p_created_on=>wwv_flow_imp.dz('20260902095848Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095852Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15544640637951590592)
,p_name=>'Hide/ Show transaction buttons'
,p_static_id=>'hide-show-transaction-buttons'
,p_event_sequence=>100
,p_condition_element=>'P2_PORT_TRANSACTION_ID'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_created_on=>wwv_flow_imp.dz('20260902123702Z')
,p_updated_on=>wwv_flow_imp.dz('20260910110815Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15544640757884590594)
,p_event_id=>wwv_flow_imp.id(15544640637951590592)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_name=>'Hide create'
,p_static_id=>'hide-create'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15544640438661590591)
,p_created_on=>wwv_flow_imp.dz('20260902123702Z')
,p_updated_on=>wwv_flow_imp.dz('20260902123702Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630482824370131813)
,p_event_id=>wwv_flow_imp.id(15544640637951590592)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_name=>'Hide save'
,p_static_id=>'hide-save_1'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15630481833462131803)
,p_created_on=>wwv_flow_imp.dz('20260910110815Z')
,p_updated_on=>wwv_flow_imp.dz('20260910110815Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15544640668389590593)
,p_event_id=>wwv_flow_imp.id(15544640637951590592)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_name=>'Show create'
,p_static_id=>'show-create'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15544640438661590591)
,p_created_on=>wwv_flow_imp.dz('20260902123702Z')
,p_updated_on=>wwv_flow_imp.dz('20260902123702Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630482897908131814)
,p_event_id=>wwv_flow_imp.id(15544640637951590592)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_name=>'Show save'
,p_static_id=>'showsave_1'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15630481833462131803)
,p_created_on=>wwv_flow_imp.dz('20260910110815Z')
,p_updated_on=>wwv_flow_imp.dz('20260910110815Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(14877692660401508692)
,p_name=>'On page load'
,p_static_id=>'new'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_created_on=>wwv_flow_imp.dz('20260831090136Z')
,p_updated_on=>wwv_flow_imp.dz('20260908110509Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630479520413131780)
,p_event_id=>wwv_flow_imp.id(14877692660401508692)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_name=>'Hide IS 401K'
,p_static_id=>'hide-is-401k'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_IS_401K'
,p_server_condition_type=>'EXPRESSION'
,p_server_condition_expr1=>':P2_COUNTRY IS NULL OR :P2_COUNTRY!= ''US'''
,p_server_condition_expr2=>'PLSQL'
,p_created_on=>wwv_flow_imp.dz('20260903101014Z')
,p_updated_on=>wwv_flow_imp.dz('20260903101014Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630479545335131781)
,p_event_id=>wwv_flow_imp.id(14877692660401508692)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_name=>'Hide P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_static_id=>'hide-p2-cross-tax-year-net-amount'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_server_condition_type=>'EXPRESSION'
,p_server_condition_expr1=>':P2_COUNTRY IS NULL OR :P2_COUNTRY!= ''US'''
,p_server_condition_expr2=>'PLSQL'
,p_created_on=>wwv_flow_imp.dz('20260903101014Z')
,p_updated_on=>wwv_flow_imp.dz('20260903101014Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(14877694058030508706)
,p_event_id=>wwv_flow_imp.id(14877692660401508692)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_name=>'uneditable'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'apex.jQuery(''#P2_FY_YEAR'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_AGING'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_AGING_CATEGORY'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_REGION'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_EMPLOYEE_NAME'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_EMPLOYEE_STATUS'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_HIRE_DATE'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_EMPLOYEE_EMAIL_ADDRESS'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_COMPENSATION_ANALYST_EMAIL'').prop(''readonly'', true);',
    'apex.jQuery(''#P2_CURRENCY'').prop(''readonly'', true);',
    '',
    'apex.jQuery(''#P2_TRANSACTION_AMOUNT_USD'').prop(''readonly'', true);',
    '',
    'if ($v(''P2_PORT_ID'')) {',
    '  $(''#P2_INITIAL_GROSS_AMOUNT_LC'').prop(''readonly'', true);',
    '}')))).to_clob
,p_da_action_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Disable P2_FY_YEAR,P2_AGING,P2_AGING_CATEGORY,P2_REGION,P2_EMPLOYEE_NAME,P2_EMPLOYEE_STATUS ',
'P2_HIRE_DATE, P2_EMPLOYEE_EMAIL_ADDRESS, P2_COMPENSATION_ANALYST_EMAIL, P2_CURRENCY'))
,p_created_on=>wwv_flow_imp.dz('20260831120928Z')
,p_updated_on=>wwv_flow_imp.dz('20260908110509Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630479715281131782)
,p_event_id=>wwv_flow_imp.id(14877692660401508692)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_name=>'Show IS 401K'
,p_static_id=>'show-is-401k'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_IS_401K'
,p_server_condition_type=>'EXPRESSION'
,p_server_condition_expr1=>':P2_COUNTRY= ''US'''
,p_server_condition_expr2=>'PLSQL'
,p_created_on=>wwv_flow_imp.dz('20260903101014Z')
,p_updated_on=>wwv_flow_imp.dz('20260903101014Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15630479802778131783)
,p_event_id=>wwv_flow_imp.id(14877692660401508692)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_name=>'Show P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_static_id=>'show-p2-cross-tax-year-net-amount'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CROSS_TAX_YEAR_NET_AMOUNT'
,p_server_condition_type=>'EXPRESSION'
,p_server_condition_expr1=>':P2_COUNTRY= ''US'''
,p_server_condition_expr2=>'PLSQL'
,p_created_on=>wwv_flow_imp.dz('20260903101014Z')
,p_updated_on=>wwv_flow_imp.dz('20260903101014Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15494624116303667910)
,p_name=>'Change of edited action id'
,p_static_id=>'new_1'
,p_event_sequence=>80
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'a.action_edit'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20260902062554Z')
,p_updated_on=>wwv_flow_imp.dz('20260910072033Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15576157512370965392)
,p_event_id=>wwv_flow_imp.id(15494624116303667910)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_execute_on_page_init=>'Y'
,p_name=>'Hide create action'
,p_static_id=>'hide-create-action'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15494622244502667892)
,p_client_condition_type=>'NOT_NULL'
,p_client_condition_element=>'P2_PORT_ACTION_ID'
,p_created_on=>wwv_flow_imp.dz('20260902100802Z')
,p_updated_on=>wwv_flow_imp.dz('20260910070907Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15494624270951667912)
,p_event_id=>wwv_flow_imp.id(15494624116303667910)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_name=>'Fetch action details'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_return', 'P2_ACTION_TYPE,P2_ACTION_DATE,P2_ACTION_CHANNEL,P2_ACTION_COMMENTS,P2_PORT_ACTION_ID',
  'items_to_submit', 'P2_ACTION_EDIT_ID',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT ACTION_TYPE, ACTION_DATE, ACTION_CHANNEL, ACTION_cOMMENTS, ',
    'PORT_ACTION_ID INTO',
    ':P2_ACTION_TYPE, :P2_ACTION_DATE, :P2_ACTION_CHANNEL, :P2_ACTION_COMMENTS, ',
    ':P2_PORT_ACTION_ID',
    'FROM PORT_ACTION WHERE PORT_ACTION_ID = :P2_ACTION_EDIT_ID;')),
  'show_processing', 'N',
  'suppress_change_event', 'N')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260902062819Z')
,p_updated_on=>wwv_flow_imp.dz('20260903055910Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15494624424719667913)
,p_event_id=>wwv_flow_imp.id(15494624116303667910)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Set action id'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_ACTION_EDIT_ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_expression', 'this.triggeringElement.id',
  'suppress_change_event', 'N',
  'type', 'JAVASCRIPT_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260902082229Z')
,p_updated_on=>wwv_flow_imp.dz('20260902095136Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15576157697082965394)
,p_event_id=>wwv_flow_imp.id(15494624116303667910)
,p_event_result=>'TRUE'
,p_action_sequence=>80
,p_execute_on_page_init=>'Y'
,p_name=>'Show save action'
,p_static_id=>'show-save-action'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(15494622182740667891)
,p_client_condition_type=>'NOT_NULL'
,p_client_condition_element=>'P2_PORT_ACTION_ID'
,p_created_on=>wwv_flow_imp.dz('20260902100844Z')
,p_updated_on=>wwv_flow_imp.dz('20260910072033Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15593292868370508306)
,p_name=>'On Cancel is void Incident'
,p_static_id=>'on-cancel-is-void-incident'
,p_event_sequence=>120
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(15593292696104508304)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20260903074242Z')
,p_updated_on=>wwv_flow_imp.dz('20260903074242Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15593292970982508307)
,p_event_id=>wwv_flow_imp.id(15593292868370508306)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-close-region'
,p_action=>'NATIVE_CLOSE_REGION'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15593292369367508301)
,p_created_on=>wwv_flow_imp.dz('20260903074242Z')
,p_updated_on=>wwv_flow_imp.dz('20260903074242Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15494622619588667895)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create: Process form Add Action'
,p_static_id=>'create-process-form-add-action'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_code    NUMBER;',
'    v_error_message VARCHAR2(32767);',
'begin',
'    if :P2_PORT_ACTION_ID is null then',
'',
'        insert into port_action (',
'            port_id,',
'            action_channel,',
'            action_comments,',
'            action_date,',
'            action_type,',
'            created_by,',
'            created_on',
'        )',
'        values (',
'            :P2_PORT_ID,',
'            :P2_ACTION_CHANNEL,',
'            :P2_ACTION_COMMENTS,',
'            :P2_ACTION_DATE,',
'            :P2_ACTION_TYPE,',
'            :APP_USER,',
'            systimestamp',
'        )',
'        returning port_action_id',
'        into :P2_PORT_ACTION_ID;',
'',
'    end if;',
'EXCEPTION WHEN OTHERS THEN',
'        v_error_code := SQLCODE;',
'',
'        v_error_message :=',
'            ''Process: Create Action'' || CHR(10) || ''PORT ID: '' || NVL(:P2_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Action type: '' || NVL(:P2_ACTION_TYPE, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || SQLERRM || CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Create Action'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL; ',
'        END;',
'',
'        raise_application_error(-20010, ''The action could not be added. Please try again or contact support if the issue persists.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15494622244502667892)
,p_process_success_message=>'Success! The action has been added.'
,p_internal_uid=>2691473281472651823
,p_created_on=>wwv_flow_imp.dz('20260901134216Z')
,p_updated_on=>wwv_flow_imp.dz('20261130070239Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15544641702975590603)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create: Process form Add Transaction'
,p_static_id=>'create-process-form-add-transaction'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_NOT_RECOVERABLE_LC NUMBER;',
'V_PAYROLL_CUMULATIVE_RECOVERY_LC NUMBER;',
'V_PAYROLL_CORRECTIONS_LC NUMBER;',
'V_NEW_REMAINING_GROSS_AMOUNT_LC NUMBER;',
'V_INITIAL_GROSS_AMOUNT_LC NUMBER;',
'v_transaction_usd NUMBER;',
'v_current_payroll_status PORT.PAYROLL_STATUS%TYPE;',
'v_current_void_flag      PORT.IS_VOID_FLAG%TYPE;',
'V_TO varchar2(500);',
'V_CC VARCHAR2(500) := :P2_COMPENSATION_ANALYST_EMAIL;',
'V_TEXT VARCHAR2(500);',
'v_error_code     NUMBER;',
'v_original_error VARCHAR2(32767);',
'v_error_message VARCHAR2(32767);',
'begin',
'    if :P2_PORT_TRANSACTION_ID is null then',
'        select initial_gross_amount_lc, payroll_status, is_void_flag into v_initial_gross_amount_lc,  v_current_payroll_status, v_current_void_flag',
'        from port Where port_id = :P2_PORT_ID For update;',
'        ',
'        IF UPPER(TRIM(NVL(v_current_void_flag, ''N''))) = ''Y'' THEN',
'            raise_application_error(-20031, ''This incident is marked as invalid. Transactions cannot be added.'');',
'        END IF;',
'',
'        -- Reject changes to a closed incident.',
'        IF UPPER(TRIM(v_current_payroll_status)) LIKE ''CLOSED%'' THEN',
'            raise_application_error(-20032, ''This incident is closed. Transactions cannot be added or changed. Please refresh the page.'');',
'        END IF;',
'        ',
'        -- Calculate the current balance from database records.',
'        select v_initial_gross_amount_lc',
'            - NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  ',
'                AND (TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = ''Approved''))',
'                THEN TRANSACTION_AMOUNT_LC END),0) --NOT_RECOVERABLE',
'            -  NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_LC END),0) --CUMULATIVE RECOVERY',
'             + NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_LC END),0)  --CORRECTIONS',
'        into :P2_REMAINING_GROSS_AMOUNT_LC from port_transaction',
'        where port_id = :P2_PORT_ID and nvl(is_void, ''N'') = ''N'';',
'',
'        if :P2_TRANSACTION_TYPE in (''Payroll Gross Recovered'', ''LOB write off'', ''Payroll write off'')  and to_number(:P2_TRANSACTION_AMOUNT_LC) <= 0 then',
'            raise_application_error(-20012, ''Transaction amount  must be greater than zero.'');',
'        end if;',
'        ',
'        if :P2_TRANSACTION_TYPE in (''Payroll Gross Recovered'', ''LOB write off'', ''Payroll write off'')  and to_number(:P2_TRANSACTION_AMOUNT_LC) > to_number(:P2_REMAINING_GROSS_AMOUNT_LC) then',
'            raise_application_error(-20013, ''Transaction amount exceeds the remaining balance.'');',
'        end if;',
'',
'        select ',
'        CASE WHEN :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') THEN :P2_TRANSACTION_AMOUNT_LC END AS V_NOT_RECOVERABLE_LC,',
'        CASE WHEN :P2_TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN :P2_TRANSACTION_AMOUNT_LC END AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,',
'        CASE WHEN :P2_TRANSACTION_TYPE IN (''Payroll Correction'') THEN :P2_TRANSACTION_AMOUNT_LC END AS V_PAYROLL_CORRECTIONS_LC',
'        INTO V_NOT_RECOVERABLE_LC, V_PAYROLL_CUMULATIVE_RECOVERY_LC, V_PAYROLL_CORRECTIONS_LC',
'        FROM DUAL;',
'',
'        IF :P2_LC_TO_USD_EX_RATE IS NULL OR :P2_LC_TO_USD_EX_RATE <= 0 THEN',
'            raise_application_error(-20014, ''A valid positive exchange rate is required to create the transaction.'');',
'        END IF;',
'        v_transaction_usd := :P2_TRANSACTION_AMOUNT_LC / :P2_LC_TO_USD_EX_RATE;',
'',
'        V_NEW_REMAINING_GROSS_AMOUNT_LC := NVL(:P2_REMAINING_GROSS_AMOUNT_LC,0) - NVL(V_NOT_RECOVERABLE_LC,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + nvl(V_PAYROLL_CORRECTIONS_LC,0);',
'        if V_NEW_REMAINING_GROSS_AMOUNT_LC < 0 then',
'              raise_application_error(-20015, ''Transaction results in a negative remaining balance.'');',
'        ELSE',
'            insert into port_transaction (',
'                port_id,',
'                currency,',
'                is_void,',
'                lc_to_usd_ex_rate,',
'                recovery_method,',
'                transaction_amount_lc,',
'                transaction_amount_usd,',
'                transaction_comments,',
'                transaction_date,',
'                transaction_type,',
'                MANAGER_APPROVAL_STATUS',
'            )',
'            values (',
'                :P2_PORT_ID,',
'                :P2_CURRENCY,',
'                ''N'',',
'                :P2_LC_TO_USD_EX_RATE,',
'                :P2_RECOVERY_METHOD,',
'                :P2_TRANSACTION_AMOUNT_LC,',
'                v_transaction_usd ,',
'                :P2_TRANSACTION_COMMENTS,',
'                :P2_TRANSACTION_DATE,',
'                :P2_TRANSACTION_TYPE,',
'                CASE WHEN :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  AND v_transaction_usd > 1000  THEN ''Awaiting Approval'' ',
'                ELSE NULL end',
'            )',
'            returning port_transaction_id into :P2_PORT_TRANSACTION_ID;',
'',
'            --Set to',
'            IF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') and v_transaction_usd <= 1000 THEN',
'                V_TO := :P2_COMPENSATION_ANALYST_EMAIL;',
'            ELSIF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') AND v_transaction_usd > 1000 and v_transaction_usd <= 10000 THEN ',
'                select MANAGER_EMAIL_ADDRESS into V_TO from md_Employees where lower(EMP_EMAIL_ADDRESS) =lower(:P2_COMPENSATION_ANALYST_EMAIL);',
'            ELSIF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') AND v_transaction_usd > 10000 THEN ',
'                V_TO := ''adrian.apostoleanu@oracle.com'' ;',
'            END IF;',
'',
'            --Set CC',
'            IF LOWER(TRIM(V_TO)) = LOWER(TRIM(V_CC)) THEN ',
'                V_CC:= NULL;',
'            ELSE ',
'                V_CC:= LOWER(TRIM(:P2_COMPENSATION_ANALYST_EMAIL));',
'            END IF;',
'',
'            IF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  then',
'                V_TEXT := CASE WHEN v_transaction_usd<= 1000  THEN',
'                              ''A <b>''|| :P2_TRANSACTION_TYPE ||''</b> of USD '' ||   v_transaction_usd ||'' has been added to the PORT incident <b>'' || :P2_PORT_ID || ''</b>.''',
'                           WHEN v_transaction_usd > 1000 THEN',
'                              ''A <b>''|| :P2_TRANSACTION_TYPE ||''</b> of USD '' ||   v_transaction_usd ||'' has been added to the PORT incident <b>'' || :P2_PORT_ID || ''</b>. Kindly review and approve/reject it.''',
'                          end;',
'                port_pkg.sendmail(',
'                p_to => V_TO,',
'                p_cc => V_CC,',
'                p_app_id => :APP_ID,',
'                p_app_name => ''PORT'', ',
'                p_header => ''PORT: Write-Off Created'',',
'                p_title => ''PORT: Write-Off Created'', ',
'                p_text => V_TEXT,',
'                p_port_id => :P2_PORT_ID,',
'                p_button_text => ''View Write-Off'');',
'            END IF;',
'           ',
'            IF ((V_NEW_REMAINING_GROSS_AMOUNT_LC = 0 and :P2_TRANSACTION_TYPE not IN (''LOB write off'', ''Payroll write off'')) or',
'            (V_NEW_REMAINING_GROSS_AMOUNT_LC = 0 and :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  and  to_number(v_transaction_usd) <= 1000)) THEN',
'                UPDATE PORT SET PAYROLL_STATUS = ''Closed - Full recovery''',
'                WHERE PORT_ID = :P2_PORT_ID;',
'            END IF;',
'        END IF;',
'    end if;',
'EXCEPTION WHEN OTHERS THEN',
'        v_error_code     := SQLCODE;',
'        v_original_error := SQLERRM;',
'',
'        v_error_message :=',
'            ''Process: Create Transaction'' || CHR(10) || ''PORT ID: '' || NVL(:P2_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Transaction ID: '' || NVL(:P2_PORT_TRANSACTION_ID, ''Not assigned'') ||',
'            CHR(10) || ''Transaction type: '' || NVL(:P2_TRANSACTION_TYPE, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || v_original_error ||',
'            CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Create Transaction'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL; ',
'        END;',
'',
'        IF v_error_code IN (-20012, -20013, -20014, -20015, -20031, 20032) THEN',
'            RAISE;',
'        ELSE',
'            raise_application_error(-20016, ''The transaction could not be added. Please try again or contact support if the issue persists. '' || v_original_error );',
'        END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15544640438661590591)
,p_process_success_message=>'Success! The transaction has been added.'
,p_internal_uid=>2741492364859574531
,p_created_on=>wwv_flow_imp.dz('20260902124554Z')
,p_updated_on=>wwv_flow_imp.dz('20261207090025Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(14877693156203508697)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Initialization'
,p_static_id=>'initialization'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT to_char(SYSDATE,''MM-DD-YYYY'') INTO :P2_SYSDATE FROM DUAL;',
'IF :P2_CURRENCY_CODE IS NOT NULL THEN',
'    SELECT EX_RATE INTO :P2_LC_TO_USD_EX_RATE FROM MD_EXCHANGE_RATES WHERE CURRENCY_CODE3= :P2_CURRENCY_CODE AND ',
'    :P2_OVERPAYMENT_DATE BETWEEN DATE_START AND DATE_STOP;',
'END IF;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>2074543818087492625
,p_created_on=>wwv_flow_imp.dz('20260831095724Z')
,p_updated_on=>wwv_flow_imp.dz('20260903125232Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15494620889263667878)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(15494620749677667877)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Add Action'
,p_static_id=>'initialize-form-open-incident'
,p_internal_uid=>2691471551147651806
,p_created_on=>wwv_flow_imp.dz('20260901130410Z')
,p_updated_on=>wwv_flow_imp.dz('20260903125232Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15576159897420965416)
,p_process_sequence=>60
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(15576157955055965397)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Add Transaction'
,p_static_id=>'initialize-form-open-incident_1'
,p_internal_uid=>2773010559304949344
,p_created_on=>wwv_flow_imp.dz('20260902102449Z')
,p_updated_on=>wwv_flow_imp.dz('20260903125232Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15453288421394662083)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(15453059257954662035)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Open Incidents'
,p_static_id=>'initialize-form-open-incidents'
,p_internal_uid=>2650139083278646011
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20260901130410Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15453288786206662084)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create: Process form Open Incidents'
,p_static_id=>'process-form-open-incidents'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_TO varchar2(500);',
'    V_EX_RATE NUMBER;',
'    V_INITIAL_USD NUMBER;',
'    v_error_code     NUMBER;',
'    v_original_error VARCHAR2(32767);',
'    v_error_message  VARCHAR2(32767);',
'begin',
'    BEGIN',
'        SELECT EX_RATE INTO V_EX_RATE FROM MD_EXCHANGE_RATES WHERE CURRENCY_CODE3= :P2_CURRENCY_CODE AND :P2_OVERPAYMENT_DATE BETWEEN DATE_START AND DATE_STOP;',
'    exception when no_data_found then',
'                raise_application_error(-20002, ''No exchange rate is configured for the selected currency and overpayment date.'');',
'             when too_many_rows then',
'                 raise_application_error(-20003, ''Multiple exchange rates match the selected currency and date. Please contact support.'');',
'    END;',
'    IF V_EX_RATE IS NULL OR V_EX_RATE <= 0 THEN',
'        raise_application_error(-20004, ''A valid positive exchange rate is not available for the selected currency and date.'' );',
'    END IF;',
'',
'    v_initial_usd := :P2_INITIAL_GROSS_AMOUNT_LC / V_EX_RATE;',
'',
'    select MANAGER_EMAIL_ADDRESS into V_TO from md_Employees where lower(EMP_EMAIL_ADDRESS) = TRIM(lower(:P2_COMPENSATION_ANALYST_EMAIL));',
'',
'    IF UPPER(TRIM(:P2_PAYROLL_STATUS)) LIKE ''CLOSED%'' THEN',
'        raise_application_error(-20005,''A new incident cannot be uploaded with a Closed status. Closure must follow recovery or an approved write-off process.'');',
'    END IF;',
'',
'    if :P2_PORT_ID is null then',
'        insert into port (',
'            aging,',
'            aging_category,',
'            comments,',
'            country,',
'            cross_tax_year_net_amount,',
'            currency,',
'            employee_agreement_date,',
'            employee_email_address,',
'            employee_id,',
'            employee_name,',
'            employee_status,',
'            fy_year,',
'            hire_date,',
'            hr_letter_sent_flag,',
'            informed_legal_flag,',
'            is_401k,',
'            is_void_comments,',
'            is_void_flag,',
'            overpayment_date,',
'            overpayment_type,',
'            payroll_status,',
'            personal_email_address,',
'            region,',
'            report_reference,',
'            source,',
'            termination_date,',
'            initial_gross_amount_lc,',
'            created_by,',
'            created_on,',
'            compensation_analyst_email,',
'            initial_gross_amount_usd,',
'            CURRENCY_CODE,',
'            EX_RATE,',
'            ENTITY,',
'            UPDATED_by,',
'            UPDATED_on',
'        )',
'        values (',
'            :P2_AGING,',
'            :P2_AGING_CATEGORY,',
'            :P2_COMMENTS,',
'            :P2_COUNTRY,',
'            :P2_CROSS_TAX_YEAR_NET_AMOUNT,',
'            :P2_CURRENCY,',
'            :P2_EMPLOYEE_AGREEMENT_DATE,',
'            :P2_EMPLOYEE_EMAIL_ADDRESS,',
'            :P2_EMPLOYEE_ID,',
'            :P2_EMPLOYEE_NAME,',
'            :P2_EMPLOYEE_STATUS,',
'            :P2_FY_YEAR,',
'            :P2_HIRE_DATE,',
'            nvl(:P2_HR_LETTER_SENT_FLAG, ''N''),',
'            nvl(:P2_INFORMED_LEGAL_FLAG, ''N''),',
'            nvl(:P2_IS_401K, ''N''),',
'            :P2_IS_VOID_COMMENTS,',
'            nvl(:P2_IS_VOID_FLAG, ''N''),',
'            :P2_OVERPAYMENT_DATE,',
'            :P2_OVERPAYMENT_TYPE,',
'            :P2_PAYROLL_STATUS,',
'            :P2_PERSONAL_EMAIL_ADDRESS,',
'            :P2_REGION,',
'            :P2_REPORT_REFERENCE,',
'            :P2_SOURCE,',
'            :P2_TERMINATION_DATE,',
'            :P2_INITIAL_GROSS_AMOUNT_LC,',
'            :APP_USER,',
'            systimestamp,',
'            :P2_COMPENSATION_ANALYST_EMAIL,',
'            v_initial_usd, ',
'            :P2_CURRENCY_CODE,',
'            V_EX_RATE,',
'            :P2_ENTITY,',
'            :APP_USER,',
'            systimestamp',
'        )',
'        returning port_id into :P2_PORT_ID;',
'',
'        port_pkg.sendmail(',
'            p_to => V_TO,',
'            p_cc => TRIM(lower(:P2_COMPENSATION_ANALYST_EMAIL)),',
'            p_app_id => :APP_ID,',
'            p_app_name => ''PORT'', ',
'            p_header => ''PORT Incident Created'',',
'            p_title => ''PORT Incident Created'', ',
'            p_text =>''A new PORT incident <b>'' || :P2_PORT_ID || ''</b> has been created.'',',
'            p_port_id => :P2_PORT_ID,',
'            p_button_text => ''View Incident'');',
'        end if;',
'',
'        apex_application.g_print_success_message := ''Success! The incident has been created. '';',
'',
'        IF  v_initial_usd < 1000 AND :P2_SOURCE = ''GCA'' THEN',
'            insert into port_transaction (',
'                port_id,',
'                currency,',
'                is_void,',
'                lc_to_usd_ex_rate,',
'                recovery_method,',
'                transaction_amount_lc,',
'                transaction_amount_usd,',
'                transaction_comments,',
'                transaction_date,',
'                transaction_type)',
'            values (',
'                :P2_PORT_ID,',
'                :P2_CURRENCY,',
'                 ''N'',',
'                V_EX_RATE,',
'                ''Write-Off'',',
'                :P2_INITIAL_GROSS_AMOUNT_LC,',
'                v_initial_usd,',
'                ''System write-off as initial gross amount USD is less than 1000'',',
'                SYSDATE,',
'                ''Payroll write off''',
'            )',
'            returning port_transaction_id into :P2_PORT_TRANSACTION_ID;',
'            UPDATE PORT SET PAYROLL_STATUS = ''Closed - Under threshold''',
'                WHERE PORT_ID = :P2_PORT_ID;',
'            ',
'            apex_application.g_print_success_message := ''The incident has been automatically written off and closed because the initial gross amount is below USD 1000. '';',
'        END IF;',
'',
'    EXCEPTION WHEN OTHERS THEN',
'        -- Capture the original error before calling the logger.',
'        v_error_code     := SQLCODE;',
'        v_original_error := SQLERRM;',
'',
'        v_error_message := ''Process: Create Incident'' || CHR(10) || ''PORT ID: '' || NVL(:P2_PORT_ID, ''Not assigned'') ||',
'            CHR(10) || ''Employee ID: '' || NVL(:P2_EMPLOYEE_ID, ''Not provided'') ||',
'            CHR(10) || ''Country: '' || NVL(:P2_COUNTRY, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || v_original_error ||',
'            CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Create Incident'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'',
'        IF v_error_code IN (-20002, -20003, -20004, -20005) THEN',
'            RAISE;',
'        ELSE',
'            raise_application_error(-20006, ''The incident could not be created. Please try again or contact support if the issue persists. '' || v_original_error );',
'        END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15453287573473662081)
,p_internal_uid=>2650139448090646012
,p_created_on=>wwv_flow_imp.dz('20260831070605Z')
,p_updated_on=>wwv_flow_imp.dz('20261207081326Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15494622531308667894)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save: Process form Add Action'
,p_static_id=>'save-process-form-add-action'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_code    NUMBER;',
'    v_error_message VARCHAR2(32767);',
'begin',
'    if :P2_PORT_ACTION_ID is NOT null then',
'',
'        update port_action',
'           set port_id         = :P2_PORT_ID,',
'               action_channel  = :P2_ACTION_CHANNEL,',
'               action_comments = :P2_ACTION_COMMENTS,',
'               action_date     = :P2_ACTION_DATE,',
'               action_type     = :P2_ACTION_TYPE,',
'               updated_by      = :APP_USER,',
'               updated_on      = systimestamp',
'         where port_action_id = :P2_PORT_ACTION_ID',
'         and port_id = :P2_PORT_ID;',
'',
'    end if;',
'    EXCEPTION WHEN OTHERS THEN',
'        v_error_code := SQLCODE;',
'',
'        v_error_message :=',
'            ''Process: Update Action'' || CHR(10) || ''PORT ID: '' || NVL(:P2_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Action ID: '' || NVL(:P2_PORT_ACTION_ID, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || SQLERRM || CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Update Action'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL; ',
'        END;',
'',
'        raise_application_error(-20011, ''The action could not be updated. Please try again or contact support if the issue persists.'' );',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15494622182740667891)
,p_process_success_message=>'Success! The action has been updated.'
,p_internal_uid=>2691473193192651822
,p_created_on=>wwv_flow_imp.dz('20260901134216Z')
,p_updated_on=>wwv_flow_imp.dz('20261130070239Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15630482122252131806)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save: Process form Add Transaction'
,p_static_id=>'save-process-form-add-transaction'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_NOT_RECOVERABLE_LC NUMBER;',
'V_PAYROLL_CUMULATIVE_RECOVERY_LC NUMBER;',
'V_PAYROLL_CORRECTIONS_LC NUMBER;',
'V_OLD_WITHOUT_WRITEOFF number;',
'V_NEW_REMAINING_GROSS_AMOUNT_LC NUMBER;',
'V_INITIAL_GROSS_AMOUNT_LC NUMBER;',
'V_PAYROLL_WRITEOFF NUMBER;',
'v_transaction_usd NUMBER;',
'V_TEXT VARCHAR2(500);',
'V_TO VARCHAR2(500);',
'V_CC VARCHAR2(500) := NVL(:P2_COMPENSATION_ANALYST_EMAIL, :APP_USER);',
'v_current_payroll_status PORT.PAYROLL_STATUS%TYPE;',
'v_current_void_flag      PORT.IS_VOID_FLAG%TYPE;',
'v_error_code     NUMBER;',
'v_original_error VARCHAR2(32767);',
'v_error_message VARCHAR2(32767);',
'begin',
'    SELECT PORT_TRANSACTION_ID, RECOVERY_METHOD,  lc_to_usd_ex_rate, TRANSACTION_DATE, TRANSACTION_TYPE    INTO',
'    :P2_PORT_TRANSACTION_ID, :P2_RECOVERY_METHOD, :P2_LC_TO_USD_EX_RATE, :P2_TRANSACTION_DATE, :P2_TRANSACTION_TYPE',
'    FROM PORT_TRANSACTION ',
'    WHERE PORT_TRANSACTION_ID = :P2_PORT_TRANSACTION_ID and port_id = :P2_PORT_ID;',
'',
'    if :P2_PORT_TRANSACTION_ID is not null then',
'        select initial_gross_amount_lc, payroll_status, is_void_flag into v_initial_gross_amount_lc,  v_current_payroll_status, v_current_void_flag',
'        from port Where port_id = :P2_PORT_ID For update;',
'        ',
'        IF UPPER(TRIM(NVL(v_current_void_flag, ''N''))) = ''Y'' THEN',
'            raise_application_error(-20031, ''This incident is marked as invalid. Transactions cannot be added.'');',
'        END IF;',
'',
'        -- Reject changes to a closed incident.',
'        IF UPPER(TRIM(v_current_payroll_status)) LIKE ''CLOSED%'' THEN',
'            raise_application_error(-20032, ''This incident is closed. Transactions cannot be added or changed. Please refresh the page.'');',
'        END IF;',
'',
'        -- Calculate the current balance from database records.',
'        select v_initial_gross_amount_lc',
'            - NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  ',
'                AND (TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = ''Approved'')) THEN TRANSACTION_AMOUNT_LC END),0) --NOT_RECOVERABLE',
'            -  NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_LC END),0) --CUMULATIVE RECOVERY',
'             + NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_LC END),0)  --CORRECTIONS',
'          into :P2_REMAINING_GROSS_AMOUNT_LC from port_transaction',
'        where port_id = :P2_PORT_ID and nvl(is_void, ''N'') = ''N'';',
'',
'        if :P2_TRANSACTION_TYPE not in (''LOB write off'', ''Payroll write off'') then',
'            raise_application_error(-20017, ''Only write-off transactions can be edited.'');',
'        end if;',
'',
'        if :P2_TRANSACTION_TYPE in (''LOB write off'', ''Payroll write off'')  and to_number(:P2_TRANSACTION_AMOUNT_LC) <= 0 then',
'            raise_application_error(-20018, ''Write-off amount  must be greater than zero.'');',
'        end if;',
'',
'        select ',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CORRECTIONS_LC,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_WRITEOFF',
'            INTO V_PAYROLL_CUMULATIVE_RECOVERY_LC, V_PAYROLL_CORRECTIONS_LC, V_PAYROLL_WRITEOFF',
'            FROM PORT_TRANSACTION pt',
'        WHERE PORT_ID = :P2_PORT_ID AND IS_VOID = ''N'' AND PORT_TRANSACTION_ID != :P2_PORT_TRANSACTION_ID;',
'',
'        V_OLD_WITHOUT_WRITEOFF := NVL(v_initial_gross_amount_lc,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + nvl(V_PAYROLL_CORRECTIONS_LC,0) - NVL(V_PAYROLL_WRITEOFF,0);',
'',
'        ',
'        if :P2_TRANSACTION_TYPE in (''LOB write off'', ''Payroll write off'')  and to_number(:P2_TRANSACTION_AMOUNT_LC) > to_number(V_OLD_WITHOUT_WRITEOFF) then',
'            raise_application_error(-20019, ''Write-off amount exceeds the remaining balance.'');',
'        end if;',
'',
'        select ',
'        CASE WHEN :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') THEN :P2_TRANSACTION_AMOUNT_LC END AS V_NOT_RECOVERABLE_LC',
'        INTO V_NOT_RECOVERABLE_LC',
'        FROM DUAL;',
'',
'        IF :P2_LC_TO_USD_EX_RATE IS NULL OR :P2_LC_TO_USD_EX_RATE <= 0 THEN',
'            raise_application_error(-20020, ''A valid positive exchange rate is required to update the transaction.'');',
'        END IF;',
'',
'        v_transaction_usd := :P2_TRANSACTION_AMOUNT_LC / :P2_LC_TO_USD_EX_RATE;',
'',
'        V_NEW_REMAINING_GROSS_AMOUNT_LC := NVL(V_OLD_WITHOUT_WRITEOFF,0) - NVL(V_NOT_RECOVERABLE_LC,0);',
'        if V_NEW_REMAINING_GROSS_AMOUNT_LC < 0 then',
'              raise_application_error(-20021, ''Transaction results in a negative remaining balance.'');',
'        ELSE',
'            UPDATE port_transaction set',
'             transaction_amount_lc  = :P2_TRANSACTION_AMOUNT_LC,',
'             LC_TO_USD_EX_RATE = :P2_LC_TO_USD_EX_RATE,',
'             transaction_amount_usd =  v_transaction_usd   ,',
'             TRANSACTION_COMMENTS = :P2_TRANSACTION_COMMENTS,',
'             MANAGER_APPROVAL_STATUS = CASE WHEN :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  AND to_number(v_transaction_usd) > 1000  THEN ''Awaiting Approval'' ELSE NULL end,',
'             MANAGER_APPROVAL_COMMENTS = NULL,',
'             APPROVED_BY = NULL         ',
'             where port_transaction_id = :P2_PORT_TRANSACTION_ID',
'            and port_id = :P2_PORT_ID and nvl(is_void, ''N'') = ''N'';',
'           ',
'            --Set to',
'            IF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') and v_transaction_usd <= 1000 THEN',
'                V_TO := :P2_COMPENSATION_ANALYST_EMAIL;',
'            ELSIF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') AND v_transaction_usd > 1000 and v_transaction_usd <= 10000 THEN ',
'                select MANAGER_EMAIL_ADDRESS into V_TO from md_Employees where lower(EMP_EMAIL_ADDRESS) =lower(:P2_COMPENSATION_ANALYST_EMAIL);',
'            ELSIF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') AND v_transaction_usd > 10000 THEN ',
'                V_TO := ''adrian.apostoleanu@oracle.com'' ;',
'            END IF;',
'',
'            --Set cc',
'            IF LOWER(TRIM(V_TO)) = LOWER(TRIM(V_CC)) THEN ',
'                V_CC:= NULL;',
'            ELSE ',
'                V_CC:= LOWER(TRIM(:P2_COMPENSATION_ANALYST_EMAIL));',
'            END IF;',
'',
'           IF :P2_TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  then',
'                V_TEXT := CASE WHEN to_number(v_transaction_usd) <= 1000 THEN',
'                              ''The <b>''|| :P2_TRANSACTION_TYPE ||''</b> of USD '' ||   v_transaction_usd  ||'' for PORT incident <b>'' || :P2_PORT_ID || ''</b> has been updated.''',
'                          ELSE',
'                              ''The <b>''|| :P2_TRANSACTION_TYPE ||''</b> of USD '' ||   v_transaction_usd ||'' for PORT incident <b>'' || :P2_PORT_ID || ''</b> has been updated and is awaiting your approval.''',
'                          end;',
'                port_pkg.sendmail(',
'                p_to => V_TO,',
'                p_cc => V_CC,',
'                p_app_id => :APP_ID,',
'                p_app_name => ''PORT'', ',
'                p_header => ''PORT: Write-Off Updated'',',
'                p_title => ''PORT: Write-Off Updated'', ',
'                p_text => V_TEXT,',
'                p_port_id => :P2_PORT_ID,',
'                p_button_text => ''View Write-Off'');',
'            END IF;',
'            ',
'            IF V_NEW_REMAINING_GROSS_AMOUNT_LC = 0 and to_number(v_transaction_usd) <=1000 THEN',
'                UPDATE PORT SET PAYROLL_STATUS = ''Closed - Full recovery''',
'                WHERE PORT_ID = :P2_PORT_ID;',
'            END IF;',
'        END IF;',
'    end if;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        v_error_code     := SQLCODE;',
'        v_original_error := SQLERRM;',
'',
'        v_error_message :=',
'            ''Process: Update Transaction'' ||',
'            CHR(10) || ''PORT ID: '' ||',
'                NVL(:P2_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Transaction ID: '' ||',
'                NVL(:P2_PORT_TRANSACTION_ID, ''Not provided'') ||',
'            CHR(10) || ''Transaction type: '' ||',
'                NVL(:P2_TRANSACTION_TYPE, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || v_original_error ||',
'            CHR(10) || ''Error stack:'' ||',
'            CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' ||',
'            CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Update Transaction'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL; ',
'        END;',
'',
'        IF v_error_code IN (-20017, -20018, -20019, -20020, -20021, -20031, -20032) THEN',
'            RAISE;',
'        ELSE',
'            raise_application_error(-20022, ''The transaction could not be updated. Please try again or contact support if the issue persists. '' || v_original_error );',
'        END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15630481833462131803)
,p_process_success_message=>'Success! The transaction has been updated.'
,p_internal_uid=>2827332784136115734
,p_created_on=>wwv_flow_imp.dz('20260910075344Z')
,p_updated_on=>wwv_flow_imp.dz('20261207090026Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15494620608711667875)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save: Process form Open Incidents'
,p_static_id=>'save-process-form-open-incidents'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_INITAL_GROSS_aMOUNT_LC NUMBER;',
'v_error_code      NUMBER;',
'v_original_error  VARCHAR2(32767);',
'v_error_message   VARCHAR2(32767);',
'begin',
'    select initial_gross_amount_lc into V_INITAL_GROSS_aMOUNT_LC from port Where port_id = :P2_PORT_ID For update;',
'        ',
'    -- Calculate the current balance from database records.',
'    select V_INITAL_GROSS_aMOUNT_LC',
'        - NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  ',
'            AND (TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = ''Approved''))',
'            THEN TRANSACTION_AMOUNT_LC END),0) --NOT_RECOVERABLE',
'        -  NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_LC END),0) --CUMULATIVE RECOVERY',
'         + NVL(SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_LC END),0)  --CORRECTIONS',
'    into :P2_REMAINING_GROSS_AMOUNT_LC from port_transaction',
'    where port_id = :P2_PORT_ID and nvl(is_void, ''N'') = ''N'';',
'    ',
'    if :P2_PORT_ID is not  null then',
'        IF :P2_PAYROLL_STATUS LIKE ''Closed%'' and NVL(:P2_REMAINING_GROSS_AMOUNT_LC,0) != 0 THEN',
'            raise_application_error(-20007, ''Payroll status cannot be set to "''|| :P2_PAYROLL_STATUS || ''" as balance is not zero.'');',
'        END IF;',
'',
'        update port',
'           set aging                           = :P2_AGING,',
'               aging_category                  = :P2_AGING_CATEGORY,',
'               comments                        = :P2_COMMENTS,',
'               cross_tax_year_net_amount       = :P2_CROSS_TAX_YEAR_NET_AMOUNT,',
'               employee_agreement_date         = :P2_EMPLOYEE_AGREEMENT_DATE,',
'               employee_email_address          = :P2_EMPLOYEE_EMAIL_ADDRESS,',
'               employee_id                     = :P2_EMPLOYEE_ID,',
'               employee_name                   = :P2_EMPLOYEE_NAME,',
'               employee_status                 = :P2_EMPLOYEE_STATUS,',
'               fy_year                         = :P2_FY_YEAR,',
'               hire_date                       = :P2_HIRE_DATE,',
'               hr_letter_sent_flag             = :P2_HR_LETTER_SENT_FLAG,',
'               informed_legal_flag             = :P2_INFORMED_LEGAL_FLAG,',
'               is_401k                         = :P2_IS_401K,',
'               is_void_comments                = :P2_IS_VOID_COMMENTS,',
'               is_void_flag                    = :P2_IS_VOID_FLAG,',
'               overpayment_date                = :P2_OVERPAYMENT_DATE,',
'               overpayment_type                = :P2_OVERPAYMENT_TYPE,',
'               payroll_status                  = :P2_PAYROLL_STATUS,',
'               personal_email_address          = :P2_PERSONAL_EMAIL_ADDRESS,',
'               report_reference                = :P2_REPORT_REFERENCE,',
'               source                          = :P2_SOURCE,',
'               termination_date                = :P2_TERMINATION_DATE,',
'               updated_by                      = :APP_USER,',
'               updated_on                      = systimestamp',
'         where port_id = :P2_PORT_ID;',
'    end if;',
'   EXCEPTION WHEN OTHERS THEN',
'        v_error_code     := SQLCODE;',
'        v_original_error := SQLERRM;',
'',
'        v_error_message :=',
'            ''Process: Update Incident'' || CHR(10) || ''PORT ID: '' || NVL(:P2_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Requested payroll status: '' || NVL(:P2_PAYROLL_STATUS, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || v_original_error || CHR(10) || ''Error stack:'' ||',
'            CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Update Incident'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL;',
'        END;',
'',
'        IF v_error_code = -20007 THEN',
'            RAISE;',
'        ELSE',
'            raise_application_error( -20008, ''The incident could not be updated. Please try again or contact support if the issue persists.'');',
'        END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15453287165719662081)
,p_process_success_message=>'Success! The incident has been updated.'
,p_internal_uid=>2691471270595651803
,p_created_on=>wwv_flow_imp.dz('20260901125356Z')
,p_updated_on=>wwv_flow_imp.dz('20261127114320Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15630479900714131784)
,p_process_sequence=>70
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set remaining amount'
,p_static_id=>'set-remaining-amount'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_NOT_RECOVERABLE_LC NUMBER;',
'    V_PAYROLL_CUMULATIVE_RECOVERY_LC NUMBER;',
'    V_PAYROLL_CORRECTIONS_LC NUMBER;',
'    V_INITIAL_GROSS_AMOUNT_LC NUMBER;',
'BEGIN',
'',
'    IF :P2_PORT_ID IS NOT NULL THEN    ',
'        select ',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  ',
'            AND (TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = ''Approved''))',
'                THEN TRANSACTION_AMOUNT_LC END) AS V_NOT_RECOVERABLE_LC,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CORRECTIONS_LC',
'            INTO V_NOT_RECOVERABLE_LC, V_PAYROLL_CUMULATIVE_RECOVERY_LC, V_PAYROLL_CORRECTIONS_LC',
'            FROM PORT_TRANSACTION',
'        WHERE PORT_ID = :P2_PORT_ID AND  NVL(IS_VOID, ''N'') ! =''Y'';',
'        :P2_REMAINING_GROSS_AMOUNT_LC := :P2_INITIAL_GROSS_AMOUNT_LC - NVL(V_NOT_RECOVERABLE_LC,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + NVL(V_PAYROLL_CORRECTIONS_LC,0);',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>2827330562598115712
,p_created_on=>wwv_flow_imp.dz('20260903125232Z')
,p_updated_on=>wwv_flow_imp.dz('20261123100743Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15593293136841508308)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit: Void Incident'
,p_static_id=>'submit-void-incident'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_error_code     NUMBER;',
'    v_error_message  VARCHAR2(32767);',
'BEGIN',
'    UPDATE PORT ',
'    SET IS_VOID_FLAG = ''Y'',',
'    IS_VOID_COMMENTS = :P2_IS_VOID_COMMENTS',
'    WHERE PORT_ID = :P2_PORT_ID;',
'EXCEPTION WHEN OTHERS THEN',
'        v_error_code := SQLCODE;',
'        v_error_message :=',
'            ''Process: Void Incident'' || CHR(10) || ''PORT ID: '' || NVL(:P2_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || SQLERRM || CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 2: Void Incident'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION WHEN OTHERS THEN',
'                NULL;',
'        END;',
'',
'        raise_application_error(-20009, ''The incident could not be marked as void. Please try again or contact support if the issue persists.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15593292586094508303)
,p_process_success_message=>'The incident has been invalidated!'
,p_internal_uid=>2790143798725492236
,p_created_on=>wwv_flow_imp.dz('20260903074634Z')
,p_updated_on=>wwv_flow_imp.dz('20261130064926Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Set Transaction as Void'
,p_alias=>'SET-TRANSACTION-AS-VOID'
,p_page_mode=>'MODAL'
,p_step_title=>'Set Transaction as Void'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260903063619Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130075633Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15593291668353508294)
,p_plug_name=>'Region'
,p_static_id=>'region'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260903064548Z')
,p_updated_on=>wwv_flow_imp.dz('20260903064548Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15593291539817508293)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(15593291668353508294)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&P3_PORT_ID.'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20260903064548Z')
,p_updated_on=>wwv_flow_imp.dz('20260903064548Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15593291499471508292)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(15593291668353508294)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
,p_button_position=>'CHANGE'
,p_confirm_message=>'Are you sure you want to void this transaction?'
,p_created_on=>wwv_flow_imp.dz('20260903064201Z')
,p_updated_on=>wwv_flow_imp.dz('20260903064548Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15593292147391508299)
,p_branch_name=>'Redirect to Page 2'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&P3_PORT_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15593291499471508292)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20260903072949Z')
,p_updated_on=>wwv_flow_imp.dz('20260903072949Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15593291259807508290)
,p_name=>'P3_PORT_ID'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15593291668353508294)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260903064201Z')
,p_updated_on=>wwv_flow_imp.dz('20260903064548Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15593291200367508289)
,p_name=>'P3_TRANSACTION_ID'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15593291668353508294)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260903064201Z')
,p_updated_on=>wwv_flow_imp.dz('20260903064548Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15593291401702508291)
,p_name=>'P3_VOID_COMMENTS'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15593291668353508294)
,p_prompt=>'Void Comments'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260903064201Z')
,p_updated_on=>wwv_flow_imp.dz('20260903064548Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15593292089442508298)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save'
,p_static_id=>'save'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_port_id port.port_id%type;',
'    v_error_code     NUMBER;',
'    v_original_error VARCHAR2(32767);',
'    v_error_message VARCHAR2(32767);',
'BEGIN',
'    select port_id into l_port_id from port where port_id = :P3_PORT_ID for update;',
'    ',
'    UPDATE PORT_TRANSACTION',
'    SET IS_VOID = ''Y'',',
'    IS_VOID_COMMENTS = :P3_VOID_COMMENTS',
'    WHERE PORT_ID = :P3_PORT_ID',
'    AND PORT_TRANSACTION_ID = :P3_TRANSACTION_ID;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        v_error_code := SQLCODE;',
'',
'        v_error_message :=',
'            ''Process: Void Transaction'' || CHR(10) || ''PORT ID: '' || NVL(:P3_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Transaction ID: '' || NVL(:P3_TRANSACTION_ID, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || SQLERRM || CHR(10) || ''Error stack:'' ||CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK || ',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 3: Void Transaction'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION',
'            WHEN OTHERS THEN',
'                NULL; ',
'        END;',
'',
'        raise_application_error(-20001, ''The transaction could not be marked as void. Please try again or contact support if the issue persists.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15593291499471508292)
,p_process_success_message=>'Success! The transaction has been marked as void.'
,p_internal_uid=>2790142751326492226
,p_created_on=>wwv_flow_imp.dz('20260903072949Z')
,p_updated_on=>wwv_flow_imp.dz('20261130075633Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Approve/Reject Write-Off'
,p_alias=>'APPROVE-REJECT-WRITE-OFF'
,p_page_mode=>'MODAL'
,p_step_title=>'Approve/Reject Write-Off'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819770379871832534)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260910113346Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261207084239Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18647158316653260224)
,p_plug_name=>'Approve/Reject Write-Off'
,p_static_id=>'approve-reject-write-off'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260910113449Z')
,p_updated_on=>wwv_flow_imp.dz('20261123114507Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15819825321923144507)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(18647158316653260224)
,p_button_name=>'APPROVE_WRITE_OFF'
,p_static_id=>'approve-write-off'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--success'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approve Write-Off'
,p_button_position=>'CREATE'
,p_created_on=>wwv_flow_imp.dz('20260910113449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910113920Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15819824936827144503)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(18647158316653260224)
,p_button_name=>'CANCEL_WRITE_OFF'
,p_static_id=>'cancel-write-off'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&P4_PORT_ID.'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20260910113449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910114401Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15819825670772144507)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(18647158316653260224)
,p_button_name=>'REJECT_WRITE_OFF'
,p_static_id=>'reject-write-off'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Reject Write-Off'
,p_button_position=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20260910113449Z')
,p_updated_on=>wwv_flow_imp.dz('20260910113920Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15819819499422129680)
,p_branch_name=>'Redirect'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&P4_PORT_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20260910115742Z')
,p_updated_on=>wwv_flow_imp.dz('20260910115742Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18647160124503260253)
,p_name=>'P4_MANAGER_COMMENTS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18647158316653260224)
,p_prompt=>'Manager Comments'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_colspan=>12
,p_field_template=>1610598484065263269
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260910113450Z')
,p_updated_on=>wwv_flow_imp.dz('20260910114331Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15819818963535129675)
,p_name=>'P4_PORT_ID'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260910113919Z')
,p_updated_on=>wwv_flow_imp.dz('20261123114507Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15819818911174129674)
,p_name=>'P4_PORT_TRANSACTION_ID'
,p_item_sequence=>10
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260910113716Z')
,p_updated_on=>wwv_flow_imp.dz('20260910114625Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803511447585342896)
,p_name=>'P4_TRANSACTION_AMOUNT_USD'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123114507Z')
,p_updated_on=>wwv_flow_imp.dz('20261123114507Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15819819303114129678)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save: Approve'
,p_static_id=>'save-approve'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_NOT_RECOVERABLE_LC NUMBER;',
'    V_PAYROLL_CUMULATIVE_RECOVERY_LC NUMBER;',
'    V_PAYROLL_CORRECTIONS_LC NUMBER;',
'    V_INITIAL_GROSS_AMOUNT_LC NUMBER;',
'    V_REMAINING_GROSS_AMOUNT_LC NUMBER;',
'    v_error_code     NUMBER;',
'    v_error_message  VARCHAR2(32767);',
'BEGIN',
'    IF :P4_MANAGER_COMMENTS IS NULL THEN',
'        raise_application_error(-20009, ''Comments cannot be blank'');',
'    ELSE',
'        select initial_gross_amount_lc into v_initial_gross_amount_lc from port where port_id = :P4_PORT_ID',
'        for update;',
'',
'        if :P4_TRANSACTION_AMOUNT_USD > 10000 and lower(:APP_USER) != ''adrian.apostoleanu@oracle.com'' Then',
'            raise_application_error(-20010, ''You are not authorized to approve a write-off of USD 10,000 or more.'' );',
'        end if;',
'',
'        UPDATE PORT_TRANSACTION',
'        SET MANAGER_APPROVAL_STATUS = ''Approved'',',
'        MANAGER_APPROVAL_COMMENTS = :P4_MANAGER_COMMENTS,',
'        APPROVED_BY = :APP_USER',
'        WHERE PORT_ID = :P4_PORT_ID',
'        AND PORT_TRANSACTION_ID = :P4_PORT_TRANSACTION_ID',
'        AND NVL(IS_VOID, ''N'') = ''N''',
'        AND MANAGER_APPROVAL_STATUS = ''Awaiting Approval''',
'        AND TRANSACTION_TYPE IN (''Payroll write off'', ''LOB write off'');',
'',
'        IF SQL%ROWCOUNT = 0 THEN',
'            raise_application_error( -20011, ''This transaction is no longer eligible for approval. Please refresh the page.'');',
'        END IF;',
'',
'        select ',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'')  ',
'            AND (TRANSACTION_AMOUNT_USD <= 1000 OR (TRANSACTION_AMOUNT_USD > 1000 AND MANAGER_APPROVAL_STATUS = ''Approved'')) THEN TRANSACTION_AMOUNT_LC END)  AS V_NOT_RECOVERABLE_LC,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CUMULATIVE_RECOVERY_LC,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_LC END) AS V_PAYROLL_CORRECTIONS_LC',
'        INTO V_NOT_RECOVERABLE_LC, V_PAYROLL_CUMULATIVE_RECOVERY_LC, V_PAYROLL_CORRECTIONS_LC',
'        FROM PORT_TRANSACTION',
'        WHERE PORT_ID = :P4_PORT_ID AND IS_VOID = ''N'';',
'        V_REMAINING_GROSS_AMOUNT_LC := V_INITIAL_GROSS_AMOUNT_LC - NVL(V_NOT_RECOVERABLE_LC,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_LC,0) + NVL(V_PAYROLL_CORRECTIONS_LC,0);',
'',
'        if v_remaining_gross_amount_lc < 0 then',
'             raise_application_error(-20012, ''The write-off exceeds the available remaining balance.'' );',
'        end if;',
'        ',
'        IF (V_REMAINING_GROSS_AMOUNT_LC = 0) THEN',
'            UPDATE PORT SET PAYROLL_STATUS = ''Closed - Full recovery''',
'            WHERE PORT_ID = :P4_PORT_ID;',
'        END IF;',
'    ',
'    END IF;',
'    EXCEPTION WHEN OTHERS THEN',
'        v_error_code := SQLCODE;',
'',
'        v_error_message :=',
'            ''Process: Approve Write-Off'' || CHR(10) || ''PORT ID: '' || NVL(:P4_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Transaction ID: '' || NVL(:P4_PORT_TRANSACTION_ID, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || SQLERRM || CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK ||',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 4: Approve Write-Off'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION WHEN OTHERS THEN',
'            NULL; ',
'        END;',
'',
'        IF v_error_code IN (-20009, -20010, -20011, -20012) THEN',
'            RAISE;',
'        ELSE',
'            raise_application_error(-20013, ''The write-off could not be approved. Please try again or contact support if the issue persists.''',
'            );',
'        END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15819825321923144507)
,p_process_success_message=>'Success! The write-off transaction has been approved successfully.'
,p_internal_uid=>3016669964998113606
,p_created_on=>wwv_flow_imp.dz('20260910115146Z')
,p_updated_on=>wwv_flow_imp.dz('20261207084239Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15819819430971129679)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save: Reject'
,p_static_id=>'save-reject'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_port_id       port.port_id%TYPE;',
'    v_error_code    NUMBER;',
'    v_error_message VARCHAR2(32767);',
'BEGIN',
'    select port_id into l_port_id from port where port_id = :P4_PORT_ID for update;',
'    ',
'    IF :P4_MANAGER_COMMENTS IS NULL THEN',
'        raise_application_error(-20009, ''Comments cannot be blank'');',
'    ELSE',
'        UPDATE PORT_TRANSACTION',
'        SET MANAGER_APPROVAL_STATUS = ''Rejected'',',
'        MANAGER_APPROVAL_COMMENTS = :P4_MANAGER_COMMENTS,',
'        APPROVED_BY = :APP_USER',
'        WHERE PORT_ID = :P4_PORT_ID',
'        AND PORT_TRANSACTION_ID = :P4_PORT_TRANSACTION_ID',
'        and manager_approval_status = ''Awaiting Approval''',
'        and nvl(is_void, ''N'') = ''N'';',
'    END IF;',
'EXCEPTION WHEN OTHERS THEN',
'        v_error_code := SQLCODE;',
'',
'        v_error_message := ''Process: Reject Write-Off'' || CHR(10) || ''PORT ID: '' || NVL(:P4_PORT_ID, ''Not provided'') ||',
'            CHR(10) || ''Transaction ID: '' || NVL(:P4_PORT_TRANSACTION_ID, ''Not provided'') ||',
'            CHR(10) || ''Original error: '' || SQLERRM || CHR(10) || ''Error stack:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_STACK || ',
'            CHR(10) || ''Error backtrace:'' || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;',
'',
'        BEGIN',
'            PORT_PKG.PORT_LOG_ERROR(',
'                p_sender        => ''Page 4: Reject Write-Off'',',
'                p_error_code    => v_error_code,',
'                p_error_message => v_error_message,',
'                p_level         => ''ERROR'',',
'                p_pkg_version   => ''1.0'',',
'                p_proc_version  => ''1.0''',
'            );',
'        EXCEPTION WHEN OTHERS THEN',
'                NULL; ',
'        END;',
'',
'        IF v_error_code = -20009 THEN',
'            RAISE;',
'        ELSE',
'            raise_application_error(-20013, ''The write-off could not be rejected. Please try again or contact support if the issue persists.'');',
'        END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15819825670772144507)
,p_process_success_message=>'Success! The write-off transaction has been rejected successfully.'
,p_internal_uid=>3016670092855113607
,p_created_on=>wwv_flow_imp.dz('20260910115146Z')
,p_updated_on=>wwv_flow_imp.dz('20261130085009Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Open Incidents'
,p_alias=>'OPEN-INCIDENTS'
,p_step_title=>'Open Incidents'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'22'
,p_created_on=>wwv_flow_imp.dz('20260928131138Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126100125Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803159964973081661)
,p_plug_name=>'Search'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>1557215235004102827
,p_plug_display_sequence=>20
,p_plug_grid_column_span=>2
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_FACETED_SEARCH'
,p_filtered_region_id=>wwv_flow_imp.id(15284244900641268004)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'batch_facet_search', 'N',
  'compact_numbers_threshold', '10000',
  'display_chart_for_top_n_values', '10',
  'show_charts', 'Y',
  'show_current_facets', 'N',
  'show_total_row_count', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261105093058Z')
,p_updated_on=>wwv_flow_imp.dz('20261105120730Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803161038189081672)
,p_name=>'P5_AGING_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Aging Category'
,p_source=>'AGING_CATEGORY'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT distinct AGING_CATEGORY D, AGING_CATEGORY R ',
'FROM PORT',
'ORDER BY D'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>true
,p_created_on=>wwv_flow_imp.dz('20261105130023Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132220Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803160352263081665)
,p_name=>'P5_COUNTRY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Country'
,p_source=>'COUNTRY'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct COUNTRY D, COUNTRY R FROM PORT',
'order by COUNTRY'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261105111522Z')
,p_updated_on=>wwv_flow_imp.dz('20261105121330Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12851283241822908055)
,p_name=>'P5_ENTITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Entity'
,p_source=>'ENTITY'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct ENTITY D, ENTITY R FROM PORT',
'order by ENTITY'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261125132219Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132255Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803160557638081667)
,p_name=>'P5_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Owner'
,p_source=>'COMPENSATION_ANALYST_EMAIL'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT distinct COMPENSATION_ANALYST_EMAIL D, COMPENSATION_ANALYST_EMAIL R ',
'FROM PORT',
'ORDER BY D'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261105112249Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132220Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803160153253081663)
,p_name=>'P5_SEARCH'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Search'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SEARCH'
,p_item_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(15452396482305045628)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'input_field', 'FACET',
  'search_type', 'ROW')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261105093058Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132220Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803160410538081666)
,p_name=>'P5_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Status'
,p_source=>'PAYROLL_STATUS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''PAYROLL_STATUS''',
'AND IS_DELETED = ''N''',
'ORDER BY D'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261105111858Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132220Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803163203603081694)
,p_name=>'P5_YEAR'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(12803159964973081661)
,p_prompt=>'Year'
,p_source=>'FY_YEAR'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT FY_YEAR D, FY_YEAR R ',
'FROM PORT',
'ORDER BY D DESC'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261112075700Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132220Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15858960634537805895)
,p_plug_name=>'Open Cases'
,p_static_id=>'port'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260928131138Z')
,p_updated_on=>wwv_flow_imp.dz('20260928131138Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15284244900641268004)
,p_plug_name=>'View Incidents'
,p_static_id=>'view-incidents'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2074200852440250129
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.PORT_ID,',
'       COUNTRY,',
'       CURRENCY,',
'       EMPLOYEE_EMAIL_ADDRESS,',
'       EMPLOYEE_ID,',
'       EMPLOYEE_NAME,',
'       FY_YEAR,',
'       OVERPAYMENT_DATE,',
'       PAYROLL_STATUS,',
'       PERSONAL_EMAIL_ADDRESS,',
'       COMPENSATION_ANALYST_EMAIL,',
'       TO_CHAR(NVL(INITIAL_GROSS_AMOUNT_USD,0),''999G999G999G999G990D00'') INITIAL_GROSS_AMOUNT_USD,',
'       CURRENCY_CODE,',
'       EX_RATE,',
'       AGING_CATEGORY,',
'       ENTITY,',
'       TO_CHAR(NVL(V_NOT_RECOVERABLE_USD,0),''999G999G999G999G990D00'') NOT_RECOVERABLE_USD,',
'       TO_CHAR(NVL(V_PAYROLL_CUMULATIVE_RECOVERY_USD,0),''999G999G999G999G990D00'') PAYROLL_CUMULATIVE_RECOVERY_USD,',
'       TO_CHAR(NVL(V_PAYROLL_CORRECTIONS_USD,0),''999G999G999G999G990D00'') PAYROLL_CORRECTIONS_USD,',
'       TO_CHAR(ROUND((INITIAL_GROSS_AMOUNT_USD - NVL(V_NOT_RECOVERABLE_USD,0) - NVL(V_PAYROLL_CUMULATIVE_RECOVERY_USD,0) + NVL(V_PAYROLL_CORRECTIONS_USD,0)),5),''999G999G999G999G990D00'')  AS REMAINING_GROSS_AMOUNT_USD',
'',
'  from PORT P',
'  LEFT JOIN',
'        (  ',
'            select T.PORT_ID,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''LOB write off'', ''Payroll write off'') and ((NVL(TRANSACTION_AMOUNT_USD,0) <=1000) OR (MANAGER_APPROVAL_STATUS = ''Approved'' and NVL(TRANSACTION_AMOUNT_USD,0)> 1000 ))      ',
'                    THEN TRANSACTION_AMOUNT_USD END) AS V_NOT_RECOVERABLE_USD,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Gross Recovered'') THEN TRANSACTION_AMOUNT_USD END) AS V_PAYROLL_CUMULATIVE_RECOVERY_USD,',
'            SUM(CASE WHEN TRANSACTION_TYPE IN (''Payroll Correction'') THEN TRANSACTION_AMOUNT_USD END) AS V_PAYROLL_CORRECTIONS_USD',
'            FROM PORT_TRANSACTION T  where NVL(IS_VOID, ''N'') ! =''Y'' ',
'            GROUP BY T.PORT_ID',
'        ) PT',
'        ON ',
'          PT.port_id = p.port_id   ',
'   WHERE payroll_status not like ''Closed%'' AND NVL(p.is_void_flag, ''N'') ! =''Y'' ',
''))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows=>20
,p_plug_query_num_rows_type=>'SET'
,p_show_total_row_count=>true
,p_created_on=>wwv_flow_imp.dz('20260928131139Z')
,p_updated_on=>wwv_flow_imp.dz('20261126100125Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(13209701567742775432)
,p_region_id=>wwv_flow_imp.id(15284244900641268004)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'EMPLOYEE_NAME'
,p_sub_title_adv_formatting=>true
,p_sub_title_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<b>PORT ID:</b> &PORT_ID.  &nbsp  &nbsp &nbsp  &nbsp',
'<b>Country:</b>  &COUNTRY. <BR>',
''))
,p_body_adv_formatting=>true
,p_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<b> Initial Gross Amount USD:         </b> &INITIAL_GROSS_AMOUNT_USD.  <br>',
'<b> Payroll Corrections USD:          </b> &PAYROLL_CORRECTIONS_USD. <br>',
'<b> Write-Off USD:                    </b> &NOT_RECOVERABLE_USD. <Br>',
'<b> Payroll Cumulative Recovery USD:  </b> &PAYROLL_CUMULATIVE_RECOVERY_USD. <BR>',
'<b> Remaining Gross Amount USD:       </b> &REMAINING_GROSS_AMOUNT_USD.',
''))
,p_second_body_adv_formatting=>true
,p_second_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<b> Payroll Status: </b> &PAYROLL_STATUS. <br>',
'<b>Overpayment Date:</b> &OVERPAYMENT_DATE.'))
,p_media_adv_formatting=>false
,p_pk1_column_name=>'PORT_ID'
,p_updated_on=>wwv_flow_imp.dz('20261113101421Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(13209702134600775436)
,p_card_id=>wwv_flow_imp.id(13209701567742775432)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_static_id=>'action'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&PORT_ID.'
,p_updated_on=>wwv_flow_imp.dz('20260928131139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13209700907608775414)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15858960634537805895)
,p_button_name=>'CREATE_NEW_INCIDENT'
,p_static_id=>'new'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create New Incident'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:RR,2::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20260928131138Z')
,p_updated_on=>wwv_flow_imp.dz('20260928131138Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12803160601906081668)
,p_button_sequence=>10
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--gapLeft'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Reset'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_grid_column=>2
,p_created_on=>wwv_flow_imp.dz('20261105120730Z')
,p_updated_on=>wwv_flow_imp.dz('20261105121405Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12803160722366081669)
,p_name=>'Reset Facet'
,p_static_id=>'reset-facet'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(12803160601906081668)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20261105120730Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132323Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803160869677081670)
,p_event_id=>wwv_flow_imp.id(12803160722366081669)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'Clear'
,p_static_id=>'clear'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_ENTITY,P5_COUNTRY,P5_STATUS,P5_OWNER,P5_AGING_CATEGORY,P5_SEARCH,P5_YEAR'
,p_created_on=>wwv_flow_imp.dz('20261105120730Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132323Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803161102806081673)
,p_event_id=>wwv_flow_imp.id(12803160722366081669)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'clear aging'
,p_static_id=>'native-clear'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_AGING_CATEGORY'
,p_created_on=>wwv_flow_imp.dz('20261105130508Z')
,p_updated_on=>wwv_flow_imp.dz('20261105131132Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803161266349081674)
,p_event_id=>wwv_flow_imp.id(12803160722366081669)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261105131304Z')
,p_updated_on=>wwv_flow_imp.dz('20261105131304Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Audit Logs'
,p_alias=>'AUDIT-LOGS'
,p_step_title=>'Audit Logs'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#audit .a-GV-w-hdr{',
'    overflow: auto !important;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20260929091347Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126113100Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15819820010199129685)
,p_plug_name=>'Audit'
,p_static_id=>'audit'
,p_region_name=>'audit'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--removeHeader js-removeLandmark:margin-top-none:margin-bottom-none'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'FUNC_BODY_RETURNING_SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_SQL CLOB;',
'BEGIN',
'V_sQL := q''{',
'    select ',
'    AUDIT_ID,',
'    PORT_ID,',
'    ENTITY_ID,',
'    FIELD,',
'    OLD_VALUE,',
'    NEW_VALUE,',
'    CHANGED_BY,',
'    to_char(a.CHANGED_ON, ''YYYY-MM-DD HH24:MI:SS.FF3'') CHANGED_ON,',
'    CASE',
'        WHEN a.entity_name = ''PORT_TRANSACTION'' THEN',
'            ''Transaction id: '' || a.entity_id',
'        WHEN a.entity_name = ''PORT_ACTION'' THEN',
'            ''Action id: '' || a.entity_id',
'        ELSE',
'            ''PORT Incident: '' || a.port_id',
'    END AS record_description from port_audit_log a',
'    WHERE 1=1 V_FILTER',
'    ORDER BY CHANGED_ON DESC ',
'    }'';',
'V_sQL := REPLACE(V_SQL,''V_FILTER'', :P6_FILTER);',
'RETURN V_SQL;',
'END;'))
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P6_FILTER'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20260929110623Z')
,p_updated_on=>wwv_flow_imp.dz('20260929123350Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822205767129707)
,p_name=>'AUDIT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'AUDIT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Audit Id'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822767128129713)
,p_name=>'CHANGED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHANGED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Changed By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>2000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822844107129714)
,p_name=>'CHANGED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHANGED_ON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Changed On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>23
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822379448129709)
,p_name=>'ENTITY_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ENTITY_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Entity Id'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>30
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822501051129710)
,p_name=>'FIELD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FIELD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Field'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>400
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822646432129712)
,p_name=>'NEW_VALUE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NEW_VALUE'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'New Value'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822549094129711)
,p_name=>'OLD_VALUE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'OLD_VALUE'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Old Value'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822333606129708)
,p_name=>'PORT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Port Id'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>20
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(15819822958064129715)
,p_name=>'RECORD_DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECORD_DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Record Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>55
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112112Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(15819822137563129706)
,p_internal_uid=>3016672799447113634
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function (config) {',
'    var $ = apex.jQuery,',
'        toolbarData = $.apex.interactiveGrid.copyDefaultToolbar(),',
'        toolbarGroup = toolbarData.toolbarFind("actions3");',
'',
'    toolbarGroup.controls.push({',
'        type: "BUTTON",',
'        action: "show-download-dialog",',
'        icon: "fa fa-download-alt",',
'        iconBeforeLabel: true,',
'        label: "Download"',
'    });',
'',
'    config.toolbarData = toolbarData;',
'',
'    return config;',
'}'))
,p_updated_on=>wwv_flow_imp.dz('20260929115302Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(13228308734465752798)
,p_interactive_grid_id=>wwv_flow_imp.id(15819822137563129706)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20260929112436Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(13228308805871752798)
,p_report_id=>wwv_flow_imp.id(13228308734465752798)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228309310672752802)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(15819822205767129707)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228310195901752804)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(15819822333606129708)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>64
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228311051833752806)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(15819822379448129709)
,p_is_visible=>false
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228311995520752808)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(15819822501051129710)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>268
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228312843844752809)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(15819822549094129711)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>149.5
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228313815680752811)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(15819822646432129712)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>278
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228314654320752812)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(15819822767128129713)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>246
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228315579795752814)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(15819822844107129714)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>200
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13228316497596752816)
,p_view_id=>wwv_flow_imp.id(13228308805871752798)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(15819822958064129715)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>142.4792
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13227935498480458267)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260929091347Z')
,p_updated_on=>wwv_flow_imp.dz('20260929091347Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15819823051553129716)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260929120541Z')
,p_updated_on=>wwv_flow_imp.dz('20260929120635Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15819823570281129721)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(15819823051553129716)
,p_button_name=>'APPLY_FILTER'
,p_static_id=>'apply-filter'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>2084305881903810008
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Filter'
,p_icon_css_classes=>'fa-funnel'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260929121421Z')
,p_updated_on=>wwv_flow_imp.dz('20260929122004Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13228507328133582674)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(15819823051553129716)
,p_button_name=>'CLEAR_FILTER'
,p_static_id=>'clear-filter'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--gapTop'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Clear Filter'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260929123812Z')
,p_updated_on=>wwv_flow_imp.dz('20260929123830Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15819823369407129719)
,p_name=>'P6_CHANGED_BY'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15819823051553129716)
,p_prompt=>'Changed By'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct d, r from',
'(SELECT DISTINCT CREATED_BY D, CREATED_BY R FROM PORT',
'UNION',
'SELECT DISTINCT CHANGED_BY D, CHANGED_BY R FROM PORT_AUDIT_LOG)'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260929120541Z')
,p_updated_on=>wwv_flow_imp.dz('20260929121141Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15819823665616129722)
,p_name=>'P6_FILTER'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260929123047Z')
,p_updated_on=>wwv_flow_imp.dz('20260929123849Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15819823146338129717)
,p_name=>'P6_PORT_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15819823051553129716)
,p_prompt=>'Port Id'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PORT_ID D, PORT_ID R ',
'FROM PORT order by to_number(port_id) desc'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All'
,p_cSize=>30
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'STARTS_WITH',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260929120541Z')
,p_updated_on=>wwv_flow_imp.dz('20260929121317Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13228507359331582675)
,p_name=>'On Clear filter'
,p_static_id=>'on-clear-filter'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13228507328133582674)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20260929123812Z')
,p_updated_on=>wwv_flow_imp.dz('20260929123812Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13228507517893582676)
,p_event_id=>wwv_flow_imp.id(13228507359331582675)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-clear'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P6_PORT_ID,P6_CHANGED_BY,P6_FILTER'
,p_created_on=>wwv_flow_imp.dz('20260929123812Z')
,p_updated_on=>wwv_flow_imp.dz('20260929123812Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13228507593323582677)
,p_event_id=>wwv_flow_imp.id(13228507359331582675)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260929123812Z')
,p_updated_on=>wwv_flow_imp.dz('20260929123812Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13228507194416582673)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Initialization'
,p_static_id=>'initialization'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_FILTER CLOB;',
'BEGIN',
'    IF :P6_PORT_ID IS NOT NULL THEN',
'        V_FILTER := ''AND PORT_ID =''|| :P6_PORT_ID;',
'    END IF;',
'',
'    IF :P6_CHANGED_BY IS NOT NULL THEN',
'        V_FILTER := V_FILTER || ''AND CHANGED_BY =UPPER('''''' || :P6_CHANGED_BY ||'''''')'';',
'    END IF;',
'    :P6_FILTER := V_FILTER;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>425357856300566601
,p_created_on=>wwv_flow_imp.dz('20260929123047Z')
,p_updated_on=>wwv_flow_imp.dz('20261126113100Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Recovery Dashboard'
,p_alias=>'RECOVERY-DASHBOARD'
,p_step_title=>'Recovery Dashboard'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* =========================================',
'   DASHBOARD LAYOUT',
'   ========================================= */',
'',
'#parent_region {',
'  margin-top: 25px;',
'}',
'',
'#current-workload .a-CardView-items {',
'  display: grid;',
'  grid-template-columns: repeat(3, minmax(0, 1fr));',
'  gap: 20px;',
'  padding: 0;',
'}',
'',
'#current-workload .a-CardView-item {',
'  min-width: 0;',
'  margin: 0;',
'',
unistr('  /* Default: Open Cases \2014 blue */'),
'  --tile-color: #286ea7;',
'  --tile-bg: #eff6ff;',
'  --icon-bg: #e5effa;',
'}',
'',
'/* =========================================',
unistr('   COLOURS \2014 MATCH THE CURRENT TILE ORDER'),
'   ========================================= */',
'',
unistr('/* 1. Open Cases \2014 blue */'),
'#current-workload .a-CardView-item:nth-child(1) {',
'  --tile-color: #286ea7;',
'  --tile-bg: #eff6ff;',
'  --icon-bg: #e5effa;',
'}',
'',
unistr('/* 2. No Action in 30 Days \2014 very light pink */'),
'#current-workload .a-CardView-item:nth-child(2) {',
'  --tile-color: #bd6486;',
'  --tile-bg: #fff5f8;',
'  --icon-bg: #fce5ee;',
'}',
'',
unistr('/* 3. Recovery Rate \2014 gold */'),
'#current-workload .a-CardView-item:nth-child(3) {',
'  --tile-color: #b66b09;',
'  --tile-bg: #fff6e7;',
'  --icon-bg: #fff0d5;',
'}',
'',
unistr('/* 4. Amount Recovered \2014 purple */'),
'#current-workload .a-CardView-item:nth-child(4) {',
'  --tile-color: #7952b3;',
'  --tile-bg: #f5efff;',
'  --icon-bg: #eee5fa;',
'}',
'',
unistr('/* 5. Outstanding Balance \2014 green */'),
'#current-workload .a-CardView-item:nth-child(5) {',
'  --tile-color: #16805a;',
'  --tile-bg: #eaf8f1;',
'  --icon-bg: #def3e8;',
'}',
'',
unistr('/* 6. Write-Off Amount \2014 grey */'),
'#current-workload .a-CardView-item:nth-child(6) {',
'  --tile-color: #64748b;',
'  --tile-bg: #f3f4f6;',
'  --icon-bg: #e5e7eb;',
'}',
'',
unistr('/* 7. Pending Write-Off Approvals \2014 light orange */'),
'#current-workload .a-CardView-item:nth-child(7) {',
'  --tile-color: #c76a16;',
'  --tile-bg: #fff4e8;',
'  --icon-bg: #ffe5c7;',
'}',
'',
unistr('/* 8. High Aging Cases \2014 red */'),
'#current-workload .a-CardView-item:nth-child(8) {',
'  --tile-color: #c62828;',
'  --tile-bg: #fff0f0;',
'  --icon-bg: #ffdddd;',
'}',
'',
'/* =========================================',
'   CARD APPEARANCE',
'   ========================================= */',
'',
'#current-workload .a-CardView {',
'  height: 100%;',
'  min-height: 210px;',
'  overflow: hidden;',
'  border: 1px solid #dce5ee;',
'  border-top: 5px solid var(--tile-color);',
'  border-radius: 16px;',
'  background: linear-gradient(',
'    135deg,',
'    var(--tile-bg) 0%,',
'    #ffffff 100%',
'  );',
'  box-shadow: 0 5px 18px rgb(20 45 75 / 8%);',
'  transition: box-shadow 180ms ease;',
'}',
'',
'#current-workload .a-CardView:hover {',
'  box-shadow: 0 9px 24px rgb(20 45 75 / 13%);',
'}',
'',
'#current-workload .a-CardView:focus-within {',
'  outline: 3px solid #2463a5;',
'  outline-offset: 3px;',
'}',
'',
'/* =========================================',
'   TITLES, VALUES AND DESCRIPTIONS',
'   ========================================= */',
'',
'#current-workload .a-CardView-header {',
'  padding: 22px 24px 8px;',
'}',
'',
'#current-workload .a-CardView-title {',
'  color: #334c64;',
'  font-size: 14px;',
'  font-weight: 700;',
'  line-height: 1.4;',
'}',
'',
'#current-workload .a-CardView-subTitle,',
'#current-workload .a-CardView-subtitle {',
'  margin-top: 6px;',
'  color: #142f48;',
'  font-size: clamp(20px, 1.65vw, 28px);',
'  font-weight: 700;',
'  line-height: 1.25;',
'  font-variant-numeric: tabular-nums;',
'  overflow-wrap: anywhere;',
'}',
'',
'#current-workload .a-CardView-body {',
'  padding: 8px 24px 24px;',
'}',
'',
'#current-workload .a-CardView-mainContent {',
'  color: #52677c;',
'  font-size: 14px;',
'  line-height: 1.6;',
'  hyphens: none;',
'  word-break: normal;',
'  overflow-wrap: break-word;',
'}',
'',
'/* =========================================',
'   MATCHING ICON COLOURS',
'   Does not override the icon font.',
'   ========================================= */',
'',
'#current-workload .a-CardView-iconWrap {',
'  background: var(--icon-bg) !important;',
'  color: var(--tile-color) !important;',
'  border-radius: 12px;',
'}',
'',
'#current-workload .a-CardView-icon,',
'#current-workload .a-CardView-icon::before {',
'  color: var(--tile-color) !important;',
'  background: transparent !important;',
'}',
'',
'/* =========================================',
'   HERO BANNER',
'   ========================================= */',
'',
'#recovery-hero {',
'  margin: 16px 0 22px;',
'  overflow: hidden;',
'  border: 0;',
'  border-radius: 16px;',
'  background: linear-gradient(',
'    115deg,',
'    #15324e 0%,',
'    #235a8a 58%,',
'    #168681 100%',
'  );',
'  box-shadow: 0 10px 24px rgb(22 50 79 / 18%);',
'}',
'',
'#recovery-hero .t-Region-body {',
'  padding: 27px 30px;',
'  color: #ffffff;',
'  background: transparent;',
'}',
'',
'#recovery-hero h2 {',
'  margin: 0 0 8px;',
'  color: #ffffff;',
'  font-size: 25px;',
'  line-height: 1.3;',
'}',
'',
'#recovery-hero p {',
'  max-width: 820px;',
'  margin: 0;',
'  color: rgb(255 255 255 / 86%);',
'  line-height: 1.55;',
'}',
'',
'/* =========================================',
'   FILTERS AND SUMMARY CHART',
'   ========================================= */',
'',
'#summary-filters,',
'#recovery-summary {',
'  border: 1px solid #dbe5ed;',
'  border-radius: 14px;',
'  background: #ffffff;',
'  box-shadow: 0 5px 14px rgb(17 53 84 / 8%);',
'}',
'',
'#summary-filters .t-Region-body {',
'  padding: 16px 20px;',
'  background: #f6f9fc;',
'}',
'',
'#apply-summary-filters {',
'  min-width: 140px;',
'  border-radius: 8px;',
'  box-shadow: 0 4px 10px rgb(35 90 138 / 22%);',
'}',
'',
'#recovery-summary {',
'  margin-top: 24px;',
'}',
'',
'#recovery-summary .t-Region-header {',
'  padding: 17px 22px;',
'  border-bottom: 1px solid #e6edf3;',
'}',
'',
'#recovery-summary .t-Region-title {',
'  color: #15324e;',
'  font-weight: 700;',
'}',
'',
'/* =========================================',
'   ACTION REMINDER',
'   ========================================= */',
'',
'#summary-guidance {',
'  margin-top: 20px;',
'  border: 1px solid #f1d48a;',
'  border-left: 5px solid #e69b20;',
'  border-radius: 12px;',
'  background: #fff9e9;',
'}',
'',
'#summary-guidance .t-Region-body {',
'  padding: 16px 20px;',
'  color: #5f460d;',
'  background: transparent;',
'  line-height: 1.5;',
'}',
'',
'/* =========================================',
'   RESPONSIVE LAYOUT',
'   ========================================= */',
'',
'@media (max-width: 1000px) {',
'  #current-workload .a-CardView-items {',
'    grid-template-columns: repeat(2, minmax(0, 1fr));',
'  }',
'}',
'',
'@media (max-width: 620px) {',
'  #current-workload .a-CardView-items {',
'    grid-template-columns: 1fr;',
'  }',
'',
'  #current-workload .a-CardView {',
'    min-height: 180px;',
'  }',
'',
'  #recovery-hero .t-Region-body {',
'    padding: 22px;',
'  }',
'}',
'',
'@media (prefers-reduced-motion: reduce) {',
'  #current-workload .a-CardView {',
'    transition: none;',
'  }',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'23'
,p_created_on=>wwv_flow_imp.dz('20261112062244Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130120413Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12887953982138722186)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261112062244Z')
,p_updated_on=>wwv_flow_imp.dz('20261112062244Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803163438267081696)
,p_plug_name=>'Current workload'
,p_static_id=>'current-workload'
,p_region_name=>'current-workload'
,p_parent_plug_id=>wwv_flow_imp.id(12890636247772233850)
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2074200852440250129
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ''Open Cases'' as metric_name,',
'       TO_CHAR(count(*)) as metric_value,',
'       ''Cases currently requiring recovery work'' as metric_detail,',
'       ''fa-folder-open-o'' as icon_class',
'  from port p ',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'       and nvl(p.payroll_status, ''Open'') not like ''Closed%''',
'',
'union all',
'',
'select ''No Update in 30 Days'',',
'       to_char(count(*)) as metric_value,',
'       ''Open cases with no recorded update for over 30 days'' as metric_detail,',
'       ''fa-calendar-times-o'' as icon_class',
'  from port p inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  LEFT JOIN (',
'        SELECT port_id,',
'               MAX(updated_on) AS last_updated_on',
'        FROM (',
'            SELECT port_id, updated_on FROM port',
'            UNION ALL',
'            SELECT port_id, updated_on FROM port_action',
'            UNION ALL',
'            SELECT port_id, updated_on FROM port_transaction WHERE nvl(is_void, ''N'') != ''Y''',
'            ) ',
'        GROUP BY port_id) ',
'     LAST_UP ON P.PORT_ID = LAST_UP.PORT_ID',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'       and nvl(p.payroll_status, ''Open'') not like ''Closed%''',
'       AND nvl(LAST_UP.last_updated_on, p.created_on) < trunc(sysdate) - 30',
'   ',
'union all',
'',
'select ''Recovery Rate (%)'',',
'to_char(round(',
'    nvl(',
'        100 * (sum(nvl(ptb.PAYROLL_CUMULATIVE_RECOVERY_USD, 0)))',
'            / nullif(sum(nvl(ptb.PAYROLL_CUMULATIVE_RECOVERY_USD, 0)) + sum(nvl(REMAINING_GROSS_AMOUNT_USD, 0)), 0), 0), 1),''999G999G999G999G990D00'') as metric_value,',
'       ''Percentage of the total recovered and outstanding amount that has been recovered, excluding write-offs.'' as metric_detail,',
'       ''fa-line-chart'' as icon_class',
'  from port p',
'  left join port_transaction_balance ptb on ptb.port_id = p.port_id',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'',
'union all',
'',
'select ''Amount Recovered USD'',',
'       TO_CHAR(round(nvl(sum(ptb.PAYROLL_CUMULATIVE_RECOVERY_USD), 0), 2),''999G999G999G999G990D00'') as metric_value,',
'       ''Amoune recovered till date'' as metric_detail,',
'       ''fa-check'' as icon_class',
'  from port p',
'  left join port_transaction_balance ptb on ptb.port_id = p.port_id',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'',
'union all',
'',
'select ''Outstanding Balance USD'',',
'       TO_CHAR(round(nvl(sum(ptb.remaining_gross_amount_usd), 0), 2),''999G999G999G999G990D00'') as metric_value,',
'       ''Outstanding balance across open cases'' as metric_detail,',
'       ''fa-usd'' as icon_class',
'  from port p',
'  left join port_transaction_balance ptb on ptb.port_id = p.port_id',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'       and nvl(p.payroll_status, ''Open'') not like ''Closed%''',
'',
'union all',
'',
'select ''Write-Off Amount USD'',',
'       TO_CHAR(round(nvl(sum(ptb.NOT_RECOVERABLE_USD), 0), 2),''999G999G999G999G990D00'') as metric_value,',
'       ''Amoune written-off till date'' as metric_detail,',
'       ''fa-check'' as icon_class',
'  from port p',
'  left join port_transaction_balance ptb on ptb.port_id = p.port_id',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'',
'union all',
'',
'',
'select ''Pending Write-Off Approvals'',',
'       to_char(count(*)) as metric_value,',
'       ''Write-offs awaiting manager review'' as metric_detail,',
'       ''fa-clock-o'' as icon_class',
'  from port_transaction t',
'  join port p on p.port_id = t.port_id',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'       and t.manager_approval_status = ''Awaiting Approval''',
'       and nvl(t.is_void, ''N'') = ''N''',
'',
'union all',
'',
'select ''High Aging Cases (90+ Days)'',',
'       to_char(count(p.port_id)) as metric_value,',
'       ''Open cases requiring urgent recovery attention'' as metric_detail,',
'       ''fa-exclamation-triangle'' as icon_class',
'  from port p',
'  inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries) c on p.country = c.country',
'  where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'       and nvl(p.payroll_status, ''Open'') not like ''Closed%''',
'       and nvl(p.aging, 0) >= 90',
'',
'',
''))
,p_lazy_loading=>true
,p_plug_source_type=>'NATIVE_CARDS'
,p_ajax_items_to_submit=>'P7_HUB,P7_COUNTRY,P7_REGION,P7_YEAR'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_created_on=>wwv_flow_imp.dz('20261112081329Z')
,p_updated_on=>wwv_flow_imp.dz('20261123100924Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(12803163531657081697)
,p_region_id=>wwv_flow_imp.id(12803163438267081696)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'METRIC_NAME'
,p_sub_title_adv_formatting=>true
,p_sub_title_html_expr=>'&METRIC_VALUE.'
,p_body_adv_formatting=>true
,p_body_html_expr=>'&METRIC_DETAIL.'
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'DYNAMIC_CLASS'
,p_icon_class_column_name=>'ICON_CLASS'
,p_icon_css_classes=>'fa'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_pk1_column_name=>'METRIC_NAME'
,p_updated_on=>wwv_flow_imp.dz('20261112090351Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803162203160081684)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112065500Z')
,p_updated_on=>wwv_flow_imp.dz('20261112065651Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12890636247772233850)
,p_plug_name=>'Parent Region'
,p_static_id=>'new'
,p_region_name=>'parent_region'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112090645Z')
,p_updated_on=>wwv_flow_imp.dz('20261113081741Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12887954672075722342)
,p_plug_name=>'Incident Recovery Summary'
,p_static_id=>'recovery-summary'
,p_region_name=>'recovery-summary'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_grid_column_span=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261112062246Z')
,p_updated_on=>wwv_flow_imp.dz('20261130120413Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(12887954960188722348)
,p_region_id=>wwv_flow_imp.id(12887954672075722342)
,p_chart_type=>'donut'
,p_height=>'400'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function( options ){',
'  options.dataLabel = function(dataContext) {',
'    return dataContext.seriesData.name + '': '' + Math.round(dataContext.value / dataContext.totalValue * 100) + ''%'';',
'  };',
'  return options;',
'}'))
,p_created_on=>wwv_flow_imp.dz('20261112062246Z')
,p_updated_on=>wwv_flow_imp.dz('20261130120413Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(12887955442050722351)
,p_chart_id=>wwv_flow_imp.id(12887954960188722348)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Incidents'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select recovery_status, count(*) as incident_count',
'  from (',
'    select p.port_id,',
'           case',
'             when p.payroll_status like ''Closed%'' then ''Closed''',
'             when not exists (select 1 from port_action a where a.port_id = p.port_id) then ''Not yet actioned''',
'             else ''In progress''',
'           end as recovery_status',
'      from port p inner join (SELECT DISTINCT COUNTRY, HUB FROM md_Countries)  c on p.country = c.country',
'     where nvl(p.is_void_flag, ''N'') != ''Y''',
'       and (:P7_COUNTRY is null or p.country = :P7_COUNTRY)',
'       and (:P7_HUB is null or c.hub = :P7_HUB)',
'       and (:P7_REGION is null or p.region = :P7_REGION)',
'       AND FY_YEAR = :P7_YEAR',
'  )',
' group by recovery_status',
' order by case recovery_status',
'            when ''Closed'' then 1',
'            when ''In progress'' then 2',
'            when ''Not yet actioned'' then 3',
'          end'))
,p_ajax_items_to_submit=>'P7_HUB,P7_COUNTRY,P7_REGION,P7_YEAR'
,p_series_type=>'donut'
,p_items_value_column_name=>'INCIDENT_COUNT'
,p_items_label_column_name=>'RECOVERY_STATUS'
,p_items_label_rendered=>true
,p_items_label_position=>'outsideSlice'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261112062246Z')
,p_updated_on=>wwv_flow_imp.dz('20261130120413Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12803162665282081688)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(12803162203160081684)
,p_button_name=>'FILTER'
,p_static_id=>'filter'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>2084305881903810008
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Filter'
,p_icon_css_classes=>'fe-funnel'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>1
,p_created_on=>wwv_flow_imp.dz('20261112070921Z')
,p_updated_on=>wwv_flow_imp.dz('20261112074912Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12803162772027081689)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(12803162203160081684)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset Filter'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-box-arrow-in-west'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
,p_created_on=>wwv_flow_imp.dz('20261112071845Z')
,p_updated_on=>wwv_flow_imp.dz('20261112073232Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803162482614081686)
,p_name=>'P7_COUNTRY'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(12803162203160081684)
,p_prompt=>'Country'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT country FROM MD_COUNTRIES',
'WHERE country IS NOT NULL ',
'AND REGION = NVL(:P7_REGION, REGION )',
'AND HUB = NVL(:P7_HUB, HUB)'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All'
,p_lov_cascade_parent_items=>'P7_REGION,P7_HUB'
,p_ajax_items_to_submit=>'P7_REGION,P7_HUB'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_colspan=>3
,p_grid_label_column_span=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112065500Z')
,p_updated_on=>wwv_flow_imp.dz('20261112074925Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803162570278081687)
,p_name=>'P7_HUB'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(12803162203160081684)
,p_prompt=>'HUB'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT HUB D, HUB R FROM MD_COUNTRIES',
'WHERE HUB IS NOT NULL AND REGION = NVL(:P7_REGION, REGION )',
'ORDER BY D'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All'
,p_lov_cascade_parent_items=>'P7_REGION'
,p_ajax_items_to_submit=>'P7_REGION'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_grid_label_column_span=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112070545Z')
,p_updated_on=>wwv_flow_imp.dz('20261112074648Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803162302147081685)
,p_name=>'P7_REGION'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(12803162203160081684)
,p_prompt=>'Region'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT REGION D, REGION R FROM MD_COUNTRIES',
'WHERE REGION IS NOT NULL AND UPPER(REGION) != ''GLOBAL''',
'ORDER BY D'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'All'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_grid_label_column_span=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112065500Z')
,p_updated_on=>wwv_flow_imp.dz('20261112073232Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803163136933081693)
,p_name=>'P7_YEAR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(12803162203160081684)
,p_prompt=>'Year'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT FY_YEAR D, FY_YEAR R ',
'FROM PORT',
'ORDER BY D DESC'))
,p_cHeight=>1
,p_colspan=>2
,p_grid_label_column_span=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112073232Z')
,p_updated_on=>wwv_flow_imp.dz('20261112075350Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12803162818533081690)
,p_name=>'Reset button'
,p_static_id=>'reset-button'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(12803162772027081689)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20261112071846Z')
,p_updated_on=>wwv_flow_imp.dz('20261112073018Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803162945728081691)
,p_event_id=>wwv_flow_imp.id(12803162818533081690)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-clear'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P7_REGION,P7_HUB,P7_COUNTRY'
,p_created_on=>wwv_flow_imp.dz('20261112071846Z')
,p_updated_on=>wwv_flow_imp.dz('20261112071846Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803163046449081692)
,p_event_id=>wwv_flow_imp.id(12803162818533081690)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261112073018Z')
,p_updated_on=>wwv_flow_imp.dz('20261112073018Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'All Incidents'
,p_alias=>'ALL-INCIDENTS'
,p_step_title=>'All Incidents'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-GV-w-hdr{',
'    overflow: auto !important;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261006121128Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126110842Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13228510255826582704)
,p_plug_name=>'Actions'
,p_static_id=>'actions'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261006122716Z')
,p_updated_on=>wwv_flow_imp.dz('20261006122716Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13334835801286534374)
,p_plug_name=>'All Incidents'
,p_static_id=>'all-incidents'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select P.PORT_ID,',
'       P.AGING,',
'       P.AGING_CATEGORY,',
'       P.COMMENTS,',
'       P.COUNTRY,',
'       P.CROSS_TAX_YEAR_NET_AMOUNT,',
'       P.CURRENCY,',
'       P.EMPLOYEE_AGREEMENT_DATE,',
'       P.EMPLOYEE_EMAIL_ADDRESS,',
'       P.EMPLOYEE_ID,',
'       P.EMPLOYEE_NAME,',
'       P.EMPLOYEE_STATUS,',
'       P.FY_YEAR,',
'       P.HIRE_DATE,',
'       P.HR_LETTER_SENT_FLAG,',
'       P.INFORMED_LEGAL_FLAG,',
'       P.IS_401K,',
'       P.IS_VOID_COMMENTS,',
'       P.IS_VOID_FLAG,',
'       P.OVERPAYMENT_DATE,',
'       P.OVERPAYMENT_TYPE,',
'       P.PAYROLL_STATUS,',
'       P.PERSONAL_EMAIL_ADDRESS,',
'       P.REGION,',
'       P.REPORT_REFERENCE,',
'       P.SOURCE,',
'       P.TERMINATION_DATE,',
'       P.INITIAL_GROSS_AMOUNT_LC,',
'       P.ENTITY ,',
'       P.CREATED_BY,',
'       P.CREATED_ON,',
'       P.UPDATED_BY,',
'       P.UPDATED_ON,',
'       P.COMPENSATION_ANALYST_EMAIL,',
'       P.INITIAL_GROSS_AMOUNT_USD,',
'       P.CURRENCY_CODE,',
'       P.EX_RATE,',
'       PTB.NOT_RECOVERABLE_LC, PTB.PAYROLL_CUMULATIVE_RECOVERY_LC, PTB.PAYROLL_CORRECTIONS_LC, PTB.REMAINING_GROSS_AMOUNT_LC,',
'       PTB.NOT_RECOVERABLE_USD, PTB.PAYROLL_CUMULATIVE_RECOVERY_USD, PTB.PAYROLL_CORRECTIONS_USD, ',
'       ROUND(PTB.REMAINING_GROSS_AMOUNT_USD,5) REMAINING_GROSS_AMOUNT_USD',
'',
'  from PORT P',
'  left join PORT_TRANSACTION_BALANCE PTB ON P.PORT_ID = PTB.PORT_ID',
''))
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_on=>wwv_flow_imp.dz('20261126110842Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334839545616534508)
,p_name=>'AGING'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'AGING'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Aging'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>40
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080305Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334840541731534509)
,p_name=>'AGING_CATEGORY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'AGING_CATEGORY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Aging Category'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334841546657534511)
,p_name=>'COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334870457425534560)
,p_name=>'COMPENSATION_ANALYST_EMAIL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMPENSATION_ANALYST_EMAIL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Compensation Analyst Email'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>350
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080147Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334842575467534512)
,p_name=>'COUNTRY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COUNTRY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Country'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334866519061534552)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Created By'
,p_display_sequence=>310
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122301Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334867479040534555)
,p_name=>'CREATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Created On'
,p_display_sequence=>320
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122301Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334843618137534514)
,p_name=>'CROSS_TAX_YEAR_NET_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CROSS_TAX_YEAR_NET_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Cross Tax Year Net Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334844590511534516)
,p_name=>'CURRENCY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Currency'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334872526893534563)
,p_name=>'CURRENCY_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Currency Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>370
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334845555257534519)
,p_name=>'EMPLOYEE_AGREEMENT_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_AGREEMENT_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Employee Agreement Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334846541033534520)
,p_name=>'EMPLOYEE_EMAIL_ADDRESS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_EMAIL_ADDRESS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Employee Email Address'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106075929Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334847585597534522)
,p_name=>'EMPLOYEE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_ID'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Employee Id'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334848583148534524)
,p_name=>'EMPLOYEE_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Employee Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106075826Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334849555952534525)
,p_name=>'EMPLOYEE_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Employee Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121129Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(12851283370990908056)
,p_name=>'ENTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ENTITY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Entity'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>470
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261125132429Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334873485005534565)
,p_name=>'EX_RATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EX_RATE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Ex Rate'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>380
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334850445845534527)
,p_name=>'FY_YEAR'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FY_YEAR'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'FY Year'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>6
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121346Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334851533424534528)
,p_name=>'HIRE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'HIRE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Hire Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334852441242534530)
,p_name=>'HR_LETTER_SENT_FLAG'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'HR_LETTER_SENT_FLAG'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'HR Letter Sent?'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>170
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>1
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080202Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334853452639534532)
,p_name=>'INFORMED_LEGAL_FLAG'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INFORMED_LEGAL_FLAG'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Informed Legal?'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>180
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122150Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334865514764534551)
,p_name=>'INITIAL_GROSS_AMOUNT_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INITIAL_GROSS_AMOUNT_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Initial Gross Amount LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>300
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080028Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334871492952534562)
,p_name=>'INITIAL_GROSS_AMOUNT_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INITIAL_GROSS_AMOUNT_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Initial Gross Amount USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>360
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112114800Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334854531821534533)
,p_name=>'IS_401K'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_401K'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Is 401K?'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>190
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080226Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334855514871534535)
,p_name=>'IS_VOID_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_VOID_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Is Void Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>200
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334856449565534536)
,p_name=>'IS_VOID_FLAG'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_VOID_FLAG'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Is Void Flag'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>210
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510475659582706)
,p_name=>'NOT_RECOVERABLE_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NOT_RECOVERABLE_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Not Recoverable LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>390
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080337Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510904469582710)
,p_name=>'NOT_RECOVERABLE_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NOT_RECOVERABLE_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Not Recoverable USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>430
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112114800Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334857502767534538)
,p_name=>'OVERPAYMENT_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'OVERPAYMENT_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Overpayment Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>220
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334858459466534540)
,p_name=>'OVERPAYMENT_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'OVERPAYMENT_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Overpayment Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>230
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'SQL_QUERY'
,p_filter_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''OVERPAYMENT_TYPE''',
'ORDER BY D'))
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106075534Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510726502582708)
,p_name=>'PAYROLL_CORRECTIONS_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYROLL_CORRECTIONS_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Payroll Corrections LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>410
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080337Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228511117829582712)
,p_name=>'PAYROLL_CORRECTIONS_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYROLL_CORRECTIONS_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Payroll Corrections USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>450
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112114800Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510586293582707)
,p_name=>'PAYROLL_CUMULATIVE_RECOVERY_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYROLL_CUMULATIVE_RECOVERY_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Payroll Cumulative Recovery LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>400
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080337Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510979644582711)
,p_name=>'PAYROLL_CUMULATIVE_RECOVERY_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYROLL_CUMULATIVE_RECOVERY_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Payroll Cumulative Recovery USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>440
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112114800Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334859484865534541)
,p_name=>'PAYROLL_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYROLL_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Payroll Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>240
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334860441341534543)
,p_name=>'PERSONAL_EMAIL_ADDRESS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PERSONAL_EMAIL_ADDRESS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Personal Email Address'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>250
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106075954Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334838614765534506)
,p_name=>'PORT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'PORT ID'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>30
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006121228Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334861525662534544)
,p_name=>'REGION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REGION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Region'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>260
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510774856582709)
,p_name=>'REMAINING_GROSS_AMOUNT_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REMAINING_GROSS_AMOUNT_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Remaining Gross Amount LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>420
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080337Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228511184966582713)
,p_name=>'REMAINING_GROSS_AMOUNT_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REMAINING_GROSS_AMOUNT_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Remaining Gross Amount USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>460
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112114800Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334862496097534546)
,p_name=>'REPORT_REFERENCE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REPORT_REFERENCE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Report Reference'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>270
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334863487021534548)
,p_name=>'SOURCE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SOURCE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Source'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>280
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'SQL_QUERY'
,p_filter_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''SOURCE''',
'ORDER BY D'))
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106075602Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334864442448534549)
,p_name=>'TERMINATION_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TERMINATION_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Termination Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>290
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121130Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334868518944534556)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Updated By'
,p_display_sequence=>330
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122302Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334869495591534558)
,p_name=>'UPDATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Updated On'
,p_display_sequence=>340
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122302Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(13334835896144534478)
,p_internal_uid=>531686558028518406
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SET'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:RESET'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261126110842Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(13334836634436534488)
,p_interactive_grid_id=>wwv_flow_imp.id(13334835896144534478)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_rows_per_page=>25
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261126110842Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(13334836660129534490)
,p_report_id=>wwv_flow_imp.id(13334836634436534488)
,p_view_type=>'GRID'
,p_stretch_columns=>false
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(12871766652866777803)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(12851283370990908056)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>290
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334708637003235865)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>38
,p_column_id=>wwv_flow_imp.id(13228510475659582706)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>131
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334709517683235869)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>39
,p_column_id=>wwv_flow_imp.id(13228510586293582707)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>193
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334710402257235870)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>40
,p_column_id=>wwv_flow_imp.id(13228510726502582708)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>149
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334711322658235872)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>41
,p_column_id=>wwv_flow_imp.id(13228510774856582709)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>175
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334712194008235873)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>42
,p_column_id=>wwv_flow_imp.id(13228510904469582710)
,p_is_visible=>false
,p_is_frozen=>false
,p_width=>139
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334713120005235875)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>43
,p_column_id=>wwv_flow_imp.id(13228510979644582711)
,p_is_visible=>false
,p_is_frozen=>false
,p_width=>192
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334713950693235877)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>44
,p_column_id=>wwv_flow_imp.id(13228511117829582712)
,p_is_visible=>false
,p_is_frozen=>false
,p_width=>143
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334714897669235879)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>45
,p_column_id=>wwv_flow_imp.id(13228511184966582713)
,p_is_visible=>false
,p_is_frozen=>false
,p_width=>200
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334839094621534507)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(13334838614765534506)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>93
,p_sort_order=>1
,p_sort_direction=>'DESC'
,p_sort_nulls=>'FIRST'
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334840131937534509)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>31
,p_column_id=>wwv_flow_imp.id(13334839545616534508)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>145
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334841059991534511)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(13334840541731534509)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>130
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334842133173534512)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>29
,p_column_id=>wwv_flow_imp.id(13334841546657534511)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>181
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334843081222534514)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(13334842575467534512)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>173
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334844049411534515)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>30
,p_column_id=>wwv_flow_imp.id(13334843618137534514)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>181
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334845063228534517)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(13334844590511534516)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>140
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334846106050534520)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(13334845555257534519)
,p_is_visible=>false
,p_is_frozen=>false
,p_width=>172
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334847038953534522)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(13334846541033534520)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>157
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334848118964534523)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(13334847585597534522)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>94
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334849109314534525)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(13334848583148534524)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>143
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334850117082534526)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(13334849555952534525)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>116
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334850997479534528)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(13334850445845534527)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>60
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334852034463534530)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(13334851533424534528)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>94
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334852945401534531)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>23
,p_column_id=>wwv_flow_imp.id(13334852441242534530)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>105
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334853957071534533)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>24
,p_column_id=>wwv_flow_imp.id(13334853452639534532)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>109
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334855008873534534)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>25
,p_column_id=>wwv_flow_imp.id(13334854531821534533)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>64
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334856021492534536)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>27
,p_column_id=>wwv_flow_imp.id(13334855514871534535)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>122
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334857015557534538)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>26
,p_column_id=>wwv_flow_imp.id(13334856449565534536)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>81
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334858029862534539)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(13334857502767534538)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>132
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334858965145534541)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(13334858459466534540)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>140
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334859942786534543)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(13334859484865534541)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>194
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334860955182534544)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(13334860441341534543)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>150
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334861953166534546)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(13334861525662534544)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>82
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334862993853534547)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>28
,p_column_id=>wwv_flow_imp.id(13334862496097534546)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>182
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334864007590534549)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(13334863487021534548)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>164
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334864943356534551)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(13334864442448534549)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>120
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334865995735534552)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>20
,p_column_id=>wwv_flow_imp.id(13334865514764534551)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>153
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334866984367534554)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>32
,p_column_id=>wwv_flow_imp.id(13334866519061534552)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334867940404534556)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>33
,p_column_id=>wwv_flow_imp.id(13334867479040534555)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334868957794534558)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>34
,p_column_id=>wwv_flow_imp.id(13334868518944534556)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334870019435534560)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>35
,p_column_id=>wwv_flow_imp.id(13334869495591534558)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334871009710534561)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>22
,p_column_id=>wwv_flow_imp.id(13334870457425534560)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>244
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334871970222534563)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>21
,p_column_id=>wwv_flow_imp.id(13334871492952534562)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>156
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334872942183534564)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>36
,p_column_id=>wwv_flow_imp.id(13334872526893534563)
,p_is_visible=>false
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334874015296534566)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_display_seq=>37
,p_column_id=>wwv_flow_imp.id(13334873485005534565)
,p_is_visible=>false
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_highlight(
 p_id=>wwv_flow_imp.id(12803149448613016074)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_execution_seq=>5
,p_name=>'Aging between 0 to 20'
,p_static_id=>'a1'
,p_background_color=>'#fff5ce'
,p_condition_type=>'COLUMN'
,p_condition_column_id=>wwv_flow_imp.id(13334839545616534508)
,p_condition_operator=>'BETWEEN'
,p_condition_is_case_sensitive=>false
,p_condition_expression=>'0~20'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_ig_report_highlight(
 p_id=>wwv_flow_imp.id(12803557403481551381)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_execution_seq=>10
,p_name=>'Aging between 21 to 60'
,p_static_id=>'a2'
,p_background_color=>'#e9ca79'
,p_condition_type=>'COLUMN'
,p_condition_column_id=>wwv_flow_imp.id(13334839545616534508)
,p_condition_operator=>'BETWEEN'
,p_condition_is_case_sensitive=>false
,p_condition_expression=>'21~60'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_ig_report_highlight(
 p_id=>wwv_flow_imp.id(12803557506294551383)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_execution_seq=>7.5
,p_name=>'Aging greater than 90'
,p_static_id=>'a3'
,p_background_color=>'#e48883'
,p_condition_type=>'COLUMN'
,p_condition_column_id=>wwv_flow_imp.id(13334839545616534508)
,p_condition_operator=>'GTE'
,p_condition_is_case_sensitive=>false
,p_condition_expression=>'90'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_ig_report_highlight(
 p_id=>wwv_flow_imp.id(12803556841530559293)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_execution_seq=>8.75
,p_name=>'Aging between 61 to 89'
,p_static_id=>'a3-2'
,p_background_color=>'#f9b692'
,p_condition_type=>'COLUMN'
,p_condition_column_id=>wwv_flow_imp.id(13334839545616534508)
,p_condition_operator=>'BETWEEN'
,p_condition_is_case_sensitive=>false
,p_condition_expression=>'61~89'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_ig_report_highlight(
 p_id=>wwv_flow_imp.id(13794461190178680671)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_execution_seq=>2.5
,p_name=>'Status is Closed'
,p_static_id=>'kug'
,p_background_color=>'#d0f1cc'
,p_condition_type=>'COLUMN'
,p_condition_column_id=>wwv_flow_imp.id(13334859484865534541)
,p_condition_operator=>'S'
,p_condition_is_case_sensitive=>false
,p_condition_expression=>'Closed'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_ig_report_highlight(
 p_id=>wwv_flow_imp.id(13794461146883680694)
,p_view_id=>wwv_flow_imp.id(13334836660129534490)
,p_execution_seq=>1.25
,p_name=>'Is Void'
,p_static_id=>'void'
,p_background_color=>'#e8e8e8'
,p_condition_type=>'COLUMN'
,p_condition_column_id=>wwv_flow_imp.id(13334856449565534536)
,p_condition_operator=>'EQ'
,p_condition_is_case_sensitive=>false
,p_condition_expression=>'Y'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_ig_report_filter(
 p_id=>wwv_flow_imp.id(12803149442496016076)
,p_report_id=>wwv_flow_imp.id(13334836634436534488)
,p_type=>'COLUMN'
,p_column_id=>wwv_flow_imp.id(13334856449565534536)
,p_operator=>'EQ'
,p_expression=>'N'
,p_is_enabled=>true
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13334834190075534354)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261006121128Z')
,p_updated_on=>wwv_flow_imp.dz('20261006130721Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13334875005356534891)
,p_plug_name=>'PORT Actions'
,p_static_id=>'port-actions'
,p_parent_plug_id=>wwv_flow_imp.id(13228510255826582704)
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PORT_ACTION'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_master_region_id=>wwv_flow_imp.id(13334835801286534374)
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_on=>wwv_flow_imp.dz('20261106080514Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334879749134534901)
,p_name=>'ACTION_CHANNEL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_CHANNEL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Action Channel'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334880779720534903)
,p_name=>'ACTION_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Action Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334881782828534905)
,p_name=>'ACTION_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Action Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334882750426534906)
,p_name=>'ACTION_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Action Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334883788592534908)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080514Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334884777157534909)
,p_name=>'CREATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334877792537534898)
,p_name=>'PORT_ACTION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ACTION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334878777079534900)
,p_name=>'PORT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>40
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_parent_column_id=>wwv_flow_imp.id(13334838614765534506)
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334885785511534911)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080514Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13334886798643534912)
,p_name=>'UPDATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006121133Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(13334875045084534891)
,p_internal_uid=>531725706968518819
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:RESET'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122816Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(13334875749019534893)
,p_interactive_grid_id=>wwv_flow_imp.id(13334875045084534891)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122816Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(13334875870603534894)
,p_report_id=>wwv_flow_imp.id(13334875749019534893)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334878285585534899)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(13334877792537534898)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334879297032534901)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(13334878777079534900)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334880324818534903)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(13334879749134534901)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334881275964534904)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(13334880779720534903)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334882299494534906)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(13334881782828534905)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334883286561534908)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(13334882750426534906)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334884249825534909)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(13334883788592534908)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334885301000534911)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(13334884777157534909)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334886332977534912)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(13334885785511534911)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13334887292114534914)
,p_view_id=>wwv_flow_imp.id(13334875870603534894)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(13334886798643534912)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13228507715744582678)
,p_plug_name=>'PORT Transactions'
,p_static_id=>'port-transactions'
,p_parent_plug_id=>wwv_flow_imp.id(13228510402026582705)
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PORT_TRANSACTION'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_master_region_id=>wwv_flow_imp.id(13334835801286534374)
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_on=>wwv_flow_imp.dz('20261112114824Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510200881582703)
,p_name=>'APPROVED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Approved By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>240
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228508513935582686)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080701Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228508597557582687)
,p_name=>'CREATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509004590582691)
,p_name=>'CURRENCY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Currency'
,p_display_sequence=>120
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006123221Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509041601582692)
,p_name=>'IS_VOID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_VOID'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Is Void'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>1
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509185249582693)
,p_name=>'IS_VOID_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'IS_VOID_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Is Void Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509262291582694)
,p_name=>'LC_TO_USD_EX_RATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LC_TO_USD_EX_RATE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Lc To Usd Ex Rate'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>150
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080602Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228510058070582702)
,p_name=>'MANAGER_APPROVAL_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'MANAGER_APPROVAL_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Manager Approval Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>230
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509951660582701)
,p_name=>'MANAGER_APPROVAL_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'MANAGER_APPROVAL_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Manager Approval Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>220
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>255
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228507962433582681)
,p_name=>'PORT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_parent_column_id=>wwv_flow_imp.id(13334838614765534506)
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228508876416582690)
,p_name=>'PORT_TRANSACTION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PORT_TRANSACTION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>110
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509425287582695)
,p_name=>'RECOVERY_METHOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECOVERY_METHOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Recovery Method'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509496796582696)
,p_name=>'TRANSACTION_AMOUNT_LC'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_AMOUNT_LC'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Transaction Amount LC'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>170
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080602Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509541991582697)
,p_name=>'TRANSACTION_AMOUNT_USD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_AMOUNT_USD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Transaction Amount USD'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>180
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G990D00'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261112114824Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509640689582698)
,p_name=>'TRANSACTION_COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_COMMENTS'
,p_data_type=>'CLOB'
,p_session_state_data_type=>'CLOB'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>190
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006123045Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509803177582699)
,p_name=>'TRANSACTION_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Transaction Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>200
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228509869308582700)
,p_name=>'TRANSACTION_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Transaction Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>210
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228508642644582688)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261106080701Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(13228508824845582689)
,p_name=>'UPDATED_ON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_ON'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated On'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261006122607Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(13228507799827582679)
,p_internal_uid=>425358461711566607
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:RESET'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261006125616Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(13335076584374622284)
,p_interactive_grid_id=>wwv_flow_imp.id(13228507799827582679)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261006125616Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(13335076730405622285)
,p_report_id=>wwv_flow_imp.id(13335076584374622284)
,p_view_type=>'GRID'
,p_stretch_columns=>false
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335077180176622288)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(13228507962433582681)
,p_is_visible=>true
,p_is_frozen=>true
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335078067330622290)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(13228508513935582686)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>227
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335079021805622291)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(13228508597557582687)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>116
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335079845612622293)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(13228508642644582688)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>140
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335080773136622295)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(13228508824845582689)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>100
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335081663618622296)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(13228508876416582690)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335082576307622298)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(13228509004590582691)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335083531923622299)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(13228509041601582692)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>63
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335084425967622300)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(13228509185249582693)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>126
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335085331748622302)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(13228509262291582694)
,p_is_visible=>false
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335086160815622303)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(13228509425287582695)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>117
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335087043423622305)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(13228509496796582696)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>163
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335087948386622306)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(13228509541991582697)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>166
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335088906941622307)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(13228509640689582698)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>186
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335089747128622309)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(13228509803177582699)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>112
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335090732196622311)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(13228509869308582700)
,p_is_visible=>true
,p_is_frozen=>true
,p_width=>182
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335091583422622312)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(13228509951660582701)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>163
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335092525715622314)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(13228510058070582702)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>185
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(13335093426819622315)
,p_view_id=>wwv_flow_imp.id(13335076730405622285)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(13228510200881582703)
,p_is_visible=>true
,p_is_frozen=>false
,p_width=>158
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13228510402026582705)
,p_plug_name=>'Transactions'
,p_static_id=>'transactions'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261006122716Z')
,p_updated_on=>wwv_flow_imp.dz('20261006122716Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'My Work Queue'
,p_alias=>'MY-WORK-QUEUE'
,p_step_title=>'My Work Queue'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'22'
,p_created_on=>wwv_flow_imp.dz('20261106125700Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261126112305Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12822532733232777781)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261106125700Z')
,p_updated_on=>wwv_flow_imp.dz('20261106125700Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12822533599012777956)
,p_plug_name=>'My Work Queue'
,p_static_id=>'my-work-queue'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2074200852440250129
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select',
'P.PORT_ID,',
'P.EMPLOYEE_NAME,',
'P.COUNTRY,',
'p.ENTITY,',
'TO_CHAR(PT.REMAINING_GROSS_AMOUNT_USD,''999G999G999G999G990D00'') REMAINING_GROSS_AMOUNT_USD,',
'P.PAYROLL_STATUS,',
'TO_NUMBER(P.AGING) AGING,',
'last_updated_on,',
'P.FY_YEAR',
'FROM PORT P',
'LEFT JOIN PORT_TRANSACTION_BALANCE PT ON P.PORT_ID = PT.PORT_ID',
'LEFT JOIN (',
'        SELECT port_id,',
'               MAX(updated_on) AS last_updated_on',
'        FROM (',
'            SELECT port_id, updated_on FROM port',
'            UNION ALL',
'            SELECT port_id, updated_on FROM port_action',
'            UNION ALL',
'            SELECT port_id, updated_on FROM port_transaction',
'            ) ',
'        GROUP BY port_id) ',
'     LAST_UP ON P.PORT_ID = LAST_UP.PORT_ID',
'WHERE UPPER(P.COMPENSATION_ANALYST_EMAIL) = UPPER(:APP_USER)',
'and UPPER(PAYROLL_STATUS) NOT LIKE ''CLOSED%''',
'AND IS_VOID_FLAG = ''N''',
'',
''))
,p_query_order_by_type=>'ITEM'
,p_query_order_by=>'{"orderBys":[{"key":"EMPLOYEE_NAME","expr":"\"EMPLOYEE_NAME\" asc"},{"key":"COUNTRY","expr":"\"COUNTRY\" asc"},{"key":"AGING","expr":"\"AGING\" asc"}],"itemName":"P9_ORDER_BY"}'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>true
,p_created_on=>wwv_flow_imp.dz('20261106125702Z')
,p_updated_on=>wwv_flow_imp.dz('20261125133928Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(12822533938591777962)
,p_region_id=>wwv_flow_imp.id(12822533599012777956)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'EMPLOYEE_NAME'
,p_sub_title_adv_formatting=>true
,p_sub_title_html_expr=>'PORT ID: &PORT_ID. | &COUNTRY.'
,p_body_adv_formatting=>true
,p_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<b>Status:</b> &PAYROLL_STATUS. <BR>',
'<b>Remaining Amount USD:</b> &REMAINING_GROSS_AMOUNT_USD. <br>',
'<b>Aging:</b> &AGING. days <br>',
'<B> Last Updated on:</B> &LAST_UPDATED_ON. <BR>',
''))
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_pk1_column_name=>'PORT_ID'
,p_updated_on=>wwv_flow_imp.dz('20261125133928Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(12851283919231908061)
,p_card_id=>wwv_flow_imp.id(12822533938591777962)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_static_id=>'action'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_PORT_ID:&PORT_ID.'
,p_updated_on=>wwv_flow_imp.dz('20261125133928Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803161468795081676)
,p_plug_name=>'Search'
,p_static_id=>'search'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_grid_column_span=>2
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_FACETED_SEARCH'
,p_filtered_region_id=>wwv_flow_imp.id(12822533599012777956)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'batch_facet_search', 'N',
  'compact_numbers_threshold', '10000',
  'display_chart_for_top_n_values', '10',
  'show_charts', 'Y',
  'show_current_facets', 'N',
  'show_total_row_count', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261110070807Z')
,p_updated_on=>wwv_flow_imp.dz('20261110071004Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803162106007081683)
,p_name=>'P9_AGING'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(12803161468795081676)
,p_prompt=>'Aging'
,p_source=>'AGING'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_RANGE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT d, r',
'FROM (',
'    SELECT ''0-15 days'' AS d, ''0|16'' AS r, 1 AS seq FROM dual',
'    UNION ALL',
'    SELECT ''16-30 days'', ''16|31'', 2 FROM dual',
'    UNION ALL',
'    SELECT ''31-60 days'', ''31|61'', 3 FROM dual',
'    UNION ALL',
'    SELECT ''61-90 days'', ''61|91'', 4 FROM dual',
'    UNION ALL',
'    SELECT ''91+ days'', ''91|'', 5 FROM dual',
')',
'ORDER BY seq;'))
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'manual_entry', 'N',
  'select_multiple', 'N')).to_clob
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>true
,p_created_on=>wwv_flow_imp.dz('20261110071256Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132616Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803161528053081677)
,p_name=>'P9_COUNTRY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(12803161468795081676)
,p_prompt=>'Country'
,p_source=>'COUNTRY'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct COUNTRY D, COUNTRY R FROM PORT',
'order by COUNTRY'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261110070808Z')
,p_updated_on=>wwv_flow_imp.dz('20261110070808Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12851283478091908057)
,p_name=>'P9_ENTITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(12803161468795081676)
,p_prompt=>'Entity'
,p_source=>'ENTITY'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct ENTITY D, ENTITY R FROM PORT',
'order by ENTITY '))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261125132616Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132627Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803161685369081678)
,p_name=>'P9_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(12803161468795081676)
,p_prompt=>'Status'
,p_source=>'PAYROLL_STATUS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PARAMETER D, PARAMETER R ',
'FROM PORT_LOVS',
'WHERE LOV_TYPE = ''PAYROLL_STATUS''',
'AND IS_DELETED = ''N''',
'ORDER BY D'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261110070808Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132616Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803163330813081695)
,p_name=>'P9_YEAR'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(12803161468795081676)
,p_prompt=>'Year'
,p_source=>'FY_YEAR'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT FY_YEAR D, FY_YEAR R ',
'FROM PORT',
'ORDER BY D DESC'))
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_display_as=>'INLINE'
,p_created_on=>wwv_flow_imp.dz('20261112075950Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132616Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12803161718729081679)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(12803161468795081676)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--gapLeft'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Reset'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_grid_column=>7
,p_created_on=>wwv_flow_imp.dz('20261110071004Z')
,p_updated_on=>wwv_flow_imp.dz('20261110071113Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12822534810289777976)
,p_name=>'P9_ORDER_BY'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(12822533599012777956)
,p_item_display_point=>'ORDER_BY_ITEM'
,p_item_default=>'EMPLOYEE_NAME'
,p_prompt=>'Order By'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:Aging;AGING,Country;COUNTRY,Employee Name;EMPLOYEE_NAME'
,p_cHeight=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_warn_on_unsaved_changes=>'I'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261106125702Z')
,p_updated_on=>wwv_flow_imp.dz('20261110070808Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12803161808367081680)
,p_name=>'Click of Reset button'
,p_static_id=>'click-of-reset-button'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(12803161718729081679)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20261110071004Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132616Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803161942961081681)
,p_event_id=>wwv_flow_imp.id(12803161808367081680)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'clear page items'
,p_static_id=>'clear-page-items'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P9_ENTITY, P9_COUNTRY,P9_STATUS,P9_AGING,P9_YEAR'
,p_created_on=>wwv_flow_imp.dz('20261110071005Z')
,p_updated_on=>wwv_flow_imp.dz('20261125132616Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803162083390081682)
,p_event_id=>wwv_flow_imp.id(12803161808367081680)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261110071151Z')
,p_updated_on=>wwv_flow_imp.dz('20261110071151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Bulk Upload PORT Action'
,p_alias=>'BULK-UPLOAD-PORT-ACTION'
,p_step_title=>'Bulk Upload PORT Action'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#upload_preview .t-Report-wrap {',
'    max-width: 100%;',
'    overflow-x: auto;',
'}',
'',
'#upload_preview .t-Report-report {',
'    min-width: 100%;',
'    width: max-content;',
'}',
'',
'#upload_preview .t-Report-report th,',
'#upload_preview .t-Report-report td {',
'    white-space: nowrap;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261119140827Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127083304Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13818829735771736827)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13818830435159736842)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P10_FILE'
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13818832510268736844)
,p_plug_name=>'Data Source'
,p_static_id=>'data-source'
,p_region_template_options=>'#DEFAULT#:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13818763558528723117)
,p_plug_name=>'Instructions'
,p_static_id=>'instructions'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-expanded:t-Region--accent11:t-Region--scrollBody'
,p_plug_template=>2665811232373458102
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ol>',
'  <li>',
'    <a href="#APP_FILES#PORT Action Template.xlsx" download>',
'      Click here to download the template',
'    </a>.',
'    Enter one action per row in the <strong>PORT Action Template</strong> sheet.',
'  </li>',
'',
'  <li>',
'    Use the <strong>Example</strong> sheet as a guide. Enter your own records in the template sheet.',
'  </li>',
'',
'  <li>',
'    Complete the following mandatory columns:',
'    <ul>',
'      <li>',
'        <strong>PORT_ID:</strong> Enter the existing incident''s PORT ID as a positive whole number.',
'      </li>',
'      <li>',
'        <strong>ACTION_TYPE:</strong> Select the action type from the dropdown list.',
'      </li>',
'      <li>',
'        <strong>ACTION_DATE:</strong> Enter the action date. Future dates are not allowed. Use the format DD-MM-YYYY, for example: 01-09-2026',
'      </li>',
'      <li>',
'        <strong>ACTION_CHANNEL:</strong> Select the action channel from the dropdown list.',
'      </li>',
'      <li>',
'         <strong>ACTION_COMMENTS:</strong> Optionally enter additional information about the action.',
'      </li>',
'    </ul>',
'  </li>',
'',
'  <li>',
'    Actions cannot be added to incidents marked as <strong>Void</strong> or <strong>Closed</strong>.',
'  </li>',
'',
'  <li>',
'    Do not include multiple rows with the same <strong>PORT ID, Action Type and Action Date</strong>.',
'  </li>',
'',
'  <li>',
'    Do not change the column headers, reorder the columns, or modify the <strong>Lookups</strong> sheet.',
'  </li>',
'',
'  <li>',
'    Save the completed file in <strong>.xlsx</strong> format and upload it. If prompted to select a worksheet, choose <strong>PORT Action Template</strong>.',
'  </li>',
'',
'  <li>',
'    Review the preview, then click <strong>Load Data</strong>. If validation errors appear, correct the indicated records and upload the corrected file again. ',
'    </li>',
'</ol>',
'',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261120103707Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13818834949870736850)
,p_plug_name=>'Loaded File'
,p_static_id=>'loaded-file'
,p_parent_plug_id=>wwv_flow_imp.id(13818832510268736844)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P10_FILE'
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(13818837823728736855)
,p_name=>'Preview'
,p_static_id=>'preview'
,p_region_name=>'upload_preview'
,p_template=>4073835273271169698
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--horizontalBorders:t-Report--hideNoPagination'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.line_number,',
'       p.col001, p.col002, p.col003, p.col004,  ',
'       COALESCE(p.col005, DBMS_LOB.SUBSTR(p.clob01, 1000, 1)) AS col005',
'  from apex_application_temp_files f, ',
'       table( apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.filename,',
'                  p_xlsx_sheet_name   => case when :P10_XLSX_WORKSHEET is not null then :P10_XLSX_WORKSHEET end,',
'                  p_file_profile      => apex_data_loading.get_file_profile( p_static_id => ''create-port-action'' ),',
'                  p_max_rows          => 500 ) ) p',
' where f.name = :P10_FILE'))
,p_display_when_condition=>'P10_FILE'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_headings_type=>'NO_HEADINGS'
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143153Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12827108343282731833)
,p_query_column_id=>2
,p_column_alias=>'COL001'
,p_column_display_sequence=>2
,p_column_heading=>'Col001'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12827108761832731833)
,p_query_column_id=>3
,p_column_alias=>'COL002'
,p_column_display_sequence=>3
,p_column_heading=>'Col002'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12827109220934731834)
,p_query_column_id=>4
,p_column_alias=>'COL003'
,p_column_display_sequence=>4
,p_column_heading=>'Col003'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12827109547258731834)
,p_query_column_id=>5
,p_column_alias=>'COL004'
,p_column_display_sequence=>5
,p_column_heading=>'Col004'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12827109961937731834)
,p_query_column_id=>6
,p_column_alias=>'COL005'
,p_column_display_sequence=>6
,p_column_heading=>'Col005'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12827108008192731833)
,p_query_column_id=>1
,p_column_alias=>'LINE_NUMBER'
,p_column_display_sequence=>1
,p_column_heading=>'Line Number'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13818832840602736845)
,p_plug_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_parent_plug_id=>wwv_flow_imp.id(13818832510268736844)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P10_FILE'
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12827092521402731780)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13818830435159736842)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Clear'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12827092215360731775)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13818830435159736842)
,p_button_name=>'LOAD'
,p_static_id=>'load'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Load Data'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13818837072319736949)
,p_name=>'P10_ERROR_ROW_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13818832840602736845)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13818836647567736947)
,p_name=>'P10_FILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13818832840602736845)
,p_prompt=>'Upload a File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_grid_label_column_span=>0
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Supported formats XLSX',
  'max_file_size', '5000',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13818839819491736958)
,p_name=>'P10_FILE_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13818834949870736850)
,p_item_default=>'Pasted Data'
,p_prompt=>'Loaded File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13818841064589736960)
,p_name=>'P10_XLSX_WORKSHEET'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13818834949870736850)
,p_prompt=>'XLSX Worksheet'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.sheet_display_name,',
'       p.sheet_file_name',
'  from apex_application_temp_files f,',
'       table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
' where f.name = :P10_FILE'))
,p_cHeight=>1
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_sheet_count number;',
'begin',
'    select count(*)',
'      into l_sheet_count',
'      from apex_application_temp_files f,',
'           table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
'     where f.name = :P10_FILE;',
'    ',
'     -- display if the XSLX file contains multiple worksheets',
'    return ( l_sheet_count > 1 );',
'exception',
'    when others then ',
'        return false;',
'end;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140828Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140828Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(12827112717039731850)
,p_computation_sequence=>10
,p_computation_item=>'P10_FILE_NAME'
,p_static_id=>'p11-file-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select filename',
'  from apex_application_temp_files ',
' where name = :P10_FILE'))
,p_compute_when=>'P10_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(12827113084683731852)
,p_validation_name=>'Is valid file type'
,p_static_id=>'is-valid-file-type'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_data_parser.assert_file_type(',
'       p_file_name => :P10_FILE_NAME,',
'       p_file_type => apex_data_parser.c_file_type_xlsx )',
'then',
'    return true;',
'else',
'    :P10_FILE := null;',
'    return false;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Invalid file type. Supported file types XLSX.'
,p_associated_item=>wwv_flow_imp.id(13818836647567736947)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12827116740046731862)
,p_name=>'Submit worksheet on change'
,p_static_id=>'submit-worksheet-on-change'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10_XLSX_WORKSHEET'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12827117217834731867)
,p_event_id=>wwv_flow_imp.id(12827116740046731862)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12827117655454731869)
,p_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10_FILE'
,p_condition_element=>'P10_FILE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12827118069793731870)
,p_event_id=>wwv_flow_imp.id(12827117655454731869)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12827115421726731857)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'' or :P10_ERROR_ROW_COUNT = 0'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>1015278000791380410
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12827114241454731856)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(12827113455161731853)
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache_1'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_internal_uid=>1015276820519380409
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12827114686175731857)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'delete collection'
,p_static_id=>'delete-collection'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF apex_collection.collection_exists(''PORT_ACTIONS'') THEN',
'        apex_collection.delete_collection(',
'            p_collection_name => ''PORT_ACTIONS''',
'        );',
'END IF;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>1015277265240380410
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261120090521Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12827113455161731853)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_EXECUTION_CHAIN'
,p_process_name=>'LOAD'
,p_static_id=>'load'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'run_in_background', 'N')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(12827092215360731775)
,p_internal_uid=>1015276034226380406
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261119140829Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12827115058298731857)
,p_process_sequence=>10
,p_parent_process_id=>wwv_flow_imp.id(12827113455161731853)
,p_process_type=>'NATIVE_DATA_LOADING'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'data_load_definition_id', wwv_flow_imp.id(12834510643652395610),
  'error_row_count_item', 'P10_ERROR_ROW_COUNT',
  'item_containing_xlsx_sheet_name', 'P10_XLSX_WORKSHEET',
  'source_data_type', 'FILE',
  'source_file_browse_item', 'P10_FILE')).to_clob
,p_internal_uid=>1015277637363380410
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261120072242Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12827113881383731855)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(12827113455161731853)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Data'
,p_static_id=>'validate-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    PORT_PKG.VALIDATE_ACTIONS(',
'        p_collection_name => ''PORT_ACTIONS'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>1015276460448380408
,p_created_on=>wwv_flow_imp.dz('20261119140829Z')
,p_updated_on=>wwv_flow_imp.dz('20261127083304Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Bulk Upload PORT Incident'
,p_alias=>'BULK-UPLOAD-PORT-INCIDENT'
,p_step_title=>'Bulk Upload PORT Incident'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#upload_preview .t-Report-wrap {',
'    max-width: 100%;',
'    overflow-x: auto;',
'}',
'',
'#upload_preview .t-Report-report {',
'    min-width: 100%;',
'    width: max-content;',
'}',
'',
'#upload_preview .t-Report-report th,',
'#upload_preview .t-Report-report td {',
'    white-space: nowrap;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261117081916Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127083403Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803576540301356595)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803577239689356610)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P11_FILE'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803579314798356612)
,p_plug_name=>'Data Source'
,p_static_id=>'data-source'
,p_region_template_options=>'#DEFAULT#:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803510363058342885)
,p_plug_name=>'Instructions'
,p_static_id=>'instructions'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-expanded:t-Region--accent11:t-Region--scrollBody'
,p_plug_template=>2665811232373458102
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ol>',
'  <li>',
'    <a href="#APP_FILES#PORT Incident Template.xlsx" download>',
'      Click here to download the template',
'    </a>, enter one incident per row in the',
'    <strong>PORT Incident Template</strong> sheet, and upload the completed file.',
'  </li>',
'',
'    <li>',
'        Use the <strong>Example</strong> sheet as a guide to completing the template correctly.',
'    </li>',
'    <li>',
'        Use the dropdown values where provided. Do not change the column headers, reorder the columns, or modify the <strong>Lookups</strong> sheet.',
'    </li>',
'    <li>',
'    Complete the following mandatory columns:',
'    <ul>',
'      <li><strong>OVERPAYMENT_DATE:</strong> Enter the overpayment date. Future dates are not allowed.</li>',
'      <li><strong>PAYROLL_STATUS:</strong> Select an appropriate open status from the dropdown. Closed statuses are not permitted for new incidents.</li>',
'      <li><strong>SOURCE:</strong> Select the source from the dropdown.</li>',
'      <li><strong>OVERPAYMENT_TYPE:</strong> Select the overpayment type from the dropdown.</li>',
'      <li><strong>COUNTRY:</strong> Select the applicable country from the dropdown.</li>',
'      <li><strong>EMPLOYEE_ID:</strong> Enter a valid employee HCM person number.</li>',
'      <li><strong>EMPLOYEE_NAME:</strong> Enter the employee''s first and last name, matching the employee ID.</li>',
'      <li><strong>INITIAL_GROSS_AMOUNT_LC:</strong> Enter a numeric amount greater than zero in local currency, without a currency symbol.</li>',
'      <li><strong>HR_LETTER_SENT:</strong> Select Y or N.</li>',
'      <li><strong>INFORMED_LEGAL:</strong> Select Y or N.</li>',
'      <li><strong>IS_401K:</strong> Select Y or N. Use N where not applicable.</li>',
'    </ul>',
'  </li>',
'',
'  <li>',
'    Complete these additional columns where applicable:',
'    <ul>',
'      <li><strong>TERMINATION_DATE:</strong> Enter the employee''s termination date.</li>',
'      <li><strong>PERSONAL_EMAIL_ADDRESS:</strong> Enter a valid personal email address.</li>',
'      <li><strong>EMPLOYEE_AGREEMENT_DATE:</strong> Enter the employee agreement date.</li>',
'      <li><strong>CROSS_TAX_YEAR_NET_AMOUNT:</strong> Enter a numeric amount for US incidents only. Leave blank for other countries.</li>',
'      <li><strong>REPORT_REFERENCE:</strong> Enter the relevant report reference, up to 1,000 characters.</li>',
'      <li><strong>COMMENTS:</strong> Enter any additional information about the incident.</li>',
'    </ul>',
'  </li>',
'',
'  <li>',
'    Use <strong>DD-MM-YYYY</strong> for dates, for example: 01-09-2026',
'  </li>',
'',
'  <li>',
'    Do not include duplicate rows for the same employee and overpayment date.',
'  </li>',
'',
'   <li>',
'    <strong>Please note:</strong> GCA incidents with an initial amount below USD 1,000 will be automatically written off and closed.',
'  </li>',
'  ',
'  <li>',
'    Save the completed file in <strong>.xlsx</strong> format and upload it using the file upload option.',
'  </li>',
'',
'  <li>',
'    Review any validation messages, correct the indicated records, and upload the corrected file again.',
'  </li>',
'',
'   <li>',
'    An exchange rate must be available for the selected country''s currency and overpayment date. Contact support if an exchange-rate error is displayed.',
'  </li>',
' ',
'</ol>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261118111532Z')
,p_updated_on=>wwv_flow_imp.dz('20261120103749Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803581754400356618)
,p_plug_name=>'Loaded File'
,p_static_id=>'loaded-file'
,p_parent_plug_id=>wwv_flow_imp.id(12803579314798356612)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P11_FILE'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(12803584628258356623)
,p_name=>'Preview'
,p_static_id=>'preview'
,p_region_name=>'upload_preview'
,p_template=>4073835273271169698
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--horizontalBorders:t-Report--hideNoPagination'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.line_number,',
'       p.col001, p.col002, p.col003, p.col004, p.col005, p.col006, p.col007, p.col008, p.col009, p.col010,',
'       p.col011, p.col012, p.col013, p.col014, p.col015, p.col016,',
'       COALESCE(p.col017, DBMS_LOB.SUBSTR(p.clob01, 1000, 1)) AS col017',
'',
'        from apex_application_temp_files f, ',
'       table( apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.filename,',
'                  p_xlsx_sheet_name   => case when :P11_XLSX_WORKSHEET is not null then :P11_XLSX_WORKSHEET end,',
'                  p_file_profile      => apex_data_loading.get_file_profile( p_static_id => ''create-port-incident'' ),',
'                  p_max_rows          => 500 ) ) p',
' where f.name = :P11_FILE'))
,p_display_when_condition=>'P11_FILE'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_headings_type=>'NO_HEADINGS'
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_on=>wwv_flow_imp.dz('20261126112854Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803585638108356726)
,p_query_column_id=>2
,p_column_alias=>'COL001'
,p_column_display_sequence=>2
,p_column_heading=>'Col001'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803586031157356727)
,p_query_column_id=>3
,p_column_alias=>'COL002'
,p_column_display_sequence=>3
,p_column_heading=>'Col002'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803586517877356727)
,p_query_column_id=>4
,p_column_alias=>'COL003'
,p_column_display_sequence=>4
,p_column_heading=>'Col003'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803586848302356728)
,p_query_column_id=>5
,p_column_alias=>'COL004'
,p_column_display_sequence=>5
,p_column_heading=>'Col004'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803587229657356729)
,p_query_column_id=>6
,p_column_alias=>'COL005'
,p_column_display_sequence=>6
,p_column_heading=>'Col005'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803587695916356729)
,p_query_column_id=>7
,p_column_alias=>'COL006'
,p_column_display_sequence=>7
,p_column_heading=>'Col006'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803588032533356730)
,p_query_column_id=>8
,p_column_alias=>'COL007'
,p_column_display_sequence=>8
,p_column_heading=>'Col007'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803588491559356731)
,p_query_column_id=>9
,p_column_alias=>'COL008'
,p_column_display_sequence=>9
,p_column_heading=>'Col008'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803588854193356731)
,p_query_column_id=>10
,p_column_alias=>'COL009'
,p_column_display_sequence=>10
,p_column_heading=>'Col009'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803589306983356732)
,p_query_column_id=>11
,p_column_alias=>'COL010'
,p_column_display_sequence=>11
,p_column_heading=>'Col010'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803506776333342849)
,p_query_column_id=>12
,p_column_alias=>'COL011'
,p_column_display_sequence=>21
,p_column_heading=>'Col011'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803506886972342850)
,p_query_column_id=>13
,p_column_alias=>'COL012'
,p_column_display_sequence=>31
,p_column_heading=>'Col012'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803506984556342851)
,p_query_column_id=>14
,p_column_alias=>'COL013'
,p_column_display_sequence=>41
,p_column_heading=>'Col013'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803507084764342852)
,p_query_column_id=>15
,p_column_alias=>'COL014'
,p_column_display_sequence=>51
,p_column_heading=>'Col014'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803507162006342853)
,p_query_column_id=>16
,p_column_alias=>'COL015'
,p_column_display_sequence=>61
,p_column_heading=>'Col015'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803507252663342854)
,p_query_column_id=>17
,p_column_alias=>'COL016'
,p_column_display_sequence=>71
,p_column_heading=>'Col016'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803507327044342855)
,p_query_column_id=>18
,p_column_alias=>'COL017'
,p_column_display_sequence=>81
,p_column_heading=>'Col017'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117082139Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803585224169356725)
,p_query_column_id=>1
,p_column_alias=>'LINE_NUMBER'
,p_column_display_sequence=>1
,p_column_heading=>'Line Number'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261117081918Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12803579645132356613)
,p_plug_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_parent_plug_id=>wwv_flow_imp.id(12803579314798356612)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P11_FILE'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12803577649024356610)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(12803577239689356610)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Clear'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12803578092054356611)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(12803577239689356610)
,p_button_name=>'LOAD'
,p_static_id=>'load'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Load Data'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803580473080356615)
,p_name=>'P11_ERROR_ROW_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(12803579645132356613)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803580048328356613)
,p_name=>'P11_FILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(12803579645132356613)
,p_prompt=>'Upload a File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_grid_label_column_span=>0
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Supported formats XLSX',
  'max_file_size', '5000',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803582163198356619)
,p_name=>'P11_FILE_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(12803581754400356618)
,p_item_default=>'Pasted Data'
,p_prompt=>'Loaded File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12803583408296356621)
,p_name=>'P11_XLSX_WORKSHEET'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(12803581754400356618)
,p_prompt=>'XLSX Worksheet'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.sheet_display_name,',
'       p.sheet_file_name',
'  from apex_application_temp_files f,',
'       table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
' where f.name = :P11_FILE'))
,p_cHeight=>1
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_sheet_count number;',
'begin',
'    select count(*)',
'      into l_sheet_count',
'      from apex_application_temp_files f,',
'           table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
'     where f.name = :P11_FILE;',
'    ',
'     -- display if the XSLX file contains multiple worksheets',
'    return ( l_sheet_count > 1 );',
'exception',
'    when others then ',
'        return false;',
'end;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(12803582572488356619)
,p_computation_sequence=>10
,p_computation_item=>'P11_FILE_NAME'
,p_static_id=>'p11-file-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select filename',
'  from apex_application_temp_files ',
' where name = :P11_FILE'))
,p_compute_when=>'P11_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(12803582969822356620)
,p_validation_name=>'Is valid file type'
,p_static_id=>'is-valid-file-type'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_data_parser.assert_file_type(',
'       p_file_name => :P11_FILE_NAME,',
'       p_file_type => apex_data_parser.c_file_type_xlsx )',
'then',
'    return true;',
'else',
'    :P11_FILE := null;',
'    return false;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Invalid file type. Supported file types XLSX.'
,p_associated_item=>wwv_flow_imp.id(12803580048328356613)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12803583777306356622)
,p_name=>'Submit worksheet on change'
,p_static_id=>'submit-worksheet-on-change'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P11_XLSX_WORKSHEET'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803584186642356623)
,p_event_id=>wwv_flow_imp.id(12803583777306356622)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12803580871068356615)
,p_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P11_FILE'
,p_condition_element=>'P11_FILE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12803581277980356617)
,p_event_id=>wwv_flow_imp.id(12803580871068356615)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12803578823022356612)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'' or :P11_ERROR_ROW_COUNT = 0'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>991741402087005165
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117081917Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12803510145942342883)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(12803507567885342857)
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache_1'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_internal_uid=>991672725006991436
,p_created_on=>wwv_flow_imp.dz('20261118110535Z')
,p_updated_on=>wwv_flow_imp.dz('20261118110535Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12803510269350342884)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'delete collection'
,p_static_id=>'delete-collection'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF apex_collection.collection_exists(''PORT_INCIDENT'') THEN',
'        apex_collection.delete_collection(',
'            p_collection_name => ''PORT_INCIDENT''',
'        );',
'END IF;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>991672848414991437
,p_created_on=>wwv_flow_imp.dz('20261118111247Z')
,p_updated_on=>wwv_flow_imp.dz('20261118144925Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12803507567885342857)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_EXECUTION_CHAIN'
,p_process_name=>'LOAD'
,p_static_id=>'load'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'run_in_background', 'N')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(12803578092054356611)
,p_internal_uid=>991670146949991410
,p_created_on=>wwv_flow_imp.dz('20261117082315Z')
,p_updated_on=>wwv_flow_imp.dz('20261117082315Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12803578514162356611)
,p_process_sequence=>10
,p_parent_process_id=>wwv_flow_imp.id(12803507567885342857)
,p_process_type=>'NATIVE_DATA_LOADING'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'data_load_definition_id', wwv_flow_imp.id(12803442647976312372),
  'error_row_count_item', 'P11_ERROR_ROW_COUNT',
  'item_containing_xlsx_sheet_name', 'P11_XLSX_WORKSHEET',
  'source_data_type', 'FILE',
  'source_file_browse_item', 'P11_FILE')).to_clob
,p_internal_uid=>991741093227005164
,p_created_on=>wwv_flow_imp.dz('20261117081917Z')
,p_updated_on=>wwv_flow_imp.dz('20261117111847Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12803507707025342858)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(12803507567885342857)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Data'
,p_static_id=>'validate-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    PORT_PKG.validate_incidents(',
'        p_collection_name => ''PORT_INCIDENT'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>991670286089991411
,p_created_on=>wwv_flow_imp.dz('20261117085153Z')
,p_updated_on=>wwv_flow_imp.dz('20261127083403Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Bulk Upload PORT Transaction'
,p_alias=>'BULK-UPLOAD-PORT-TRANSACTION'
,p_step_title=>'Bulk Upload PORT Transaction'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#upload_preview .t-Report-wrap {',
'    max-width: 100%;',
'    overflow-x: auto;',
'}',
'',
'#upload_preview .t-Report-report {',
'    min-width: 100%;',
'    width: max-content;',
'}',
'',
'#upload_preview .t-Report-report th,',
'#upload_preview .t-Report-report td {',
'    white-space: nowrap;',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261127083536Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14854834352647841572)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14854835052035841587)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P12_FILE'
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14854837127144841589)
,p_plug_name=>'Data Source'
,p_static_id=>'data-source'
,p_region_template_options=>'#DEFAULT#:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14854768175404827862)
,p_plug_name=>'Instructions'
,p_static_id=>'instructions'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-expanded:t-Region--accent11:t-Region--scrollBody'
,p_plug_template=>2665811232373458102
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ol>',
'  <li>',
'    <a href="#APP_FILES#PORT Transaction Template.xlsx" download>',
'      Click here to download the template',
'    </a>.',
'    Enter one transaction per row in the <strong>PORT Transaction Template</strong> sheet.',
'  </li>',
'',
'  <li>',
'    Use the <strong>Example</strong> sheet as a guide. Enter your own records in the template sheet, starting from row 2.',
'  </li>',
'',
'  <li>',
'    Complete the following mandatory columns:',
'    <ul>',
'      <li>',
'        <strong>PORT_ID:</strong> Enter the existing incident''s PORT ID as a positive whole number.',
'      </li>',
'      <li>',
'        <strong>TRANSACTION_TYPE:</strong> Select the transaction type from the dropdown list.',
'      </li>',
'      <li>',
'        <strong>TRANSACTION_DATE:</strong> Enter a valid Excel date. Future dates are not allowed. Use the format DD-MM-YYYY, for example: 01-09-2026.',
'      </li>',
'      <li>',
'        <strong>RECOVERY_METHOD:</strong> Select the recovery method from the dropdown list.',
'      </li>',
'      <li>',
'        <strong>TRANSACTION_AMOUNT_LC:</strong> Enter the numeric transaction amount in the incident''s local currency, without a currency symbol. ',
'      </li>',
'       <li>',
'    <strong>TRANSACTION_COMMENTS:</strong> Optionally enter additional information about the transaction.',
'    </li>',
'    </ul>',
'  </li>',
'',
' ',
'  <li>',
'    Transactions cannot be added to incidents marked as <strong>Void</strong> or <strong>Closed</strong>.',
'  </li>',
'',
'  <li>',
'    Recoveries and write-offs must not exceed the incident''s remaining balance. Transactions for the same incident are',
'    checked in row order, including the effect of earlier transactions in the file. Payroll Corrections must not result in a negative remaining balance.',
'  </li>',
'',
'  <li>',
'    Do not include duplicate rows with the same <strong>PORT ID, Transaction Type, Transaction Date, Recovery Method and Transaction Amount LC</strong>.',
'  </li>',
'',
'  <li>',
'    Include no more than one <strong>Payroll write off</strong> and one <strong>LOB write off</strong> per incident.',
'    If an existing non-void transaction of that write-off type is already recorded, edit the existing transaction instead.',
'  </li>',
'',
'  <li>',
'    Write-offs exceeding <strong>USD 1,000</strong> require approval before reducing the incident''s remaining balance.',
'  </li>',
'',
'  <li>',
'    Do not change the column headers, reorder the columns, or modify the <strong>Lookups</strong> sheet.',
'  </li>',
'',
'  <li>',
'    Save the completed file in <strong>.xlsx</strong> format and upload it. If prompted to select a worksheet, choose <strong>PORT Transaction Template</strong>.',
'  </li>',
'',
'  <li>',
'    Review the preview, then click <strong>Load Data</strong>. If validation errors appear, correct the indicated records and upload the corrected file again.',
'  </li>',
'</ol>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261124134109Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14854839566746841595)
,p_plug_name=>'Loaded File'
,p_static_id=>'loaded-file'
,p_parent_plug_id=>wwv_flow_imp.id(14854837127144841589)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P12_FILE'
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(14854842440604841600)
,p_name=>'Preview'
,p_static_id=>'preview'
,p_region_name=>'upload_preview'
,p_template=>4073835273271169698
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--horizontalBorders:t-Report--hideNoPagination'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.line_number,',
'       p.col001, p.col002, p.col003, p.col004, p.col005,',
'       COALESCE(p.col006, DBMS_LOB.SUBSTR(p.clob01, 1000, 1)) AS col006',
'  from apex_application_temp_files f, ',
'       table( apex_data_parser.parse(',
'                  p_content           => f.blob_content,',
'                  p_file_name         => f.filename,',
'                  p_xlsx_sheet_name   => case when :P12_XLSX_WORKSHEET is not null then :P12_XLSX_WORKSHEET end,',
'                  p_file_profile      => apex_data_loading.get_file_profile( p_static_id => ''create-port-transaction'' ),',
'                  p_max_rows          => 500 ) ) p',
' where f.name = :P12_FILE'))
,p_display_when_condition=>'P12_FILE'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_headings_type=>'NO_HEADINGS'
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261124143238Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12847851614992456330)
,p_query_column_id=>2
,p_column_alias=>'COL001'
,p_column_display_sequence=>2
,p_column_heading=>'Col001'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12847851961531456330)
,p_query_column_id=>3
,p_column_alias=>'COL002'
,p_column_display_sequence=>3
,p_column_heading=>'Col002'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12847852405126456331)
,p_query_column_id=>4
,p_column_alias=>'COL003'
,p_column_display_sequence=>4
,p_column_heading=>'Col003'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12847852757477456331)
,p_query_column_id=>5
,p_column_alias=>'COL004'
,p_column_display_sequence=>5
,p_column_heading=>'Col004'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12847853209780456331)
,p_query_column_id=>6
,p_column_alias=>'COL005'
,p_column_display_sequence=>6
,p_column_heading=>'Col005'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12803511581275342897)
,p_query_column_id=>7
,p_column_alias=>'COL006'
,p_column_display_sequence=>16
,p_column_heading=>'Col006'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123130358Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(12847851209461456329)
,p_query_column_id=>1
,p_column_alias=>'LINE_NUMBER'
,p_column_display_sequence=>1
,p_column_heading=>'Line Number'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14854837457478841590)
,p_plug_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_parent_plug_id=>wwv_flow_imp.id(14854837127144841589)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P12_FILE'
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12847844174513456287)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(14854835052035841587)
,p_button_name=>'CLEAR'
,p_static_id=>'clear'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Clear'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(12847843745096456282)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(14854835052035841587)
,p_button_name=>'LOAD'
,p_static_id=>'load'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Load Data'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14854846306259841796)
,p_name=>'P12_ERROR_ROW_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(14854837457478841590)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14854845881507841794)
,p_name=>'P12_FILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(14854837457478841590)
,p_prompt=>'Upload a File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_grid_label_column_span=>0
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Supported formats XLSX',
  'max_file_size', '5000',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14854847940947841801)
,p_name=>'P12_FILE_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(14854839566746841595)
,p_item_default=>'Pasted Data'
,p_prompt=>'Loaded File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(14854849186045841803)
,p_name=>'P12_XLSX_WORKSHEET'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(14854839566746841595)
,p_prompt=>'XLSX Worksheet'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.sheet_display_name,',
'       p.sheet_file_name',
'  from apex_application_temp_files f,',
'       table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
' where f.name = :P12_FILE'))
,p_cHeight=>1
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_sheet_count number;',
'begin',
'    select count(*)',
'      into l_sheet_count',
'      from apex_application_temp_files f,',
'           table( apex_data_parser.get_xlsx_worksheets( p_content => f.blob_content ) ) p',
'     where f.name = :P12_FILE;',
'    ',
'     -- display if the XSLX file contains multiple worksheets',
'    return ( l_sheet_count > 1 );',
'exception',
'    when others then ',
'        return false;',
'end;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045733Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045733Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(12847854290924456346)
,p_computation_sequence=>10
,p_computation_item=>'P12_FILE_NAME'
,p_static_id=>'p11-file-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select filename',
'  from apex_application_temp_files ',
' where name = :P12_FILE'))
,p_compute_when=>'P12_FILE'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(12847854635267456347)
,p_validation_name=>'Is valid file type'
,p_static_id=>'is-valid-file-type'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_data_parser.assert_file_type(',
'       p_file_name => :P12_FILE_NAME,',
'       p_file_type => apex_data_parser.c_file_type_xlsx )',
'then',
'    return true;',
'else',
'    :P12_FILE := null;',
'    return false;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Invalid file type. Supported file types XLSX.'
,p_associated_item=>wwv_flow_imp.id(14854845881507841794)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12847858325761456359)
,p_name=>'Submit worksheet on change'
,p_static_id=>'submit-worksheet-on-change'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P12_XLSX_WORKSHEET'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12847858803882456367)
,p_event_id=>wwv_flow_imp.id(12847858325761456359)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(12847859315066456369)
,p_name=>'Upload a File'
,p_static_id=>'upload-a-file'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P12_FILE'
,p_condition_element=>'P12_FILE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(12847859702896456369)
,p_event_id=>wwv_flow_imp.id(12847859315066456369)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12847857118712456352)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>':REQUEST = ''CLEAR'' or :P12_ERROR_ROW_COUNT = 0'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>1036019697777104905
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12847855920670456350)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(12847855030390456349)
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Cache'
,p_static_id=>'clear-cache_1'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_internal_uid=>1036018499735104903
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12847856233456456351)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'delete collection'
,p_static_id=>'delete-collection'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF apex_collection.collection_exists(''PORT_TRANSACTIONS'') THEN',
'        apex_collection.delete_collection(',
'            p_collection_name => ''PORT_TRANSACTIONS''',
'        );',
'END IF;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>1036018812521104904
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123101016Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12847855030390456349)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_EXECUTION_CHAIN'
,p_process_name=>'LOAD'
,p_static_id=>'load'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'run_in_background', 'N')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(12847843745096456282)
,p_internal_uid=>1036017609455104902
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045734Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12847856637789456351)
,p_process_sequence=>10
,p_parent_process_id=>wwv_flow_imp.id(12847855030390456349)
,p_process_type=>'NATIVE_DATA_LOADING'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'data_load_definition_id', wwv_flow_imp.id(12847840053713450489),
  'error_row_count_item', 'P12_ERROR_ROW_COUNT',
  'item_containing_xlsx_sheet_name', 'P12_XLSX_WORKSHEET',
  'source_data_type', 'FILE',
  'source_file_browse_item', 'P12_FILE')).to_clob
,p_internal_uid=>1036019216854104904
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261123045849Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(12847855495604456350)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(12847855030390456349)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Data'
,p_static_id=>'validate-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'--Lock all affected incidents in a consistent order.',
' FOR incident IN (',
'        SELECT p.PORT_ID FROM PORT p',
'        WHERE EXISTS (',
'            SELECT 1',
'            FROM apex_collections ac WHERE ac.collection_name = ''PORT_TRANSACTIONS''',
'              AND p.PORT_ID = TO_NUMBER(TRIM(ac.c001) DEFAULT NULL ON CONVERSION ERROR))',
'        ORDER BY p.PORT_ID FOR UPDATE OF p.PORT_ID',
'    )',
'    LOOP',
'        NULL;',
'    END LOOP;',
'',
'    PORT_PKG.VALIDATE_TRANSACTIONS(p_collection_name => ''PORT_TRANSACTIONS'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>1036018074669104903
,p_created_on=>wwv_flow_imp.dz('20261123045734Z')
,p_updated_on=>wwv_flow_imp.dz('20261127083536Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Bulk Upload'
,p_alias=>'BULK-UPLOAD'
,p_step_title=>'Bulk Upload'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.port-bulk { --bulk-accent:#347b8e; --bulk-border:var(--ut-component-border-color,#dce4e8); color:var(--ut-component-text-default-color,#243746); }',
'.port-bulk-intro { margin:0 0 24px;  font-size:1.06rem; line-height:1.65; }',
'.port-bulk-grid { display:grid; grid-template-columns:repeat(3,minmax(0,1fr)); gap:24px; }',
'.port-bulk-card { display:flex; flex-direction:column; padding:28px; border:1px solid var(--bulk-border); border-top:4px solid var(--bulk-accent); border-radius:12px; background:var(--ut-component-background-color,#fff); box-shadow:0 4px 16px rgba(25'
||',50,65,.05); }',
'.port-bulk-card:hover { border-color:var(--bulk-accent); box-shadow:0 8px 24px rgba(25,50,65,.09); }',
'.port-bulk-icon { display:flex; align-items:center; justify-content:center; width:48px; height:48px; border-radius:12px; background:#edf5f7; color:#276677; margin-bottom:18px; }',
'.port-bulk-icon .fa { font-size:24px; }',
'.port-bulk-card h2 { margin:0 0 12px; font-size:1.35rem; font-weight:650; }',
'.port-bulk-card p { margin:0 0 14px; line-height:1.65; }',
'.port-bulk-card small { display:block; margin-bottom:24px; line-height:1.6; color:var(--ut-component-text-muted-color,#566773); }',
'.port-bulk-card .t-Button { margin-top:auto; width:100%; text-align:center; }',
'.port-bulk-card .port-template { display:block; margin-top:15px; text-align:center; text-decoration:underline; text-underline-offset:3px; }',
'.port-bulk a:focus-visible { outline:3px solid var(--bulk-accent); outline-offset:4px; }',
'.port-bulk-note { margin-top:24px; padding:18px 22px; background:var(--ut-component-background-color,#fff); border:1px solid var(--bulk-border); border-left:4px solid var(--bulk-accent); border-radius:8px; line-height:1.7; }',
'.port-bulk-steps { margin:28px 0 0; padding:0; list-style:none; display:flex; gap:12px; flex-wrap:wrap; }',
'.port-bulk-steps li { flex:1; min-width:150px; padding:14px 16px; border:1px solid var(--bulk-border); border-radius:8px; background:var(--ut-component-background-color,#fff); }',
'.port-bulk-steps span { display:block; margin-top:5px; font-size:.9rem; line-height:1.5; }',
'@media(max-width:960px) { .port-bulk-grid { grid-template-columns:1fr; } .port-bulk-card { padding:24px; } }',
'',
'.port-bulk-card-header {',
'    display: flex;',
'    align-items: center;',
'    gap: 16px;',
'    margin-bottom: 20px;',
'}',
'',
'.port-bulk-card-header .port-bulk-icon {',
'    flex-shrink: 0;',
'    margin-bottom: 0;',
'}',
'',
'.port-bulk-card-header h2 {',
'    margin: 0;',
'}',
'',
'/* Reduce space below the page banner */',
'.t-Body-contentInner {',
'    padding-top: 0 !important;',
'}',
'',
'/* Remove spacing above the upload region */',
'#bulk-upload-options {',
'    margin-top: 0 !important;',
'}',
'',
'#bulk-upload-options > .t-Region-header {',
'    padding-top: 0 !important;',
'}',
'',
'/* Compact desktop layout */',
'@media (min-width: 961px) {',
'',
'    .t-BreadcrumbRegion {',
'        padding-top: 12px !important;',
'        padding-bottom: 12px !important;',
'    }',
'',
'    ',
'',
'    #bulk-upload-options > .t-Region-bodyWrap > .t-Region-body {',
'        padding-top: 0;',
'        padding-bottom: 0;',
'    }',
'',
'    .port-bulk-intro {',
'        max-width: none;',
'        margin-bottom: 14px;',
'        font-size: 15px;',
'        line-height: 1.5;',
'    }',
'',
'    .port-bulk-grid {',
'        gap: 18px;',
'    }',
'',
'    .port-bulk-card {',
'        padding: 20px;',
'    }',
'',
'    .port-bulk-card-header {',
'        gap: 12px;',
'        margin-bottom: 14px;',
'    }',
'',
'    .port-bulk-card-header .port-bulk-icon {',
'        width: 42px;',
'        height: 42px;',
'        margin: 0;',
'    }',
'',
'    .port-bulk-icon .fa {',
'        font-size: 22px;',
'    }',
'',
'    .port-bulk-card-header h2 {',
'        margin: 0;',
'        font-size: 22px;',
'    }',
'',
'    .port-bulk-card p {',
'        margin-bottom: 10px;',
'        font-size: 14px;',
'        line-height: 1.5;',
'    }',
'',
'    .port-bulk-card small {',
'        margin-bottom: 16px;',
'        font-size: 12px;',
'        line-height: 1.5;',
'    }',
'',
'    .port-bulk-card .t-Button {',
'        padding: 10px 14px;',
'        font-size: 14px;',
'    }',
'',
'    .port-bulk-card .port-template {',
'        margin-top: 10px;',
'        font-size: 13px;',
'    }',
'',
'    .port-bulk-note {',
'        margin-top: 14px;',
'        padding: 12px 16px;',
'        font-size: 13px;',
'        line-height: 1.5;',
'    }',
'',
'    .port-bulk-steps {',
'        margin-top: 14px;',
'        gap: 12px;',
'    }',
'',
'    .port-bulk-steps li {',
'        padding: 10px 14px;',
'        font-size: 13px;',
'    }',
'',
'    .port-bulk-steps span {',
'        margin-top: 3px;',
'        font-size: 12px;',
'        line-height: 1.4;',
'    }',
'',
'    .t-Footer {',
'        padding-top: 8px;',
'        padding-bottom: 8px;',
'    }',
'}'))
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15819771877941839648)
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261124140939Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124142856Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18816503414074445603)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#:t-Breadcrumb--showBreadcrumbLast'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20261124140939Z')
,p_updated_on=>wwv_flow_imp.dz('20261124140940Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18816503414074445604)
,p_plug_name=>'Choose an upload type'
,p_static_id=>'bulk-upload-options'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="port-bulk">',
'<p class="port-bulk-intro">Choose what you want to upload. Download the matching template, complete your records, and review the file before creating them in PORT.</p>',
'<div class="port-bulk-grid"><article class="port-bulk-card" aria-labelledby="bulk-title-11">',
'<div class="port-bulk-card-header">',
'  <div class="port-bulk-icon" aria-hidden="true">',
'    <span class="fa fa-file-plus"></span>',
'  </div>',
'  <h2 id="bulk-title-11">New Incidents</h2>',
'</div>',
'<p>Create multiple payroll overpayment incidents from a completed Excel template.</p><small>Start here when the incidents do not yet have a PORT ID.</small>',
'<a class="t-Button t-Button--hot" href="f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::" aria-label="Upload Incidents">Upload Incidents</a>',
'<a class="port-template" href="#APP_FILES#PORT Incident Template.xlsx" download aria-label="Download new incidents template">Download template</a>',
'</article>',
'<article class="port-bulk-card" aria-labelledby="bulk-title-10">',
'<div class="port-bulk-card-header">',
'  <div class="port-bulk-icon" aria-hidden="true">',
'    <span class="fa fa-tasks"></span>',
'  </div>',
'  <h2 id="bulk-title-10">Actions</h2>',
'</div>',
'<p>Add follow-up activities, contact records and comments to existing incidents.</p><small>Have the PORT IDs of the open incidents ready.</small>',
'<a class="t-Button t-Button--hot" href="f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::" aria-label="Upload Actions">Upload Actions</a>',
'<a class="port-template" href="#APP_FILES#PORT Action Template.xlsx" download aria-label="Download actions template">Download template</a>',
'</article>',
'<article class="port-bulk-card" aria-labelledby="bulk-title-12">',
'<div class="port-bulk-card-header">',
'  <div class="port-bulk-icon" aria-hidden="true">',
'    <span class="fa fa-exchange"></span>',
'  </div>',
'  <h2 id="bulk-title-12">Transactions</h2>',
'</div>',
'<p>Record recoveries, payroll corrections and write-offs against existing incidents.</p><small>Have the PORT IDs and amounts in local currency ready.</small>',
'<a class="t-Button t-Button--hot" href="f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::" aria-label="Upload Transactions">Upload Transactions</a>',
'<a class="port-template" href="#APP_FILES#PORT Transaction Template.xlsx" download aria-label="Download transactions template">Download template</a>',
'</article></div>',
'<div class="port-bulk-note"><strong>Adding actions or transactions?</strong> Use the PORT ID of an existing open incident. Records cannot be added to closed or void incidents.</div>',
'<ol class="port-bulk-steps" aria-label="How to upload">',
'<li><strong>1. Prepare</strong><span>Download the template and follow its Example sheet.</span></li>',
'<li><strong>2. Upload</strong><span>Select your completed Excel file and template worksheet.</span></li>',
'<li><strong>3. Review</strong><span>Check the preview, then select Load Data. Correct any validation errors.</span></li>',
'</ol>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124140939Z')
,p_updated_on=>wwv_flow_imp.dz('20261124142540Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'PORT - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2102634289808461002
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452403249226046545)
,p_plug_name=>'PORT'
,p_static_id=>'port'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2675634334296186762
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452404886823046561)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15452403249226046545)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452404184747046554)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15452403249226046545)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452404571514046559)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15452403249226046545)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452403828125046553)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15452403249226046545)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2042262243893469891
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15452408946812046570)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>2649259608696030498
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15452408553197046569)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>2649259215081030497
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15452405276798046563)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>2649255938682030491
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(15452406252904046567)
,p_page_process_id=>wwv_flow_imp.id(15452405276798046563)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(15452406744936046568)
,p_page_process_id=>wwv_flow_imp.id(15452405276798046563)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(15452405781367046566)
,p_page_process_id=>wwv_flow_imp.id(15452405276798046563)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15452407160738046568)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>2649257822622030496
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(15452408177918046569)
,p_page_process_id=>wwv_flow_imp.id(15452407160738046568)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(15452407700869046569)
,p_page_process_id=>wwv_flow_imp.id(15452407160738046568)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20260831065150Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065150Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>4073832297226169690
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'06'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065157Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453107985315047223)
,p_plug_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_parent_plug_id=>wwv_flow_imp.id(15453107241326047222)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(15453104035068047218)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2069471208528591807
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_created_on=>wwv_flow_imp.dz('20260831065157Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065157Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453102348352047212)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2532939663579242476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(15452397197941045641)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4073839682315169711
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453107241326047222)
,p_plug_name=>'Column 1'
,p_static_id=>'column-1'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3372714138756020509
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453107707128047223)
,p_plug_name=>'User Interface'
,p_static_id=>'user-interface'
,p_parent_plug_id=>wwv_flow_imp.id(15453107241326047222)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(15453103215878047216)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2069471208528591807
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(15452401771762046516)
,p_created_on=>wwv_flow_imp.dz('20260831065157Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065157Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Application Appearance'
,p_alias=>'APPLICATION-APPEARANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Appearance'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401771762046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the default color scheme used to display the application.</p>',
'<p>If <strong>Allow End Users to choose Theme Style</strong> is checked, then each end user can select from the available theme styles by clicking the <em>Customize</em> link in the bottom left corner of the Home page.</p>'))
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452411887906046660)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452411939232046660)
,p_plug_name=>'Configure Appearance'
,p_static_id=>'configure-appearance'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452413023251046662)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15452411887906046660)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(15452413529916046663)
,p_button_id=>wwv_flow_imp.id(15452413023251046662)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452414007752046667)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15452411887906046660)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(15452414525692046667)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452414744747046668)
,p_name=>'P10010_DESKTOP_THEME_STYLE_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15452411939232046660)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Desktop Theme Style'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.theme_style_id',
'from apex_application_theme_styles s,',
'    apex_application_themes t',
'where s.application_id = t.application_id',
'    and s.theme_number = t.theme_number',
'    and s.application_id = :app_id',
'    and s.is_current = ''Yes'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DESKTOP THEME STYLES'
,p_cHeight=>1
,p_grid_label_column_span=>3
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select null',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = t.application_id',
'   and s.theme_number   = t.theme_number',
'   and s.application_id = :app_id'))
,p_display_when_type=>'EXISTS'
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_restricted_characters=>'WEB_SAFE'
,p_inline_help_text=>'The default Theme Style applies to all users.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452415523722046710)
,p_name=>'P10010_END_USER_STYLE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15452411939232046660)
,p_use_cache_before_default=>'NO'
,p_prompt=>'End User Theme Preference'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select a.theme_style_by_user_pref',
'  from apex_applications a',
' where a.application_id  = :app_id'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'USER_THEME_PREFERENCE'
,p_grid_label_column_span=>0
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'If checked, end users may choose their own Theme Style using the Customize link.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15452417003022046713)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save End User Style Preference'
,p_static_id=>'save-end-user-style-preference'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_enabled boolean := case when :P10010_END_USER_STYLE = ''Yes'' then true else false end;',
'begin',
'    for l_theme in ( select theme_number',
'                       from apex_applications',
'                      where application_id  = :APP_ID )',
'    loop',
'        if l_enabled then',
'            apex_theme.enable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'        else',
'            apex_theme.disable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'            apex_theme.clear_all_users_style(:APP_ID);',
'        end if;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>2649267664906030641
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15452416565857046712)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save Theme Style'
,p_static_id=>'save-theme-style'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10010_DESKTOP_THEME_STYLE_ID is not null then',
'    for l_theme in (select theme_number',
'                      from apex_application_themes',
'                     where application_id = :app_id',
'                       and is_current     = ''Yes'')',
'    loop',
'        apex_util.set_current_theme_style (',
'            p_theme_number   => l_theme.theme_number,',
'            p_theme_style_id => :P10010_DESKTOP_THEME_STYLE_ID',
'            );',
'    end loop;',
'end if;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>2649267227741030640
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10020
begin
wwv_flow_imp_page.create_page(
 p_id=>10020
,p_name=>'Activity Dashboard'
,p_alias=>'ACTIVITY-DASHBOARD'
,p_page_mode=>'MODAL'
,p_step_title=>'Activity Dashboard'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452418229151046714)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452417384251046714)
,p_plug_name=>'Hourly Page Events'
,p_static_id=>'hourly-page-events'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(15452417485696046714)
,p_region_id=>wwv_flow_imp.id(15452417384251046714)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_time_axis_type=>'enabled'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(15452419452327046716)
,p_chart_id=>wwv_flow_imp.id(15452417485696046714)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with nw as (',
'    -- APEX_ACTIVITY_LOG uses dates; convert system time to local time zone.',
'    select from_tz( cast( sysdate as timestamp ), to_char( systimestamp, ''TZR'' ) ) at local as tm from sys.dual',
'),',
'window as (',
'    select',
'         trunc(nw.tm - ((level-1)/24),''HH'') start_tm,',
'         trunc(nw.tm - ((level-2)/24),''HH'') end_tm,',
'         trunc(sysdate-((level-1)/24),''HH'') log_start_tm,',
'         trunc(sysdate-((level-2)/24),''HH'') log_end_tm',
'    from nw',
'    connect by level <= round( 24 * ( 1/24/60/60 * nvl(:P10020_TIMEFRAME,1) ) )',
')',
'select w.start_tm log_time,',
'       ( select count(*)',
'           from apex_activity_log l',
'          where l.flow_id = :app_id',
'            and l.time_stamp between w.log_start_tm and w.log_end_tm ) as value',
'from window w',
'order by 1'))
,p_max_row_count=>350
,p_ajax_items_to_submit=>'P10020_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LOG_TIME'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(15452420650917046719)
,p_chart_id=>wwv_flow_imp.id(15452417485696046714)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_type=>'datetime-short'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'on'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(15452420038741046718)
,p_chart_id=>wwv_flow_imp.id(15452417485696046714)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(15452418124397046714)
,p_name=>'Latest Activity'
,p_static_id=>'latest-activity'
,p_template=>4073835273271169698
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_new_grid_row=>false
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc       as username,',
'       max(time_stamp) as last_activity',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10020_TIMEFRAME )',
'   and userid_lc  is not null',
' group by userid_lc',
' order by 2 desc'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10020_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No activities found'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15452429494049046971)
,p_query_column_id=>2
,p_column_alias=>'LAST_ACTIVITY'
,p_column_display_sequence=>2
,p_column_heading=>'Last Activity'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15452429118799046971)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452417584004046714)
,p_plug_name=>'Most Active Pages'
,p_static_id=>'most-active-pages'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(15452417696049046714)
,p_region_id=>wwv_flow_imp.id(15452417584004046714)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(15452424401113046725)
,p_chart_id=>wwv_flow_imp.id(15452417696049046714)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select x.step_id||''. ''||(select page_name from apex_application_pages p where p.application_id = :app_id and page_id = x.step_id) label, ',
'        value',
'from ( select step_id,',
'              count(*) as value',
'         from apex_activity_log',
'        where flow_id = :app_id',
'          and time_stamp >= sysdate - ( 1/24/60/60 * :P10020_TIMEFRAME )',
'          and step_id is not null',
'        group by step_id',
'        order by 2 desc',
'     ) x'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10020_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(15452424947467046725)
,p_chart_id=>wwv_flow_imp.id(15452417696049046714)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(15452425583754046725)
,p_chart_id=>wwv_flow_imp.id(15452417696049046714)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(15452418030546046714)
,p_name=>'Recent Errors'
,p_static_id=>'recent-errors'
,p_template=>4073835273271169698
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sqlerrm    label,',
'       time_stamp value',
'  from apex_activity_log',
' where flow_id    = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10020_TIMEFRAME )',
'   and sqlerrm    is not null',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10020_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15452426747640046962)
,p_query_column_id=>1
,p_column_alias=>'LABEL'
,p_column_display_sequence=>1
,p_column_heading=>'Label'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15452427223146046965)
,p_query_column_id=>2
,p_column_alias=>'VALUE'
,p_column_display_sequence=>2
,p_column_heading=>'Value'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452417785606046714)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(15452417932356046714)
,p_region_id=>wwv_flow_imp.id(15452417785606046714)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(15452421940095046722)
,p_chart_id=>wwv_flow_imp.id(15452417932356046714)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') ) as label,',
'       count(*) as value',
'from apex_activity_log',
'where flow_id = :app_id',
'and time_stamp >= sysdate - ( 1/24/60/60 * :P10020_TIMEFRAME )',
'group by nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') )',
'order by 2 desc'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10020_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20260831065151Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065151Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(15452422624242046723)
,p_chart_id=>wwv_flow_imp.id(15452417932356046714)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(15452423106028046723)
,p_chart_id=>wwv_flow_imp.id(15452417932356046714)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20260831065152Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065152Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452430810688046974)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15452417384251046714)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2350584059425431644
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10021:&APP_SESSION.::&DEBUG.:RP,10021::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452431561910046975)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15452417785606046714)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user-2'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2350584059425431644
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10021:&APP_SESSION.::&DEBUG.:RP,10021::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452431233789046975)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15452417584004046714)
,p_button_name=>'VIEW_ACTIVITY_DETAILS'
,p_static_id=>'view-activity-details'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2350584059425431644
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10024:&APP_SESSION.::&DEBUG.:RP,10024::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452432024253046976)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(15452418030546046714)
,p_button_name=>'VIEW_RECENT_ERRORS'
,p_static_id=>'view-recent-errors'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2350584059425431644
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10022:&APP_SESSION.::&DEBUG.:RP,10022::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452418245045046714)
,p_name=>'P10020_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15452418229151046714)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15452418344041046714)
,p_name=>'Change Filters'
,p_static_id=>'change-filters'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10020_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452433571860046980)
,p_event_id=>wwv_flow_imp.id(15452418344041046714)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452417384251046714)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452434060249046982)
,p_event_id=>wwv_flow_imp.id(15452418344041046714)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452417785606046714)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452434583642046983)
,p_event_id=>wwv_flow_imp.id(15452418344041046714)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-3'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452417584004046714)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452435125413046983)
,p_event_id=>wwv_flow_imp.id(15452418344041046714)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-4'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452418030546046714)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452435546953046984)
,p_event_id=>wwv_flow_imp.id(15452418344041046714)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-5'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452418124397046714)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065154Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10021
begin
wwv_flow_imp_page.create_page(
 p_id=>10021
,p_name=>'Top Users'
,p_alias=>'TOP-USERS'
,p_page_mode=>'MODAL'
,p_step_title=>'Top Users'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.hour-graph { display: table; width: 100%; }',
'span.hour { display: table-cell; padding: 0; font-size: 11px; text-align: center; min-width: 32px; }',
'span.hour-label { opacity: 0.5; }',
'span.hour-value { display: block; }',
'span.hour { background-color: var(--ut-palette-success); color:  var(--ut-palette-success-contrast); }',
'span.hour.is-null { background-color: var(--ut-component-highlight-background-color); color: var(--ut-component-text-default-color); }',
'span.hour.is-over1k { background-color: var(--ut-palette-primary); color:  var(--ut-palette-primary-contrast); }'))
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this report and chart to see the users with the most page views for the specified timeframe.</p>',
'<p>Select the reporting timeframe (Default = 1 day) and choose between the report and chart icons at the top of the page.</p>',
'<p>For the interactive report, use the search field, or select the <strong>User</strong> column heading, to select a specific user. You can perform numerous functions by clicking the <strong>Actions</strong> button, such as columns displayed / hidden'
||', rows per page, filter, and so forth. Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453070087493047097)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453070019657047097)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select the_user,',
'    ''<div class="hour-graph">''||',
'        ''<span class="hour''|| case when h00 = 0 then '' is-null'' when h00 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 0</span> <span class="hour-value">''|| ',
'        case when h00 > 999 then to_char((h00/1000),''99999999D0'') ||''k'' else to_char(h00) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h01 = 0 then '' is-null'' when h01 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 1</span> <span class="hour-value">''|| ',
'        case when h01 > 999 then to_char((h01/1000),''99999999D0'') ||''k'' else to_char(h01) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h02 = 0 then '' is-null'' when h02 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 2</span> <span class="hour-value">''|| ',
'        case when h02 > 999 then to_char((h02/1000),''99999999D0'') ||''k'' else to_char(h02) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h03 = 0 then '' is-null'' when h03 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 3</span> <span class="hour-value">''|| ',
'        case when h03 > 999 then to_char((h03/1000),''99999999D0'') ||''k'' else to_char(h03) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h04 = 0 then '' is-null'' when h04 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 4</span> <span class="hour-value">''|| ',
'        case when h04 > 999 then to_char((h04/1000),''99999999D0'') ||''k'' else to_char(h04) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h05 = 0 then '' is-null'' when h05 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 5</span> <span class="hour-value">''|| ',
'        case when h05 > 999 then to_char((h05/1000),''99999999D0'') ||''k'' else to_char(h05) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h06 = 0 then '' is-null'' when h06 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 6</span> <span class="hour-value">''|| ',
'        case when h06 > 999 then to_char((h06/1000),''99999999D0'') ||''k'' else to_char(h06) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h07 = 0 then '' is-null'' when h07 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 7</span> <span class="hour-value">''|| ',
'        case when h07 > 999 then to_char((h07/1000),''99999999D0'') ||''k'' else to_char(h07) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h08 = 0 then '' is-null'' when h08 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 8</span> <span class="hour-value">''|| ',
'        case when h08 > 999 then to_char((h08/1000),''99999999D0'') ||''k'' else to_char(h08) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h09 = 0 then '' is-null'' when h09 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 9</span> <span class="hour-value">''|| ',
'        case when h09 > 999 then to_char((h09/1000),''99999999D0'') ||''k'' else to_char(h09) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h10 = 0 then '' is-null'' when h10 > 999 then '' is-over1k'' end ||''"><span class="hour-label">10</span> <span class="hour-value">''|| ',
'        case when h10 > 999 then to_char((h10/1000),''99999999D0'') ||''k'' else to_char(h10) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h11 = 0 then '' is-null'' when h11 > 999 then '' is-over1k'' end ||''"><span class="hour-label">11</span> <span class="hour-value">''|| ',
'        case when h11 > 999 then to_char((h11/1000),''99999999D0'') ||''k'' else to_char(h11) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h12 = 0 then '' is-null'' when h12 > 999 then '' is-over1k'' end ||''"><span class="hour-label">12</span> <span class="hour-value">''|| ',
'        case when h12 > 999 then to_char((h12/1000),''99999999D0'') ||''k'' else to_char(h12) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h13 = 0 then '' is-null'' when h13 > 999 then '' is-over1k'' end ||''"><span class="hour-label">13</span> <span class="hour-value">''|| ',
'        case when h13 > 999 then to_char((h13/1000),''99999999D0'') ||''k'' else to_char(h13) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h14 = 0 then '' is-null'' when h14 > 999 then '' is-over1k'' end ||''"><span class="hour-label">14</span> <span class="hour-value">''|| ',
'        case when h14 > 999 then to_char((h14/1000),''99999999D0'') ||''k'' else to_char(h14) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h15 = 0 then '' is-null'' when h15 > 999 then '' is-over1k'' end ||''"><span class="hour-label">15</span> <span class="hour-value">''|| ',
'        case when h15 > 999 then to_char((h15/1000),''99999999D0'') ||''k'' else to_char(h15) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h16 = 0 then '' is-null'' when h16 > 999 then '' is-over1k'' end ||''"><span class="hour-label">16</span> <span class="hour-value">''|| ',
'        case when h16 > 999 then to_char((h16/1000),''99999999D0'') ||''k'' else to_char(h16) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h17 = 0 then '' is-null'' when h17 > 999 then '' is-over1k'' end ||''"><span class="hour-label">17</span> <span class="hour-value">''|| ',
'        case when h17 > 999 then to_char((h17/1000),''99999999D0'') ||''k'' else to_char(h17) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h18 = 0 then '' is-null'' when h18 > 999 then '' is-over1k'' end ||''"><span class="hour-label">18</span> <span class="hour-value">''|| ',
'        case when h18 > 999 then to_char((h18/1000),''99999999D0'') ||''k'' else to_char(h18) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h19 = 0 then '' is-null'' when h19 > 999 then '' is-over1k'' end ||''"><span class="hour-label">19</span> <span class="hour-value">''|| ',
'        case when h19 > 999 then to_char((h19/1000),''99999999D0'') ||''k'' else to_char(h19) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h20 = 0 then '' is-null'' when h20 > 999 then '' is-over1k'' end ||''"><span class="hour-label">20</span> <span class="hour-value">''|| ',
'        case when h20 > 999 then to_char((h20/1000),''99999999D0'') ||''k'' else to_char(h20) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h21 = 0 then '' is-null'' when h21 > 999 then '' is-over1k'' end ||''"><span class="hour-label">21</span> <span class="hour-value">''|| ',
'        case when h21 > 999 then to_char((h21/1000),''99999999D0'') ||''k'' else to_char(h21) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h22 = 0 then '' is-null'' when h22 > 999 then '' is-over1k'' end ||''"><span class="hour-label">22</span> <span class="hour-value">''|| ',
'        case when h22 > 999 then to_char((h22/1000),''99999999D0'') ||''k'' else to_char(h22) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h23 = 0 then '' is-null'' when h23 > 999 then '' is-over1k'' end ||''"><span class="hour-label">23</span> <span class="hour-value">''|| ',
'        case when h23 > 999 then to_char((h23/1000),''99999999D0'') ||''k'' else to_char(h23) end ||''</span></span>''||',
'        ''</div>'' hours,',
'        page_events,',
'    median_elapsed,',
'    rows_fetched,',
'    ir_searches,',
'    errors,',
'    most_recent',
'    from (  ',
'    select userid_lc                    as the_user,',
'        count(*)                        as page_events,',
'        median(elap)                    as median_elapsed,',
'        sum(num_rows)                   as rows_fetched,',
'        sum(decode(ir_search,null,0,1)) as ir_searches,',
'        sum(decode(sqlerrm,null,0,1))   as errors,',
'        max(time_stamp)                 as most_recent,',
'        sum(decode(to_char(time_stamp,''HH24''),0,1,0)) h00,',
'        sum(decode(to_char(time_stamp,''HH24''),1,1,0)) h01,',
'        sum(decode(to_char(time_stamp,''HH24''),2,1,0)) h02,',
'        sum(decode(to_char(time_stamp,''HH24''),3,1,0)) h03,',
'        sum(decode(to_char(time_stamp,''HH24''),4,1,0)) h04,',
'        sum(decode(to_char(time_stamp,''HH24''),5,1,0)) h05,',
'        sum(decode(to_char(time_stamp,''HH24''),6,1,0)) h06,',
'        sum(decode(to_char(time_stamp,''HH24''),7,1,0)) h07,',
'        sum(decode(to_char(time_stamp,''HH24''),8,1,0)) h08,',
'        sum(decode(to_char(time_stamp,''HH24''),9,1,0)) h09,',
'        sum(decode(to_char(time_stamp,''HH24''),10,1,0)) h10,',
'        sum(decode(to_char(time_stamp,''HH24''),11,1,0)) h11,',
'        sum(decode(to_char(time_stamp,''HH24''),12,1,0)) h12,',
'        sum(decode(to_char(time_stamp,''HH24''),13,1,0)) h13,',
'        sum(decode(to_char(time_stamp,''HH24''),14,1,0)) h14,',
'        sum(decode(to_char(time_stamp,''HH24''),15,1,0)) h15,',
'        sum(decode(to_char(time_stamp,''HH24''),16,1,0)) h16,',
'        sum(decode(to_char(time_stamp,''HH24''),17,1,0)) h17,',
'        sum(decode(to_char(time_stamp,''HH24''),18,1,0)) h18,',
'        sum(decode(to_char(time_stamp,''HH24''),19,1,0)) h19,',
'        sum(decode(to_char(time_stamp,''HH24''),20,1,0)) h20,',
'        sum(decode(to_char(time_stamp,''HH24''),21,1,0)) h21,',
'        sum(decode(to_char(time_stamp,''HH24''),22,1,0)) h22,',
'        sum(decode(to_char(time_stamp,''HH24''),23,1,0)) h23',
'    from apex_activity_log l',
'    where flow_id = :APP_ID',
'        and time_stamp >= sysdate - ( 1/24/60/60 * :P10021_TIMEFRAME )',
'        and userid is not null',
'    group by userid_lc) x'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(15453071088540047097)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>2649921750424031025
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453074768144047118)
,p_db_column_name=>'ERRORS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453072786609047111)
,p_db_column_name=>'HOURS'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Activity by Hour'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453074380845047116)
,p_db_column_name=>'IR_SEARCHES'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'IR Search'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453073585391047114)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453075160022047119)
,p_db_column_name=>'MOST_RECENT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Most_Recent'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453073176613047112)
,p_db_column_name=>'PAGE_EVENTS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Page Events'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453073962896047115)
,p_db_column_name=>'ROWS_FETCHED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Rows Fetched'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453072437994047109)
,p_db_column_name=>'THE_USER'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(15453078178604047125)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'THE_USER:HOURS:PAGE_EVENTS'
,p_sort_column_1=>'PAGE_EVENTS'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'MOST_RECENT'
,p_sort_direction_2=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453070272339047097)
,p_plug_name=>'Top Users Chart'
,p_static_id=>'top-users-chart'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P10021_VIEW_AS'
,p_plug_display_when_cond2=>'CHART'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(15453070380490047097)
,p_region_id=>wwv_flow_imp.id(15453070272339047097)
,p_chart_type=>'donut'
,p_height=>'600'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>.02
,p_pie_selection_effect=>'highlight'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function( options ){ ',
'',
'    this.pieSliceLabel = function(dataContext) {',
'        var series_name,',
'            percent = Math.round(dataContext.value/dataContext.totalValue*100);',
'        ',
'        if ( dataContext.seriesData ) {',
'            series_name = dataContext.seriesData.name;',
'        } else {',
'            series_name = ''Other'';',
'        }',
'        return series_name + " " + percent + "% ( " + dataContext.value + " )";',
'    }',
'    ',
'    // Set chart initialization options ',
'    options.dataLabel = pieSliceLabel; ',
'    return options; ',
'}'))
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(15453081637465047130)
,p_chart_id=>wwv_flow_imp.id(15453070380490047097)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc as userid,',
'       count(*) as page_views',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10021_TIMEFRAME )',
'   and userid     is not null',
' group by userid_lc',
' order by 2'))
,p_ajax_items_to_submit=>'P10021_TIMEFRAME'
,p_series_type=>'donut'
,p_items_value_column_name=>'PAGE_VIEWS'
,p_items_label_column_name=>'USERID'
,p_items_label_rendered=>true
,p_items_label_position=>'outsideSlice'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15453078930279047127)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15453070019657047097)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453070686393047097)
,p_name=>'P10021_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15453070087493047097)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453070531443047097)
,p_name=>'P10021_VIEW_AS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15453070087493047097)
,p_prompt=>'View As'
,p_source=>'REPORT'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'VIEW_AS_REPORT_CHART'
,p_field_template=>2042262243893469891
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'number_of_columns', '2',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15453070220742047097)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10021_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15453080186616047128)
,p_event_id=>wwv_flow_imp.id(15453070220742047097)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15453070019657047097)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15453083622062047133)
,p_event_id=>wwv_flow_imp.id(15453070220742047097)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15453070019657047097)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10022
begin
wwv_flow_imp_page.create_page(
 p_id=>10022
,p_name=>'Application Error Log'
,p_alias=>'APPLICATION-ERROR-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Error Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of all unexpected errors logged by this application.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back t'
||'o the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452462512711047082)
,p_plug_name=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id,',
'       userid,',
'       time_stamp err_time,',
'       sqlerrm,',
'       sqlerrm_component_type,',
'       sqlerrm_component_name',
'  from apex_activity_log',
' where flow_id = :app_id',
'   and sqlerrm is not null'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(15452463118289047082)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>2649313780173031010
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452465144934047090)
,p_db_column_name=>'ERR_TIME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Err Time'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452465549565047091)
,p_db_column_name=>'SQLERRM'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453066424415047093)
,p_db_column_name=>'SQLERRM_COMPONENT_NAME'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452466027664047092)
,p_db_column_name=>'SQLERRM_COMPONENT_TYPE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Context'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452464338383047087)
,p_db_column_name=>'STEP_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452464761609047088)
,p_db_column_name=>'USERID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(15453068855330047096)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STEP_ID:USERID:ERR_TIME:SQLERRM:SQLERRM_COMPONENT_TYPE:SQLERRM_COMPONENT_NAME'
,p_sort_column_1=>'ERROR_TIME'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15453069624793047096)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15452462512711047082)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10023
begin
wwv_flow_imp_page.create_page(
 p_id=>10023
,p_name=>'Page Performance'
,p_alias=>'PAGE-PERFORMANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Performance'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the page performance and popularity. The report is ordered by <strong>Weighted Performance</strong> which is calculated by multiplying the Median Elapsed time and number of Page Views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452448031734047047)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452447843883047047)
,p_plug_name=>'Page Performance'
,p_static_id=>'page-performance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id page,',
'    (   select page_name',
'        from apex_application_pages p',
'        where p.page_id = l.step_id',
'            and p.application_id = :app_id ) page_name,',
'    median(elap)                   median_elapsed,',
'    count(*) * median(elap)        weighted_performance,',
'    sum(decode(sqlerrm,null,0,1))  errors,',
'    count(distinct userid)         distinct_users,',
'    count(distinct session_id)     application_sessions,',
'    count(*)                       page_views,',
'    max(elap)                      max_elapsed,',
'    sum(nvl(num_rows,0))           total_rows,',
'    sum(decode(page_mode,''P'',1,0)) partial_page_views,',
'    sum(decode(page_mode,''D'',1,0)) full_page_views,',
'    min(elap)                      min_elapsed,',
'    avg(elap)                      avg_elapsed',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10023_TIMEFRAME )',
'    and userid is not null',
'group by step_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(15452448458757047048)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>2649299120641030976
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452452216730047066)
,p_db_column_name=>'APPLICATION_SESSIONS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Application Sessions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452454973566047073)
,p_db_column_name=>'AVG_ELAPSED'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Avg Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452451747532047065)
,p_db_column_name=>'DISTINCT_USERS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Distinct Users'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452451360252047064)
,p_db_column_name=>'ERRORS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452454146965047071)
,p_db_column_name=>'FULL_PAGE_VIEWS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Full Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452453022650047068)
,p_db_column_name=>'MAX_ELAPSED'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Max Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452450604884047062)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452454627573047072)
,p_db_column_name=>'MIN_ELAPSED'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Min Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452449820524047060)
,p_db_column_name=>'PAGE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452450152726047061)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452452619909047067)
,p_db_column_name=>'PAGE_VIEWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452453800223047070)
,p_db_column_name=>'PARTIAL_PAGE_VIEWS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Partial Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452453408959047069)
,p_db_column_name=>'TOTAL_ROWS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Total Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452450957984047063)
,p_db_column_name=>'WEIGHTED_PERFORMANCE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Weighted Performance'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D99'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(15452459920174047079)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE:PAGE_NAME:MEDIAN_ELAPSED:WEIGHTED_PERFORMANCE:ERRORS:DISTINCT_USERS:APPLICATION_SESSIONS:PAGE_VIEWS'
,p_sort_column_1=>'WEIGHTED_PERFORMANCE'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'PAGE_VIEWS'
,p_sort_direction_2=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452460561739047080)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15452447843883047047)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452447765931047047)
,p_name=>'P10023_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15452448031734047047)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15452448128561047047)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10023_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452461895269047081)
,p_event_id=>wwv_flow_imp.id(15452448128561047047)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452447843883047047)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10024
begin
wwv_flow_imp_page.create_page(
 p_id=>10024
,p_name=>'Page Views'
,p_alias=>'PAGE-VIEWS'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Views'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the most recent page views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452436239342046984)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2127905476394690047
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15452436196048046984)
,p_plug_name=>'Page Views'
,p_static_id=>'page-views'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    step_id||''. ''||(select page_name',
'                    from apex_application_pages p',
'                    where p.page_id = l.step_id',
'                        and p.application_id = :APP_ID) page_name,',
'    userid_lc     user_id,',
'    time_stamp    timestamp,',
'    elap          elapsed,',
'    step_id       page,',
'    decode(page_mode,''P'',''Partial'',''D'',''Full'',page_mode) page_mode,',
'    component_name,',
'    num_rows,',
'    ir_search,',
'    sqlerrm  error',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10024_TIMEFRAME )',
'    and userid is not null',
'    and step_id is not null',
'order by time_stamp desc'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(15452436768324046985)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>2649287430208030913
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452440470494047021)
,p_db_column_name=>'COMPONENT_NAME'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452439240544047018)
,p_db_column_name=>'ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452441619305047024)
,p_db_column_name=>'ERROR'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452441281036047023)
,p_db_column_name=>'IR_SEARCH'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'IR Search'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452440882105047022)
,p_db_column_name=>'NUM_ROWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Num Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452439691366047019)
,p_db_column_name=>'PAGE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452440132522047020)
,p_db_column_name=>'PAGE_MODE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452438104505047006)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452438876709047016)
,p_db_column_name=>'TIMESTAMP'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Timestamp'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15452438468506047015)
,p_db_column_name=>'USER_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065154Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(15452445256483047037)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:USER_ID:TIMESTAMP:ELAPSED:PAGE_MODE'
,p_sort_column_1=>'TIMESTAMP'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15452445969617047041)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15452436196048046984)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15452436051422046984)
,p_name=>'P10024_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15452436239342046984)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2320077351817916916
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15452436380166046984)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10024_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(15452447245508047047)
,p_event_id=>wwv_flow_imp.id(15452436380166046984)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(15452436196048046984)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065155Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065155Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10025
begin
wwv_flow_imp_page.create_page(
 p_id=>10025
,p_name=>'Automations Log'
,p_alias=>'AUTOMATIONS-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Automations Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the automations log.</p>',
'<p>Review logged information about previous automation executions. The log contains start and end timestamps as well as details about processed rows (successful and with errors). Drill down into Messages to see individual messages for processed rows.'
||'</p>',
''))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453084220637047133)
,p_plug_name=>'Automations Log'
,p_static_id=>'automations-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2102002977963900996
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.id,',
'       l.start_timestamp,',
'       a.name automation_name,',
'       l.status,',
'       l.successful_row_count,',
'       l.error_row_count,',
'       (select count(1) from apex_automation_msg_log m where m.automation_log_id = l.id) msg_count,',
'       l.is_job,',
'       l.end_timestamp',
'  from apex_appl_automations a, apex_automation_log l',
' where a.automation_id = l.automation_id',
' and l.application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(15453084792249047134)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>2649935454133031062
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453086886371047180)
,p_db_column_name=>'AUTOMATION_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Automation'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453089324569047186)
,p_db_column_name=>'END_TIMESTAMP'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Ended'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453088064250047183)
,p_db_column_name=>'ERROR_ROW_COUNT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Error Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453086086649047177)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453088842630047185)
,p_db_column_name=>'IS_JOB'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Scheduled'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453088502993047184)
,p_db_column_name=>'MSG_COUNT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Message'
,p_column_link=>'f?p=&APP_ID.:10026:&APP_SESSION.::&DEBUG.:RP,10026:P10026_LOG_ID:#ID#'
,p_column_linktext=>'#MSG_COUNT#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453086438669047179)
,p_db_column_name=>'START_TIMESTAMP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Started'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453087318965047181)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(15453087668481047182)
,p_db_column_name=>'SUCCESSFUL_ROW_COUNT'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Successful Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(15453092669889047190)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'START_TIMESTAMP:AUTOMATION_NAME:STATUS:SUCCESSFUL_ROW_COUNT:ERROR_ROW_COUNT:MSG_COUNT'
,p_sort_column_1=>'START_TIMESTAMP'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15453093434274047190)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(15453084220637047133)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2084305881903810008
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/pages/page_10026
begin
wwv_flow_imp_page.create_page(
 p_id=>10026
,p_name=>'Log Messages'
,p_alias=>'LOG-MESSAGES'
,p_page_mode=>'MODAL'
,p_step_title=>'Log Messages'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(15452402814857046526)
,p_step_template=>2101883943284197310
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(15452402481191046519)
,p_required_patch=>wwv_flow_imp.id(15452401093833046516)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_last_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15453094091857047191)
,p_plug_name=>'Automation Execution'
,p_static_id=>'automation-execution'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(15453096479496047194)
,p_name=>'Messages'
,p_static_id=>'messages'
,p_template=>2102002977963900996
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select message_timestamp,',
'       message,',
'       message_type,',
'       pk_value',
'  from apex_automation_msg_log',
' where automation_log_id = :P10026_LOG_ID'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'SHOW_ALL'
,p_query_row_count_max=>50
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15453097560049047201)
,p_query_column_id=>2
,p_column_alias=>'MESSAGE'
,p_column_display_sequence=>2
,p_column_heading=>'Message'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15453097154236047200)
,p_query_column_id=>1
,p_column_alias=>'MESSAGE_TIMESTAMP'
,p_column_display_sequence=>1
,p_column_heading=>'Timestamp'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_default_sort_dir=>'desc'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15453097984342047201)
,p_query_column_id=>3
,p_column_alias=>'MESSAGE_TYPE'
,p_column_display_sequence=>3
,p_column_heading=>'Message Type'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15453098416251047202)
,p_query_column_id=>4
,p_column_alias=>'PK_VALUE'
,p_column_display_sequence=>4
,p_column_heading=>'Primary Key Value'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453094863276047192)
,p_name=>'P10026_AUTOMATION_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15453094091857047191)
,p_prompt=>'Automation'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453094441425047191)
,p_name=>'P10026_LOG_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15453094091857047191)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453095261527047192)
,p_name=>'P10026_START_TIMESTAMP'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15453094091857047191)
,p_prompt=>'Started'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15453095737696047193)
,p_name=>'P10026_STATUS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15453094091857047191)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1610598304472262251
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15453096078164047193)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Log Detail'
,p_static_id=>'get-log-detail'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select automation_name,',
'       start_timestamp,',
'       status',
'  into :P10026_AUTOMATION_NAME,',
'       :P10026_START_TIMESTAMP,',
'       :P10026_STATUS',
'  from apex_automation_log',
' where id = :P10026_LOG_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>2649946740048031121
,p_created_on=>wwv_flow_imp.dz('20260831065156Z')
,p_updated_on=>wwv_flow_imp.dz('20260831065156Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/deployment/definition
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(13328264141205665101)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261005170635Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261207081058Z')
,p_created_by=>'PRAGYA.KAPOOR@ORACLE.COM'
,p_last_updated_by=>'PRAGYA.KAPOOR@ORACLE.COM'
);
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
