*"* ZPP — Planned Order (BUS2110) adapter. Generated (phase 2).
*"* Optional zif_zpp_plannedorder_exit runs before/after each FM call.
CLASS zcl_zpp_plannedorder DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpp_plannedorder.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpp_plannedorder_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpp_plannedorder_exit.
ENDCLASS.

CLASS zcl_zpp_plannedorder IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpp_plannedorder~plannedorder_get_detail.
    DATA l_plannedorder TYPE BAPI_PLDORD-PLDORD_NUM.
    DATA l_capacityheaderdata1 TYPE BAPI_KBKO.
    DATA l_capacityheaderdata2 TYPE BAPI_KBKO.
    DATA l_capacityheaderdata3 TYPE BAPI_KBKO.
    DATA l_headerdata TYPE BAPIPLAF_E1.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.
    DATA l_fsh_markers TYPE zif_zpp_types=>tt_fsh_t_bndl_return.
    l_plannedorder = plannedorder.
    l_capacitydata1 = capacitydata1.
    l_capacitydata2 = capacitydata2.
    l_capacitydata3 = capacitydata3.
    l_componentsdata = componentsdata.
    l_fsh_markers = fsh_markers.

    IF mo_exit IS BOUND.
      mo_exit->before_plannedorder_get_detail( CHANGING
        plannedorder = l_plannedorder
        capacityheaderdata1 = l_capacityheaderdata1
        capacityheaderdata2 = l_capacityheaderdata2
        capacityheaderdata3 = l_capacityheaderdata3
        headerdata = l_headerdata
        return = l_return
        capacitydata1 = l_capacitydata1
        capacitydata2 = l_capacitydata2
        capacitydata3 = l_capacitydata3
        componentsdata = l_componentsdata
        fsh_markers = l_fsh_markers ).
    ENDIF.

    CALL FUNCTION 'BAPI_PLANNEDORDER_GET_DETAIL'
      EXPORTING
        PLANNEDORDER = l_plannedorder
      IMPORTING
        CAPACITYHEADERDATA1 = l_capacityheaderdata1
        CAPACITYHEADERDATA2 = l_capacityheaderdata2
        CAPACITYHEADERDATA3 = l_capacityheaderdata3
        HEADERDATA          = l_headerdata
        RETURN              = l_return
      TABLES
        CAPACITYDATA1  = l_capacitydata1
        CAPACITYDATA2  = l_capacitydata2
        CAPACITYDATA3  = l_capacitydata3
        COMPONENTSDATA = l_componentsdata
        FSH_MARKERS    = l_fsh_markers.

    IF mo_exit IS BOUND.
      mo_exit->after_plannedorder_get_detail( CHANGING
        plannedorder = l_plannedorder
        capacityheaderdata1 = l_capacityheaderdata1
        capacityheaderdata2 = l_capacityheaderdata2
        capacityheaderdata3 = l_capacityheaderdata3
        headerdata = l_headerdata
        return = l_return
        capacitydata1 = l_capacitydata1
        capacitydata2 = l_capacitydata2
        capacitydata3 = l_capacitydata3
        componentsdata = l_componentsdata
        fsh_markers = l_fsh_markers ).
    ENDIF.

    capacityheaderdata1 = l_capacityheaderdata1.
    capacityheaderdata2 = l_capacityheaderdata2.
    capacityheaderdata3 = l_capacityheaderdata3.
    headerdata = l_headerdata.
    return = l_return.
    capacitydata1 = l_capacitydata1.
    capacitydata2 = l_capacitydata2.
    capacitydata3 = l_capacitydata3.
    componentsdata = l_componentsdata.
    fsh_markers = l_fsh_markers.
  ENDMETHOD.

  METHOD zif_zpp_plannedorder~plannedorder_create.
    DATA l_headerdata TYPE BAPIPLAF_I1.
    DATA l_capacityheaderdata1 TYPE BAPI_KBKO.
    DATA l_capacityheaderdata2 TYPE BAPI_KBKO.
    DATA l_capacityheaderdata3 TYPE BAPI_KBKO.
    DATA l_createdheaderdata TYPE BAPIPLAF_E1.
    DATA l_plannedorder TYPE BAPI_PLDORD-PLDORD_NUM.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_i1.
    DATA l_createdcomponentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.
    l_headerdata = headerdata.
    l_capacitydata1 = capacitydata1.
    l_capacitydata2 = capacitydata2.
    l_capacitydata3 = capacitydata3.
    l_componentsdata = componentsdata.
    l_createdcomponentsdata = createdcomponentsdata.

    IF mo_exit IS BOUND.
      mo_exit->before_plannedorder_create( CHANGING
        headerdata = l_headerdata
        capacityheaderdata1 = l_capacityheaderdata1
        capacityheaderdata2 = l_capacityheaderdata2
        capacityheaderdata3 = l_capacityheaderdata3
        createdheaderdata = l_createdheaderdata
        plannedorder = l_plannedorder
        return = l_return
        capacitydata1 = l_capacitydata1
        capacitydata2 = l_capacitydata2
        capacitydata3 = l_capacitydata3
        componentsdata = l_componentsdata
        createdcomponentsdata = l_createdcomponentsdata ).
    ENDIF.

    CALL FUNCTION 'BAPI_PLANNEDORDER_CREATE'
      EXPORTING
        HEADERDATA = l_headerdata
      IMPORTING
        CAPACITYHEADERDATA1 = l_capacityheaderdata1
        CAPACITYHEADERDATA2 = l_capacityheaderdata2
        CAPACITYHEADERDATA3 = l_capacityheaderdata3
        CREATEDHEADERDATA   = l_createdheaderdata
        PLANNEDORDER        = l_plannedorder
        RETURN              = l_return
      TABLES
        CAPACITYDATA1         = l_capacitydata1
        CAPACITYDATA2         = l_capacitydata2
        CAPACITYDATA3         = l_capacitydata3
        COMPONENTSDATA        = l_componentsdata
        CREATEDCOMPONENTSDATA = l_createdcomponentsdata.

    IF mo_exit IS BOUND.
      mo_exit->after_plannedorder_create( CHANGING
        headerdata = l_headerdata
        capacityheaderdata1 = l_capacityheaderdata1
        capacityheaderdata2 = l_capacityheaderdata2
        capacityheaderdata3 = l_capacityheaderdata3
        createdheaderdata = l_createdheaderdata
        plannedorder = l_plannedorder
        return = l_return
        capacitydata1 = l_capacitydata1
        capacitydata2 = l_capacitydata2
        capacitydata3 = l_capacitydata3
        componentsdata = l_componentsdata
        createdcomponentsdata = l_createdcomponentsdata ).
    ENDIF.

    capacityheaderdata1 = l_capacityheaderdata1.
    capacityheaderdata2 = l_capacityheaderdata2.
    capacityheaderdata3 = l_capacityheaderdata3.
    createdheaderdata = l_createdheaderdata.
    plannedorder = l_plannedorder.
    return = l_return.
    capacitydata1 = l_capacitydata1.
    capacitydata2 = l_capacitydata2.
    capacitydata3 = l_capacitydata3.
    componentsdata = l_componentsdata.
    createdcomponentsdata = l_createdcomponentsdata.
  ENDMETHOD.

  METHOD zif_zpp_plannedorder~plannedorder_change.
    DATA l_headerdata TYPE BAPIPLAF_I2.
    DATA l_headerdatax TYPE BAPIPLAF_I2X.
    DATA l_plannedorder TYPE BAPI_PLDORD-PLDORD_NUM.
    DATA l_capacityheaderdata1 TYPE BAPI_KBKO.
    DATA l_capacityheaderdata2 TYPE BAPI_KBKO.
    DATA l_capacityheaderdata3 TYPE BAPI_KBKO.
    DATA l_changedheaderdata TYPE BAPIPLAF_E1.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1.
    DATA l_componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.
    l_headerdata = headerdata.
    l_headerdatax = headerdatax.
    l_plannedorder = plannedorder.
    l_capacitydata1 = capacitydata1.
    l_capacitydata2 = capacitydata2.
    l_capacitydata3 = capacitydata3.
    l_componentsdata = componentsdata.

    IF mo_exit IS BOUND.
      mo_exit->before_plannedorder_change( CHANGING
        headerdata = l_headerdata
        headerdatax = l_headerdatax
        plannedorder = l_plannedorder
        capacityheaderdata1 = l_capacityheaderdata1
        capacityheaderdata2 = l_capacityheaderdata2
        capacityheaderdata3 = l_capacityheaderdata3
        changedheaderdata = l_changedheaderdata
        return = l_return
        capacitydata1 = l_capacitydata1
        capacitydata2 = l_capacitydata2
        capacitydata3 = l_capacitydata3
        componentsdata = l_componentsdata ).
    ENDIF.

    CALL FUNCTION 'BAPI_PLANNEDORDER_CHANGE'
      EXPORTING
        HEADERDATA   = l_headerdata
        HEADERDATAX  = l_headerdatax
        PLANNEDORDER = l_plannedorder
      IMPORTING
        CAPACITYHEADERDATA1 = l_capacityheaderdata1
        CAPACITYHEADERDATA2 = l_capacityheaderdata2
        CAPACITYHEADERDATA3 = l_capacityheaderdata3
        CHANGEDHEADERDATA   = l_changedheaderdata
        RETURN              = l_return
      TABLES
        CAPACITYDATA1  = l_capacitydata1
        CAPACITYDATA2  = l_capacitydata2
        CAPACITYDATA3  = l_capacitydata3
        COMPONENTSDATA = l_componentsdata.

    IF mo_exit IS BOUND.
      mo_exit->after_plannedorder_change( CHANGING
        headerdata = l_headerdata
        headerdatax = l_headerdatax
        plannedorder = l_plannedorder
        capacityheaderdata1 = l_capacityheaderdata1
        capacityheaderdata2 = l_capacityheaderdata2
        capacityheaderdata3 = l_capacityheaderdata3
        changedheaderdata = l_changedheaderdata
        return = l_return
        capacitydata1 = l_capacitydata1
        capacitydata2 = l_capacitydata2
        capacitydata3 = l_capacitydata3
        componentsdata = l_componentsdata ).
    ENDIF.

    capacityheaderdata1 = l_capacityheaderdata1.
    capacityheaderdata2 = l_capacityheaderdata2.
    capacityheaderdata3 = l_capacityheaderdata3.
    changedheaderdata = l_changedheaderdata.
    return = l_return.
    capacitydata1 = l_capacitydata1.
    capacitydata2 = l_capacitydata2.
    capacitydata3 = l_capacitydata3.
    componentsdata = l_componentsdata.
  ENDMETHOD.

  METHOD zif_zpp_plannedorder~plannedorder_delete.
    DATA l_last_order TYPE BAPIPLAF_I1-LAST_ORDER.
    DATA l_plannedorder TYPE BAPI_PLDORD-PLDORD_NUM.
    DATA l_use_coll_update TYPE BAPIPLAF_I1-USE_COLL_UPD.
    DATA l_return TYPE BAPIRETURN1.
    l_last_order = last_order.
    l_plannedorder = plannedorder.
    l_use_coll_update = use_coll_update.

    IF mo_exit IS BOUND.
      mo_exit->before_plannedorder_delete( CHANGING
        last_order = l_last_order
        plannedorder = l_plannedorder
        use_coll_update = l_use_coll_update
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PLANNEDORDER_DELETE'
      EXPORTING
        LAST_ORDER      = l_last_order
        PLANNEDORDER    = l_plannedorder
        USE_COLL_UPDATE = l_use_coll_update
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_plannedorder_delete( CHANGING
        last_order = l_last_order
        plannedorder = l_plannedorder
        use_coll_update = l_use_coll_update
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

ENDCLASS.
