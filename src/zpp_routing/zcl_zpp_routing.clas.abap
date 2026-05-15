*"* ZPP — Routing / Task list adapter. Generated (phase 2).
*"* Optional zif_zpp_routing_exit runs before/after each FM call.
CLASS zcl_zpp_routing DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpp_routing.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpp_routing_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpp_routing_exit.
ENDCLASS.

CLASS zcl_zpp_routing IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpp_routing~routing_create.
    DATA l_application TYPE BAPI1012_CONTROL_DATA-APPLICATION.
    DATA l_bomusage TYPE BAPI1012_CONTROL_DATA-BOM_USAGE.
    DATA l_profile TYPE BAPI1012_CONTROL_DATA-PROFILE.
    DATA l_testrun TYPE BAPIFLAG.
    DATA l_group TYPE BAPI1012_TSK_C-TASK_LIST_GROUP.
    DATA l_groupcounter TYPE BAPI1012_TSK_C-GROUP_COUNTER.
    DATA l_componentallocation TYPE zif_zpp_types=>tt_bapi1012_com_c.
    DATA l_inspcharacteristic TYPE zif_zpp_types=>tt_bapi1012_cha_c.
    DATA l_materialtaskallocation TYPE zif_zpp_types=>tt_bapi1012_mtk_c.
    DATA l_operation TYPE zif_zpp_types=>tt_bapi1012_opr_c.
    DATA l_productionresource TYPE zif_zpp_types=>tt_bapi1012_prt_c.
    DATA l_referenceoperation TYPE zif_zpp_types=>tt_bapi1012_ref_opr_c.
    DATA l_return TYPE zif_zpp_types=>tt_bapiret2.
    DATA l_sequence TYPE zif_zpp_types=>tt_bapi1012_seq_c.
    DATA l_suboperation TYPE zif_zpp_types=>tt_bapi1012_sub_opr_c.
    DATA l_task TYPE zif_zpp_types=>tt_bapi1012_tsk_c.
    DATA l_text TYPE zif_zpp_types=>tt_bapi1012_txt_c.
    DATA l_textallocation TYPE zif_zpp_types=>tt_bapi1012_txt_hdr_c.
    DATA l_workcenterreference TYPE zif_zpp_types=>tt_bapi1012_wc_ref_opr_c.
    l_application = application.
    l_bomusage = bomusage.
    l_profile = profile.
    l_testrun = testrun.
    l_componentallocation = componentallocation.
    l_inspcharacteristic = inspcharacteristic.
    l_materialtaskallocation = materialtaskallocation.
    l_operation = operation.
    l_productionresource = productionresource.
    l_referenceoperation = referenceoperation.
    l_return = return.
    l_sequence = sequence.
    l_suboperation = suboperation.
    l_task = task.
    l_text = text.
    l_textallocation = textallocation.
    l_workcenterreference = workcenterreference.

    IF mo_exit IS BOUND.
      mo_exit->before_routing_create( CHANGING
        application = l_application
        bomusage = l_bomusage
        profile = l_profile
        testrun = l_testrun
        group = l_group
        groupcounter = l_groupcounter
        componentallocation = l_componentallocation
        inspcharacteristic = l_inspcharacteristic
        materialtaskallocation = l_materialtaskallocation
        operation = l_operation
        productionresource = l_productionresource
        referenceoperation = l_referenceoperation
        return = l_return
        sequence = l_sequence
        suboperation = l_suboperation
        task = l_task
        text = l_text
        textallocation = l_textallocation
        workcenterreference = l_workcenterreference ).
    ENDIF.

    CALL FUNCTION 'BAPI_ROUTING_CREATE'
      EXPORTING
        APPLICATION = l_application
        BOMUSAGE    = l_bomusage
        PROFILE     = l_profile
        TESTRUN     = l_testrun
      IMPORTING
        GROUP        = l_group
        GROUPCOUNTER = l_groupcounter
      TABLES
        COMPONENTALLOCATION    = l_componentallocation
        INSPCHARACTERISTIC     = l_inspcharacteristic
        MATERIALTASKALLOCATION = l_materialtaskallocation
        OPERATION              = l_operation
        PRODUCTIONRESOURCE     = l_productionresource
        REFERENCEOPERATION     = l_referenceoperation
        RETURN                 = l_return
        SEQUENCE               = l_sequence
        SUBOPERATION           = l_suboperation
        TASK                   = l_task
        TEXT                   = l_text
        TEXTALLOCATION         = l_textallocation
        WORKCENTERREFERENCE    = l_workcenterreference.

    IF mo_exit IS BOUND.
      mo_exit->after_routing_create( CHANGING
        application = l_application
        bomusage = l_bomusage
        profile = l_profile
        testrun = l_testrun
        group = l_group
        groupcounter = l_groupcounter
        componentallocation = l_componentallocation
        inspcharacteristic = l_inspcharacteristic
        materialtaskallocation = l_materialtaskallocation
        operation = l_operation
        productionresource = l_productionresource
        referenceoperation = l_referenceoperation
        return = l_return
        sequence = l_sequence
        suboperation = l_suboperation
        task = l_task
        text = l_text
        textallocation = l_textallocation
        workcenterreference = l_workcenterreference ).
    ENDIF.

    group = l_group.
    groupcounter = l_groupcounter.
    componentallocation = l_componentallocation.
    inspcharacteristic = l_inspcharacteristic.
    materialtaskallocation = l_materialtaskallocation.
    operation = l_operation.
    productionresource = l_productionresource.
    referenceoperation = l_referenceoperation.
    return = l_return.
    sequence = l_sequence.
    suboperation = l_suboperation.
    task = l_task.
    text = l_text.
    textallocation = l_textallocation.
    workcenterreference = l_workcenterreference.
  ENDMETHOD.

  METHOD zif_zpp_routing~caro_routing_change.
    " CARO_ROUTING_CHANGE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zpp_error( ).
  ENDMETHOD.

ENDCLASS.
