*"* ZPP — Production Order (BUS2005) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpp_prodorder PUBLIC.

  "! Wraps BAPI_PRODORD_GET_DETAIL.
  METHODS prodord_get_detail
    IMPORTING
      !collective_order TYPE BAPI_ORDER_FUNC_CNTRL-COLLECTIVE_ORDER OPTIONAL
      !number TYPE BAPI_ORDER_KEY-ORDER_NUMBER
      !order_objects TYPE BAPI_PP_ORDER_OBJECTS
    EXPORTING
      !return TYPE BAPIRET2
    CHANGING
      !component TYPE zif_zpp_types=>tt_bapi_order_component
      !fsh_bundles TYPE zif_zpp_types=>tt_fsh_t_bndl_return
      !header TYPE zif_zpp_types=>tt_bapi_order_header1
      !operation TYPE zif_zpp_types=>tt_bapi_order_operation1
      !position TYPE zif_zpp_types=>tt_bapi_order_item
      !prod_rel_tool TYPE zif_zpp_types=>tt_bapi_order_prod_rel_tools
      !sequence TYPE zif_zpp_types=>tt_bapi_order_sequence
      !trigger_point TYPE zif_zpp_types=>tt_bapi_order_trigger_point
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORD_CREATE.
  METHODS prodord_create
    IMPORTING
      !orderdata TYPE BAPI_PP_ORDER_CREATE
    EXPORTING
      !order_number TYPE BAPI_ORDER_KEY-ORDER_NUMBER
      !order_type TYPE BAPI_ORDER_COPY-ORDER_TYPE
      !return TYPE BAPIRET2
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORD_RELEASE.
  METHODS prodord_release
    IMPORTING
      !release_control TYPE BAPI_ORDER_FUNC_CNTRL-RELEASE_CNTRL
      !work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP OPTIONAL
      !work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX OPTIONAL
    EXPORTING
      !return TYPE BAPIRET2
    CHANGING
      !application_log TYPE zif_zpp_types=>tt_bapi_order_application_log
      !detail_return TYPE zif_zpp_types=>tt_bapi_order_return
      !orders TYPE zif_zpp_types=>tt_bapi_order_key
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORD_CHANGE_STATUS.
  "! No introspection JSON yet — stub signature.
  METHODS prodord_change_status RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORD_CANCEL_TECO.
  "! No introspection JSON yet — stub signature.
  METHODS prodord_cancel_teco RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORD_COMPLETE_TECH.
  METHODS prodord_complete_tech
    IMPORTING
      !scope_compl_tech TYPE BAPI_ORDER_FUNC_CNTRL-SCOPE_COMPL_TECH OPTIONAL
      !work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP OPTIONAL
      !work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX OPTIONAL
    EXPORTING
      !return TYPE BAPIRET2
    CHANGING
      !application_log TYPE zif_zpp_types=>tt_bapi_order_application_log
      !detail_return TYPE zif_zpp_types=>tt_bapi_order_return
      !orders TYPE zif_zpp_types=>tt_bapi_order_key
    RAISING zcx_zpp_error.

ENDINTERFACE.
