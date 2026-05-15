*"* ZPP — Production Order (BUS2005) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpp_prodorder constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpp_prodorder_exit PUBLIC.

  METHODS before_prodord_get_detail
    CHANGING
      !collective_order TYPE BAPI_ORDER_FUNC_CNTRL-COLLECTIVE_ORDER
      !number TYPE BAPI_ORDER_KEY-ORDER_NUMBER
      !order_objects TYPE BAPI_PP_ORDER_OBJECTS
      !return TYPE BAPIRET2
      !component TYPE zif_zpp_types=>tt_bapi_order_component
      !fsh_bundles TYPE zif_zpp_types=>tt_fsh_t_bndl_return
      !header TYPE zif_zpp_types=>tt_bapi_order_header1
      !operation TYPE zif_zpp_types=>tt_bapi_order_operation1
      !position TYPE zif_zpp_types=>tt_bapi_order_item
      !prod_rel_tool TYPE zif_zpp_types=>tt_bapi_order_prod_rel_tools
      !sequence TYPE zif_zpp_types=>tt_bapi_order_sequence
      !trigger_point TYPE zif_zpp_types=>tt_bapi_order_trigger_point.
  METHODS after_prodord_get_detail
    CHANGING
      !collective_order TYPE BAPI_ORDER_FUNC_CNTRL-COLLECTIVE_ORDER
      !number TYPE BAPI_ORDER_KEY-ORDER_NUMBER
      !order_objects TYPE BAPI_PP_ORDER_OBJECTS
      !return TYPE BAPIRET2
      !component TYPE zif_zpp_types=>tt_bapi_order_component
      !fsh_bundles TYPE zif_zpp_types=>tt_fsh_t_bndl_return
      !header TYPE zif_zpp_types=>tt_bapi_order_header1
      !operation TYPE zif_zpp_types=>tt_bapi_order_operation1
      !position TYPE zif_zpp_types=>tt_bapi_order_item
      !prod_rel_tool TYPE zif_zpp_types=>tt_bapi_order_prod_rel_tools
      !sequence TYPE zif_zpp_types=>tt_bapi_order_sequence
      !trigger_point TYPE zif_zpp_types=>tt_bapi_order_trigger_point.

  METHODS before_prodord_create
    CHANGING
      !orderdata TYPE BAPI_PP_ORDER_CREATE
      !order_number TYPE BAPI_ORDER_KEY-ORDER_NUMBER
      !order_type TYPE BAPI_ORDER_COPY-ORDER_TYPE
      !return TYPE BAPIRET2.
  METHODS after_prodord_create
    CHANGING
      !orderdata TYPE BAPI_PP_ORDER_CREATE
      !order_number TYPE BAPI_ORDER_KEY-ORDER_NUMBER
      !order_type TYPE BAPI_ORDER_COPY-ORDER_TYPE
      !return TYPE BAPIRET2.

  METHODS before_prodord_release
    CHANGING
      !release_control TYPE BAPI_ORDER_FUNC_CNTRL-RELEASE_CNTRL
      !work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP
      !work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX
      !return TYPE BAPIRET2
      !application_log TYPE zif_zpp_types=>tt_bapi_order_application_log
      !detail_return TYPE zif_zpp_types=>tt_bapi_order_return
      !orders TYPE zif_zpp_types=>tt_bapi_order_key.
  METHODS after_prodord_release
    CHANGING
      !release_control TYPE BAPI_ORDER_FUNC_CNTRL-RELEASE_CNTRL
      !work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP
      !work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX
      !return TYPE BAPIRET2
      !application_log TYPE zif_zpp_types=>tt_bapi_order_application_log
      !detail_return TYPE zif_zpp_types=>tt_bapi_order_return
      !orders TYPE zif_zpp_types=>tt_bapi_order_key.

  METHODS before_prodord_change_status.
  METHODS after_prodord_change_status.

  METHODS before_prodord_cancel_teco.
  METHODS after_prodord_cancel_teco.

  METHODS before_prodord_complete_tech
    CHANGING
      !scope_compl_tech TYPE BAPI_ORDER_FUNC_CNTRL-SCOPE_COMPL_TECH
      !work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP
      !work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX
      !return TYPE BAPIRET2
      !application_log TYPE zif_zpp_types=>tt_bapi_order_application_log
      !detail_return TYPE zif_zpp_types=>tt_bapi_order_return
      !orders TYPE zif_zpp_types=>tt_bapi_order_key.
  METHODS after_prodord_complete_tech
    CHANGING
      !scope_compl_tech TYPE BAPI_ORDER_FUNC_CNTRL-SCOPE_COMPL_TECH
      !work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP
      !work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX
      !return TYPE BAPIRET2
      !application_log TYPE zif_zpp_types=>tt_bapi_order_application_log
      !detail_return TYPE zif_zpp_types=>tt_bapi_order_return
      !orders TYPE zif_zpp_types=>tt_bapi_order_key.

ENDINTERFACE.
