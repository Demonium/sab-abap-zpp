*"* ZPP — Production Confirmation (BUS2006) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpp_confirmation PUBLIC.

  "! Wraps BAPI_PRODORDCONF_GET_TT_PROP.
  METHODS prodordconf_get_tt_prop
    IMPORTING
      !propose TYPE BAPI_PP_CONF_PROP OPTIONAL
    EXPORTING
      !return TYPE BAPIRET1
    CHANGING
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORDCONF_CREATE_TT.
  METHODS prodordconf_create_tt
    IMPORTING
      !call_on_inbound_queue TYPE CO_MES_CALL_ON_INBOUND_QUEUE OPTIONAL
      !post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR OPTIONAL
      !testrun TYPE BAPI_CORU_PARAM-TESTRUN OPTIONAL
    EXPORTING
      !return TYPE BAPIRET1
    CHANGING
      !characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch
      !characteristics_wipbatch TYPE zif_zpp_types=>tt_bapi_char_wipbatch
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_char_wipbatch TYPE zif_zpp_types=>tt_bapi_link_conf_char_wipbatch
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch
      !timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORDCONF_CREATE_HDR.
  METHODS prodordconf_create_hdr
    IMPORTING
      !post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR OPTIONAL
      !testrun TYPE BAPI_CORU_PARAM-TESTRUN OPTIONAL
    EXPORTING
      !return TYPE BAPIRET1
    CHANGING
      !athdrlevels TYPE zif_zpp_types=>tt_bapi_pp_hdrlevel
      !characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch
    RAISING zcx_zpp_error.

  "! Wraps BAPI_PRODORDCONF_CANCEL.
  METHODS prodordconf_cancel
    IMPORTING
      !confirmation TYPE BAPI_PP_CONF_KEY-CONF_NO
      !confirmationcounter TYPE BAPI_PP_CONF_KEY-CONF_CNT
      !conf_text TYPE BAPI_PP_CONFIRM-CONF_TEXT OPTIONAL
      !postg_date TYPE BAPI_PP_CONFIRM-POSTG_DATE OPTIONAL
    EXPORTING
      !created_conf_count TYPE BAPI_PP_CONF_KEY-CONF_CNT
      !created_conf_no TYPE BAPI_PP_CONF_KEY-CONF_NO
      !locked TYPE BAPI_CORU_PARAM-LOCKED
      !return TYPE BAPIRET1
    RAISING zcx_zpp_error.

ENDINTERFACE.
