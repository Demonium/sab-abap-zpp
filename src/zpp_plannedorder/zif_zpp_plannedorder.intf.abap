*"* ZPP — Planned Order (BUS2110) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpp_plannedorder PUBLIC.

  "! Wraps BAPI_PLANNEDORDER_GET_DETAIL.
  METHODS plannedorder_get_detail
    IMPORTING
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
    EXPORTING
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !headerdata TYPE BAPIPLAF_E1
      !return TYPE BAPIRETURN1
    CHANGING
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1
      !fsh_markers TYPE zif_zpp_types=>tt_fsh_t_bndl_return
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PLANNEDORDER_CREATE.
  METHODS plannedorder_create
    IMPORTING
      !headerdata TYPE BAPIPLAF_I1
    EXPORTING
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !createdheaderdata TYPE BAPIPLAF_E1
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !return TYPE BAPIRETURN1
    CHANGING
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_i1
      !createdcomponentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PLANNEDORDER_CHANGE.
  METHODS plannedorder_change
    IMPORTING
      !headerdata TYPE BAPIPLAF_I2
      !headerdatax TYPE BAPIPLAF_I2X
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
    EXPORTING
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !changedheaderdata TYPE BAPIPLAF_E1
      !return TYPE BAPIRETURN1
    CHANGING
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PLANNEDORDER_DELETE.
  METHODS plannedorder_delete
    IMPORTING
      !last_order TYPE BAPIPLAF_I1-LAST_ORDER OPTIONAL
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !use_coll_update TYPE BAPIPLAF_I1-USE_COLL_UPD OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zpp_error.

ENDINTERFACE.
