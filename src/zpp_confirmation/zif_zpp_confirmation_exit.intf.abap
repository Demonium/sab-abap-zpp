*"* ZPP — Production Confirmation (BUS2006) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpp_confirmation constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpp_confirmation_exit PUBLIC.

  METHODS before_prodordconf_get_tt_prop
    CHANGING
      !propose TYPE BAPI_PP_CONF_PROP
      !return TYPE BAPIRET1
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket.
  METHODS after_prodordconf_get_tt_prop
    CHANGING
      !propose TYPE BAPI_PP_CONF_PROP
      !return TYPE BAPIRET1
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket.

  METHODS before_prodordconf_create_tt
    CHANGING
      !call_on_inbound_queue TYPE CO_MES_CALL_ON_INBOUND_QUEUE
      !post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR
      !testrun TYPE BAPI_CORU_PARAM-TESTRUN
      !return TYPE BAPIRET1
      !characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch
      !characteristics_wipbatch TYPE zif_zpp_types=>tt_bapi_char_wipbatch
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_char_wipbatch TYPE zif_zpp_types=>tt_bapi_link_conf_char_wipbatch
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch
      !timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket.
  METHODS after_prodordconf_create_tt
    CHANGING
      !call_on_inbound_queue TYPE CO_MES_CALL_ON_INBOUND_QUEUE
      !post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR
      !testrun TYPE BAPI_CORU_PARAM-TESTRUN
      !return TYPE BAPIRET1
      !characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch
      !characteristics_wipbatch TYPE zif_zpp_types=>tt_bapi_char_wipbatch
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_char_wipbatch TYPE zif_zpp_types=>tt_bapi_link_conf_char_wipbatch
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch
      !timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket.

  METHODS before_prodordconf_create_hdr
    CHANGING
      !post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR
      !testrun TYPE BAPI_CORU_PARAM-TESTRUN
      !return TYPE BAPIRET1
      !athdrlevels TYPE zif_zpp_types=>tt_bapi_pp_hdrlevel
      !characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch.
  METHODS after_prodordconf_create_hdr
    CHANGING
      !post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR
      !testrun TYPE BAPI_CORU_PARAM-TESTRUN
      !return TYPE BAPIRET1
      !athdrlevels TYPE zif_zpp_types=>tt_bapi_pp_hdrlevel
      !characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch
      !detail_return TYPE zif_zpp_types=>tt_bapi_coru_return
      !goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create
      !link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov
      !link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch.

  METHODS before_prodordconf_cancel
    CHANGING
      !confirmation TYPE BAPI_PP_CONF_KEY-CONF_NO
      !confirmationcounter TYPE BAPI_PP_CONF_KEY-CONF_CNT
      !conf_text TYPE BAPI_PP_CONFIRM-CONF_TEXT
      !postg_date TYPE BAPI_PP_CONFIRM-POSTG_DATE
      !created_conf_count TYPE BAPI_PP_CONF_KEY-CONF_CNT
      !created_conf_no TYPE BAPI_PP_CONF_KEY-CONF_NO
      !locked TYPE BAPI_CORU_PARAM-LOCKED
      !return TYPE BAPIRET1.
  METHODS after_prodordconf_cancel
    CHANGING
      !confirmation TYPE BAPI_PP_CONF_KEY-CONF_NO
      !confirmationcounter TYPE BAPI_PP_CONF_KEY-CONF_CNT
      !conf_text TYPE BAPI_PP_CONFIRM-CONF_TEXT
      !postg_date TYPE BAPI_PP_CONFIRM-POSTG_DATE
      !created_conf_count TYPE BAPI_PP_CONF_KEY-CONF_CNT
      !created_conf_no TYPE BAPI_PP_CONF_KEY-CONF_NO
      !locked TYPE BAPI_CORU_PARAM-LOCKED
      !return TYPE BAPIRET1.

ENDINTERFACE.
