*"* ZPP — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zpp_<area>) and calls its port method.
CLASS zcl_zgw_pp_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_pp_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_bom TYPE REF TO zcl_zpp_bom.
    DATA lo_confirmation TYPE REF TO zcl_zpp_confirmation.
    DATA lo_plannedorder TYPE REF TO zcl_zpp_plannedorder.
    DATA lo_prodorder TYPE REF TO zcl_zpp_prodorder.
    CASE iv_entity_set_name.
      WHEN 'ProductionOrderSet'.
        CREATE OBJECT lo_prodorder.
        " assistance class: zcl_zpp_prodorder ; read FM: BAPI_PRODORD_GET_DETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_prodorder->zif_zpp_prodorder~prodord_get_detail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'PlannedOrderSet'.
        CREATE OBJECT lo_plannedorder.
        " assistance class: zcl_zpp_plannedorder ; read FM: BAPI_PLANNEDORDER_GET_DETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_plannedorder->zif_zpp_plannedorder~plannedorder_get_detail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'BomSet'.
        CREATE OBJECT lo_bom.
        " assistance class: zcl_zpp_bom ; read FM: BAPI_MAT_BOM_EXISTENCE_CHECK
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_bom->zif_zpp_bom~mat_bom_existence_check( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ProdConfProposalSet'.
        CREATE OBJECT lo_confirmation.
        " assistance class: zcl_zpp_confirmation ; read FM: BAPI_PRODORDCONF_GET_TT_PROP
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_confirmation->zif_zpp_confirmation~prodordconf_get_tt_prop( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_bom TYPE REF TO zcl_zpp_bom.
    DATA lo_confirmation TYPE REF TO zcl_zpp_confirmation.
    DATA lo_plannedorder TYPE REF TO zcl_zpp_plannedorder.
    DATA lo_prodorder TYPE REF TO zcl_zpp_prodorder.
    DATA lo_routing TYPE REF TO zcl_zpp_routing.
    CASE iv_action_name.
      WHEN 'ProdOrderCreate'.
        CREATE OBJECT lo_prodorder.
        " assistance class: zcl_zpp_prodorder ; write FM: BAPI_PRODORD_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_prodorder->zif_zpp_prodorder~prodord_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdOrderRelease'.
        CREATE OBJECT lo_prodorder.
        " assistance class: zcl_zpp_prodorder ; write FM: BAPI_PRODORD_RELEASE
        " TODO bind it_parameter -> adapter params
        " lo_prodorder->zif_zpp_prodorder~prodord_release( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdOrderChangeStatus'.
        CREATE OBJECT lo_prodorder.
        " assistance class: zcl_zpp_prodorder ; write FM: BAPI_PRODORD_CHANGE_STATUS
        " TODO bind it_parameter -> adapter params
        " lo_prodorder->zif_zpp_prodorder~prodord_change_status( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdOrderCancelTeco'.
        CREATE OBJECT lo_prodorder.
        " assistance class: zcl_zpp_prodorder ; write FM: BAPI_PRODORD_CANCEL_TECO
        " TODO bind it_parameter -> adapter params
        " lo_prodorder->zif_zpp_prodorder~prodord_cancel_teco( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdOrderCompleteTech'.
        CREATE OBJECT lo_prodorder.
        " assistance class: zcl_zpp_prodorder ; write FM: BAPI_PRODORD_COMPLETE_TECH
        " TODO bind it_parameter -> adapter params
        " lo_prodorder->zif_zpp_prodorder~prodord_complete_tech( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PlannedOrderCreate'.
        CREATE OBJECT lo_plannedorder.
        " assistance class: zcl_zpp_plannedorder ; write FM: BAPI_PLANNEDORDER_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_plannedorder->zif_zpp_plannedorder~plannedorder_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PlannedOrderChange'.
        CREATE OBJECT lo_plannedorder.
        " assistance class: zcl_zpp_plannedorder ; write FM: BAPI_PLANNEDORDER_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_plannedorder->zif_zpp_plannedorder~plannedorder_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PlannedOrderDelete'.
        CREATE OBJECT lo_plannedorder.
        " assistance class: zcl_zpp_plannedorder ; write FM: BAPI_PLANNEDORDER_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_plannedorder->zif_zpp_plannedorder~plannedorder_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BomCreate'.
        CREATE OBJECT lo_bom.
        " assistance class: zcl_zpp_bom ; write FM: BAPI_MATERIAL_BOM_GROUP_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_bom->zif_zpp_bom~material_bom_group_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BomMaintain'.
        CREATE OBJECT lo_bom.
        " assistance class: zcl_zpp_bom ; write FM: CSAP_MAT_BOM_MAINTAIN
        " TODO bind it_parameter -> adapter params
        " lo_bom->zif_zpp_bom~csap_mat_bom_maintain( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'RoutingCreate'.
        CREATE OBJECT lo_routing.
        " assistance class: zcl_zpp_routing ; write FM: BAPI_ROUTING_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_routing->zif_zpp_routing~routing_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'RoutingChange'.
        CREATE OBJECT lo_routing.
        " assistance class: zcl_zpp_routing ; write FM: CARO_ROUTING_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_routing->zif_zpp_routing~caro_routing_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdConfCreateTimeTicket'.
        CREATE OBJECT lo_confirmation.
        " assistance class: zcl_zpp_confirmation ; write FM: BAPI_PRODORDCONF_CREATE_TT
        " TODO bind it_parameter -> adapter params
        " lo_confirmation->zif_zpp_confirmation~prodordconf_create_tt( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdConfCreateHeader'.
        CREATE OBJECT lo_confirmation.
        " assistance class: zcl_zpp_confirmation ; write FM: BAPI_PRODORDCONF_CREATE_HDR
        " TODO bind it_parameter -> adapter params
        " lo_confirmation->zif_zpp_confirmation~prodordconf_create_hdr( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ProdConfCancel'.
        CREATE OBJECT lo_confirmation.
        " assistance class: zcl_zpp_confirmation ; write FM: BAPI_PRODORDCONF_CANCEL
        " TODO bind it_parameter -> adapter params
        " lo_confirmation->zif_zpp_confirmation~prodordconf_cancel( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
