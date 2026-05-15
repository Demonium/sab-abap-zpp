*"* ZPP — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_pp_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_pp_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType ProductionOrder ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ProductionOrder' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Id' iv_abap_fieldname = 'ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Number' iv_abap_fieldname = 'NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Parameter' iv_abap_fieldname = 'PARAMETER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Row' iv_abap_fieldname = 'ROW' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Field' iv_abap_fieldname = 'FIELD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'System' iv_abap_fieldname = 'SYSTEM' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ProductionOrderSet' iv_entity_type_name = 'ProductionOrder' ).

    " --- EntityType PlannedOrder ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'PlannedOrder' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CapReqRecordid' iv_abap_fieldname = 'CAP_REQ_RECORDID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RoutingNo' iv_abap_fieldname = 'ROUTING_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaskListType' iv_abap_fieldname = 'TASK_LIST_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GroupKey' iv_abap_fieldname = 'GROUP_KEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GroupCounter' iv_abap_fieldname = 'GROUP_COUNTER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LastSchedDate' iv_abap_fieldname = 'LAST_SCHED_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProdFinDate' iv_abap_fieldname = 'PROD_FIN_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EarlyFinTime' iv_abap_fieldname = 'EARLY_FIN_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProdStartDate' iv_abap_fieldname = 'PROD_START_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EarlyStartTime' iv_abap_fieldname = 'EARLY_START_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SchedType' iv_abap_fieldname = 'SCHED_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BreakAllowInd' iv_abap_fieldname = 'BREAK_ALLOW_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SchedRedtnInd' iv_abap_fieldname = 'SCHED_REDTN_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SchedulingError' iv_abap_fieldname = 'SCHEDULING_ERROR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SchedSource' iv_abap_fieldname = 'SCHED_SOURCE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RoutingDate' iv_abap_fieldname = 'ROUTING_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    model->create_entity_set( iv_entity_set_name = 'PlannedOrderSet' iv_entity_type_name = 'PlannedOrder' ).

    " --- EntityType Bom ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Bom' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BomGroupIdentification' iv_abap_fieldname = 'BOM_GROUP_IDENTIFICATION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ObjectType' iv_abap_fieldname = 'OBJECT_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ObjectId' iv_abap_fieldname = 'OBJECT_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TechnicalType' iv_abap_fieldname = 'TECHNICAL_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BomUsage' iv_abap_fieldname = 'BOM_USAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BomGroup' iv_abap_fieldname = 'BOM_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CreatedInPlant' iv_abap_fieldname = 'CREATED_IN_PLANT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AuthGroup' iv_abap_fieldname = 'AUTH_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LtxtLang' iv_abap_fieldname = 'LTXT_LANG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LanguIso' iv_abap_fieldname = 'LANGU_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BomText' iv_abap_fieldname = 'BOM_TEXT' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'BomSet' iv_entity_type_name = 'Bom' ).

    " --- EntityType ProdConfProposal ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ProdConfProposal' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Id' iv_abap_fieldname = 'ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Number' iv_abap_fieldname = 'NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ProdConfProposalSet' iv_entity_type_name = 'ProdConfProposal' ).

    " --- FunctionImport ProdOrderCreate (BAPI_PRODORD_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'ProdOrderCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Orderdata' iv_abap_fieldname = 'ORDERDATA' )->set_type_edm_string( ).

    " --- FunctionImport ProdOrderRelease (BAPI_PRODORD_RELEASE) ---
    lo_action = model->create_action( iv_action_name = 'ProdOrderRelease' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ReleaseControl' iv_abap_fieldname = 'RELEASE_CONTROL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WorkProcessGroup' iv_abap_fieldname = 'WORK_PROCESS_GROUP' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WorkProcessMax' iv_abap_fieldname = 'WORK_PROCESS_MAX' )->set_type_edm_string( ).

    " --- FunctionImport ProdOrderChangeStatus (BAPI_PRODORD_CHANGE_STATUS) ---
    lo_action = model->create_action( iv_action_name = 'ProdOrderChangeStatus' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport ProdOrderCancelTeco (BAPI_PRODORD_CANCEL_TECO) ---
    lo_action = model->create_action( iv_action_name = 'ProdOrderCancelTeco' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport ProdOrderCompleteTech (BAPI_PRODORD_COMPLETE_TECH) ---
    lo_action = model->create_action( iv_action_name = 'ProdOrderCompleteTech' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ScopeComplTech' iv_abap_fieldname = 'SCOPE_COMPL_TECH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WorkProcessGroup' iv_abap_fieldname = 'WORK_PROCESS_GROUP' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'WorkProcessMax' iv_abap_fieldname = 'WORK_PROCESS_MAX' )->set_type_edm_string( ).

    " --- FunctionImport PlannedOrderCreate (BAPI_PLANNEDORDER_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'PlannedOrderCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Headerdata' iv_abap_fieldname = 'HEADERDATA' )->set_type_edm_string( ).

    " --- FunctionImport PlannedOrderChange (BAPI_PLANNEDORDER_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'PlannedOrderChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Headerdata' iv_abap_fieldname = 'HEADERDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Headerdatax' iv_abap_fieldname = 'HEADERDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Plannedorder' iv_abap_fieldname = 'PLANNEDORDER' )->set_type_edm_string( ).

    " --- FunctionImport PlannedOrderDelete (BAPI_PLANNEDORDER_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'PlannedOrderDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'LastOrder' iv_abap_fieldname = 'LAST_ORDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Plannedorder' iv_abap_fieldname = 'PLANNEDORDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UseCollUpdate' iv_abap_fieldname = 'USE_COLL_UPDATE' )->set_type_edm_string( ).

    " --- FunctionImport BomCreate (BAPI_MATERIAL_BOM_GROUP_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'BomCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'AllError' iv_abap_fieldname = 'ALL_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport BomMaintain (CSAP_MAT_BOM_MAINTAIN) ---
    lo_action = model->create_action( iv_action_name = 'BomMaintain' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Alternative' iv_abap_fieldname = 'ALTERNATIVE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'BomUsage' iv_abap_fieldname = 'BOM_USAGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ChangeNo' iv_abap_fieldname = 'CHANGE_NO' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlBomCreate' iv_abap_fieldname = 'FL_BOM_CREATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlCad' iv_abap_fieldname = 'FL_CAD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlCommitAndWait' iv_abap_fieldname = 'FL_COMMIT_AND_WAIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlComplete' iv_abap_fieldname = 'FL_COMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlDefaultValues' iv_abap_fieldname = 'FL_DEFAULT_VALUES' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlIdentifyByGuid' iv_abap_fieldname = 'FL_IDENTIFY_BY_GUID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlNewItem' iv_abap_fieldname = 'FL_NEW_ITEM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlNoChangeDoc' iv_abap_fieldname = 'FL_NO_CHANGE_DOC' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'FlRecursive' iv_abap_fieldname = 'FL_RECURSIVE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IStko' iv_abap_fieldname = 'I_STKO' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Material' iv_abap_fieldname = 'MATERIAL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Plant' iv_abap_fieldname = 'PLANT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'RevisionLevel' iv_abap_fieldname = 'REVISION_LEVEL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ValidFrom' iv_abap_fieldname = 'VALID_FROM' )->set_type_edm_string( ).

    " --- FunctionImport RoutingCreate (BAPI_ROUTING_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'RoutingCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Application' iv_abap_fieldname = 'APPLICATION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Bomusage' iv_abap_fieldname = 'BOMUSAGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Profile' iv_abap_fieldname = 'PROFILE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport RoutingChange (CARO_ROUTING_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'RoutingChange' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport ProdConfCreateTimeTicket (BAPI_PRODORDCONF_CREATE_TT) ---
    lo_action = model->create_action( iv_action_name = 'ProdConfCreateTimeTicket' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'CallOnInboundQueue' iv_abap_fieldname = 'CALL_ON_INBOUND_QUEUE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PostWrongEntries' iv_abap_fieldname = 'POST_WRONG_ENTRIES' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport ProdConfCreateHeader (BAPI_PRODORDCONF_CREATE_HDR) ---
    lo_action = model->create_action( iv_action_name = 'ProdConfCreateHeader' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'PostWrongEntries' iv_abap_fieldname = 'POST_WRONG_ENTRIES' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport ProdConfCancel (BAPI_PRODORDCONF_CANCEL) ---
    lo_action = model->create_action( iv_action_name = 'ProdConfCancel' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Confirmation' iv_abap_fieldname = 'CONFIRMATION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Confirmationcounter' iv_abap_fieldname = 'CONFIRMATIONCOUNTER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ConfText' iv_abap_fieldname = 'CONF_TEXT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PostgDate' iv_abap_fieldname = 'POSTG_DATE' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
