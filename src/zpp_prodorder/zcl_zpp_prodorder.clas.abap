*"* ZPP — Production Order (BUS2005) adapter. Generated (phase 2).
*"* Optional zif_zpp_prodorder_exit runs before/after each FM call.
CLASS zcl_zpp_prodorder DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpp_prodorder.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpp_prodorder_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpp_prodorder_exit.
ENDCLASS.

CLASS zcl_zpp_prodorder IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpp_prodorder~prodord_get_detail.
    DATA l_collective_order TYPE BAPI_ORDER_FUNC_CNTRL-COLLECTIVE_ORDER.
    DATA l_number TYPE BAPI_ORDER_KEY-ORDER_NUMBER.
    DATA l_order_objects TYPE BAPI_PP_ORDER_OBJECTS.
    DATA l_return TYPE BAPIRET2.
    DATA l_component TYPE zif_zpp_types=>tt_bapi_order_component.
    DATA l_fsh_bundles TYPE zif_zpp_types=>tt_fsh_t_bndl_return.
    DATA l_header TYPE zif_zpp_types=>tt_bapi_order_header1.
    DATA l_operation TYPE zif_zpp_types=>tt_bapi_order_operation1.
    DATA l_position TYPE zif_zpp_types=>tt_bapi_order_item.
    DATA l_prod_rel_tool TYPE zif_zpp_types=>tt_bapi_order_prod_rel_tools.
    DATA l_sequence TYPE zif_zpp_types=>tt_bapi_order_sequence.
    DATA l_trigger_point TYPE zif_zpp_types=>tt_bapi_order_trigger_point.
    l_collective_order = collective_order.
    l_number = number.
    l_order_objects = order_objects.
    l_component = component.
    l_fsh_bundles = fsh_bundles.
    l_header = header.
    l_operation = operation.
    l_position = position.
    l_prod_rel_tool = prod_rel_tool.
    l_sequence = sequence.
    l_trigger_point = trigger_point.

    IF mo_exit IS BOUND.
      mo_exit->before_prodord_get_detail( CHANGING
        collective_order = l_collective_order
        number = l_number
        order_objects = l_order_objects
        return = l_return
        component = l_component
        fsh_bundles = l_fsh_bundles
        header = l_header
        operation = l_operation
        position = l_position
        prod_rel_tool = l_prod_rel_tool
        sequence = l_sequence
        trigger_point = l_trigger_point ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORD_GET_DETAIL'
      EXPORTING
        COLLECTIVE_ORDER = l_collective_order
        NUMBER           = l_number
        ORDER_OBJECTS    = l_order_objects
      IMPORTING
        RETURN = l_return
      TABLES
        COMPONENT     = l_component
        FSH_BUNDLES   = l_fsh_bundles
        HEADER        = l_header
        OPERATION     = l_operation
        POSITION      = l_position
        PROD_REL_TOOL = l_prod_rel_tool
        SEQUENCE      = l_sequence
        TRIGGER_POINT = l_trigger_point.

    IF mo_exit IS BOUND.
      mo_exit->after_prodord_get_detail( CHANGING
        collective_order = l_collective_order
        number = l_number
        order_objects = l_order_objects
        return = l_return
        component = l_component
        fsh_bundles = l_fsh_bundles
        header = l_header
        operation = l_operation
        position = l_position
        prod_rel_tool = l_prod_rel_tool
        sequence = l_sequence
        trigger_point = l_trigger_point ).
    ENDIF.

    return = l_return.
    component = l_component.
    fsh_bundles = l_fsh_bundles.
    header = l_header.
    operation = l_operation.
    position = l_position.
    prod_rel_tool = l_prod_rel_tool.
    sequence = l_sequence.
    trigger_point = l_trigger_point.
  ENDMETHOD.

  METHOD zif_zpp_prodorder~prodord_create.
    DATA l_orderdata TYPE BAPI_PP_ORDER_CREATE.
    DATA l_order_number TYPE BAPI_ORDER_KEY-ORDER_NUMBER.
    DATA l_order_type TYPE BAPI_ORDER_COPY-ORDER_TYPE.
    DATA l_return TYPE BAPIRET2.
    l_orderdata = orderdata.

    IF mo_exit IS BOUND.
      mo_exit->before_prodord_create( CHANGING
        orderdata = l_orderdata
        order_number = l_order_number
        order_type = l_order_type
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORD_CREATE'
      EXPORTING
        ORDERDATA = l_orderdata
      IMPORTING
        ORDER_NUMBER = l_order_number
        ORDER_TYPE   = l_order_type
        RETURN       = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_prodord_create( CHANGING
        orderdata = l_orderdata
        order_number = l_order_number
        order_type = l_order_type
        return = l_return ).
    ENDIF.

    order_number = l_order_number.
    order_type = l_order_type.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zpp_prodorder~prodord_release.
    DATA l_release_control TYPE BAPI_ORDER_FUNC_CNTRL-RELEASE_CNTRL.
    DATA l_work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP.
    DATA l_work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX.
    DATA l_return TYPE BAPIRET2.
    DATA l_application_log TYPE zif_zpp_types=>tt_bapi_order_application_log.
    DATA l_detail_return TYPE zif_zpp_types=>tt_bapi_order_return.
    DATA l_orders TYPE zif_zpp_types=>tt_bapi_order_key.
    l_release_control = release_control.
    l_work_process_group = work_process_group.
    l_work_process_max = work_process_max.
    l_application_log = application_log.
    l_detail_return = detail_return.
    l_orders = orders.

    IF mo_exit IS BOUND.
      mo_exit->before_prodord_release( CHANGING
        release_control = l_release_control
        work_process_group = l_work_process_group
        work_process_max = l_work_process_max
        return = l_return
        application_log = l_application_log
        detail_return = l_detail_return
        orders = l_orders ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORD_RELEASE'
      EXPORTING
        RELEASE_CONTROL    = l_release_control
        WORK_PROCESS_GROUP = l_work_process_group
        WORK_PROCESS_MAX   = l_work_process_max
      IMPORTING
        RETURN = l_return
      TABLES
        APPLICATION_LOG = l_application_log
        DETAIL_RETURN   = l_detail_return
        ORDERS          = l_orders.

    IF mo_exit IS BOUND.
      mo_exit->after_prodord_release( CHANGING
        release_control = l_release_control
        work_process_group = l_work_process_group
        work_process_max = l_work_process_max
        return = l_return
        application_log = l_application_log
        detail_return = l_detail_return
        orders = l_orders ).
    ENDIF.

    return = l_return.
    application_log = l_application_log.
    detail_return = l_detail_return.
    orders = l_orders.
  ENDMETHOD.

  METHOD zif_zpp_prodorder~prodord_change_status.
    " BAPI_PRODORD_CHANGE_STATUS: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zpp_error( ).
  ENDMETHOD.

  METHOD zif_zpp_prodorder~prodord_cancel_teco.
    " BAPI_PRODORD_CANCEL_TECO: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zpp_error( ).
  ENDMETHOD.

  METHOD zif_zpp_prodorder~prodord_complete_tech.
    DATA l_scope_compl_tech TYPE BAPI_ORDER_FUNC_CNTRL-SCOPE_COMPL_TECH.
    DATA l_work_process_group TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_GROUP.
    DATA l_work_process_max TYPE BAPI_ORDER_CNTRL_PARAM-WORK_PROC_MAX.
    DATA l_return TYPE BAPIRET2.
    DATA l_application_log TYPE zif_zpp_types=>tt_bapi_order_application_log.
    DATA l_detail_return TYPE zif_zpp_types=>tt_bapi_order_return.
    DATA l_orders TYPE zif_zpp_types=>tt_bapi_order_key.
    l_scope_compl_tech = scope_compl_tech.
    l_work_process_group = work_process_group.
    l_work_process_max = work_process_max.
    l_application_log = application_log.
    l_detail_return = detail_return.
    l_orders = orders.

    IF mo_exit IS BOUND.
      mo_exit->before_prodord_complete_tech( CHANGING
        scope_compl_tech = l_scope_compl_tech
        work_process_group = l_work_process_group
        work_process_max = l_work_process_max
        return = l_return
        application_log = l_application_log
        detail_return = l_detail_return
        orders = l_orders ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORD_COMPLETE_TECH'
      EXPORTING
        SCOPE_COMPL_TECH   = l_scope_compl_tech
        WORK_PROCESS_GROUP = l_work_process_group
        WORK_PROCESS_MAX   = l_work_process_max
      IMPORTING
        RETURN = l_return
      TABLES
        APPLICATION_LOG = l_application_log
        DETAIL_RETURN   = l_detail_return
        ORDERS          = l_orders.

    IF mo_exit IS BOUND.
      mo_exit->after_prodord_complete_tech( CHANGING
        scope_compl_tech = l_scope_compl_tech
        work_process_group = l_work_process_group
        work_process_max = l_work_process_max
        return = l_return
        application_log = l_application_log
        detail_return = l_detail_return
        orders = l_orders ).
    ENDIF.

    return = l_return.
    application_log = l_application_log.
    detail_return = l_detail_return.
    orders = l_orders.
  ENDMETHOD.

ENDCLASS.
