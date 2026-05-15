*"* ZPP — Planned Order (BUS2110) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpp_plannedorder constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpp_plannedorder_exit PUBLIC.

  METHODS before_plannedorder_get_detail
    CHANGING
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !headerdata TYPE BAPIPLAF_E1
      !return TYPE BAPIRETURN1
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1
      !fsh_markers TYPE zif_zpp_types=>tt_fsh_t_bndl_return.
  METHODS after_plannedorder_get_detail
    CHANGING
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !headerdata TYPE BAPIPLAF_E1
      !return TYPE BAPIRETURN1
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1
      !fsh_markers TYPE zif_zpp_types=>tt_fsh_t_bndl_return.

  METHODS before_plannedorder_create
    CHANGING
      !headerdata TYPE BAPIPLAF_I1
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !createdheaderdata TYPE BAPIPLAF_E1
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !return TYPE BAPIRETURN1
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_i1
      !createdcomponentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.
  METHODS after_plannedorder_create
    CHANGING
      !headerdata TYPE BAPIPLAF_I1
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !createdheaderdata TYPE BAPIPLAF_E1
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !return TYPE BAPIRETURN1
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_i1
      !createdcomponentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.

  METHODS before_plannedorder_change
    CHANGING
      !headerdata TYPE BAPIPLAF_I2
      !headerdatax TYPE BAPIPLAF_I2X
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !changedheaderdata TYPE BAPIPLAF_E1
      !return TYPE BAPIRETURN1
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.
  METHODS after_plannedorder_change
    CHANGING
      !headerdata TYPE BAPIPLAF_I2
      !headerdatax TYPE BAPIPLAF_I2X
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !capacityheaderdata1 TYPE BAPI_KBKO
      !capacityheaderdata2 TYPE BAPI_KBKO
      !capacityheaderdata3 TYPE BAPI_KBKO
      !changedheaderdata TYPE BAPIPLAF_E1
      !return TYPE BAPIRETURN1
      !capacitydata1 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata2 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !capacitydata3 TYPE zif_zpp_types=>tt_bapi_pldordcapa_e1
      !componentsdata TYPE zif_zpp_types=>tt_bapi_pldordcomp_e1.

  METHODS before_plannedorder_delete
    CHANGING
      !last_order TYPE BAPIPLAF_I1-LAST_ORDER
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !use_coll_update TYPE BAPIPLAF_I1-USE_COLL_UPD
      !return TYPE BAPIRETURN1.
  METHODS after_plannedorder_delete
    CHANGING
      !last_order TYPE BAPIPLAF_I1-LAST_ORDER
      !plannedorder TYPE BAPI_PLDORD-PLDORD_NUM
      !use_coll_update TYPE BAPIPLAF_I1-USE_COLL_UPD
      !return TYPE BAPIRETURN1.

ENDINTERFACE.
