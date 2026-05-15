*"* ZPP — Production Confirmation (BUS2006) adapter. Generated (phase 2).
*"* Optional zif_zpp_confirmation_exit runs before/after each FM call.
CLASS zcl_zpp_confirmation DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpp_confirmation.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpp_confirmation_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpp_confirmation_exit.
ENDCLASS.

CLASS zcl_zpp_confirmation IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpp_confirmation~prodordconf_get_tt_prop.
    DATA l_propose TYPE BAPI_PP_CONF_PROP.
    DATA l_return TYPE BAPIRET1.
    DATA l_detail_return TYPE zif_zpp_types=>tt_bapi_coru_return.
    DATA l_goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create.
    DATA l_link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov.
    DATA l_timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket.
    l_propose = propose.
    l_detail_return = detail_return.
    l_goodsmovements = goodsmovements.
    l_link_conf_goodsmov = link_conf_goodsmov.
    l_timetickets = timetickets.

    IF mo_exit IS BOUND.
      mo_exit->before_prodordconf_get_tt_prop( CHANGING
        propose = l_propose
        return = l_return
        detail_return = l_detail_return
        goodsmovements = l_goodsmovements
        link_conf_goodsmov = l_link_conf_goodsmov
        timetickets = l_timetickets ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORDCONF_GET_TT_PROP'
      EXPORTING
        PROPOSE = l_propose
      IMPORTING
        RETURN = l_return
      TABLES
        DETAIL_RETURN      = l_detail_return
        GOODSMOVEMENTS     = l_goodsmovements
        LINK_CONF_GOODSMOV = l_link_conf_goodsmov
        TIMETICKETS        = l_timetickets.

    IF mo_exit IS BOUND.
      mo_exit->after_prodordconf_get_tt_prop( CHANGING
        propose = l_propose
        return = l_return
        detail_return = l_detail_return
        goodsmovements = l_goodsmovements
        link_conf_goodsmov = l_link_conf_goodsmov
        timetickets = l_timetickets ).
    ENDIF.

    return = l_return.
    detail_return = l_detail_return.
    goodsmovements = l_goodsmovements.
    link_conf_goodsmov = l_link_conf_goodsmov.
    timetickets = l_timetickets.
  ENDMETHOD.

  METHOD zif_zpp_confirmation~prodordconf_create_tt.
    DATA l_call_on_inbound_queue TYPE CO_MES_CALL_ON_INBOUND_QUEUE.
    DATA l_post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR.
    DATA l_testrun TYPE BAPI_CORU_PARAM-TESTRUN.
    DATA l_return TYPE BAPIRET1.
    DATA l_characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch.
    DATA l_characteristics_wipbatch TYPE zif_zpp_types=>tt_bapi_char_wipbatch.
    DATA l_detail_return TYPE zif_zpp_types=>tt_bapi_coru_return.
    DATA l_goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create.
    DATA l_link_conf_char_wipbatch TYPE zif_zpp_types=>tt_bapi_link_conf_char_wipbatch.
    DATA l_link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov.
    DATA l_link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch.
    DATA l_timetickets TYPE zif_zpp_types=>tt_bapi_pp_timeticket.
    l_call_on_inbound_queue = call_on_inbound_queue.
    l_post_wrong_entries = post_wrong_entries.
    l_testrun = testrun.
    l_characteristics_batch = characteristics_batch.
    l_characteristics_wipbatch = characteristics_wipbatch.
    l_detail_return = detail_return.
    l_goodsmovements = goodsmovements.
    l_link_conf_char_wipbatch = link_conf_char_wipbatch.
    l_link_conf_goodsmov = link_conf_goodsmov.
    l_link_gm_char_batch = link_gm_char_batch.
    l_timetickets = timetickets.

    IF mo_exit IS BOUND.
      mo_exit->before_prodordconf_create_tt( CHANGING
        call_on_inbound_queue = l_call_on_inbound_queue
        post_wrong_entries = l_post_wrong_entries
        testrun = l_testrun
        return = l_return
        characteristics_batch = l_characteristics_batch
        characteristics_wipbatch = l_characteristics_wipbatch
        detail_return = l_detail_return
        goodsmovements = l_goodsmovements
        link_conf_char_wipbatch = l_link_conf_char_wipbatch
        link_conf_goodsmov = l_link_conf_goodsmov
        link_gm_char_batch = l_link_gm_char_batch
        timetickets = l_timetickets ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORDCONF_CREATE_TT'
      EXPORTING
        CALL_ON_INBOUND_QUEUE = l_call_on_inbound_queue
        POST_WRONG_ENTRIES    = l_post_wrong_entries
        TESTRUN               = l_testrun
      IMPORTING
        RETURN = l_return
      TABLES
        CHARACTERISTICS_BATCH    = l_characteristics_batch
        CHARACTERISTICS_WIPBATCH = l_characteristics_wipbatch
        DETAIL_RETURN            = l_detail_return
        GOODSMOVEMENTS           = l_goodsmovements
        LINK_CONF_CHAR_WIPBATCH  = l_link_conf_char_wipbatch
        LINK_CONF_GOODSMOV       = l_link_conf_goodsmov
        LINK_GM_CHAR_BATCH       = l_link_gm_char_batch
        TIMETICKETS              = l_timetickets.

    IF mo_exit IS BOUND.
      mo_exit->after_prodordconf_create_tt( CHANGING
        call_on_inbound_queue = l_call_on_inbound_queue
        post_wrong_entries = l_post_wrong_entries
        testrun = l_testrun
        return = l_return
        characteristics_batch = l_characteristics_batch
        characteristics_wipbatch = l_characteristics_wipbatch
        detail_return = l_detail_return
        goodsmovements = l_goodsmovements
        link_conf_char_wipbatch = l_link_conf_char_wipbatch
        link_conf_goodsmov = l_link_conf_goodsmov
        link_gm_char_batch = l_link_gm_char_batch
        timetickets = l_timetickets ).
    ENDIF.

    return = l_return.
    characteristics_batch = l_characteristics_batch.
    characteristics_wipbatch = l_characteristics_wipbatch.
    detail_return = l_detail_return.
    goodsmovements = l_goodsmovements.
    link_conf_char_wipbatch = l_link_conf_char_wipbatch.
    link_conf_goodsmov = l_link_conf_goodsmov.
    link_gm_char_batch = l_link_gm_char_batch.
    timetickets = l_timetickets.
  ENDMETHOD.

  METHOD zif_zpp_confirmation~prodordconf_create_hdr.
    DATA l_post_wrong_entries TYPE BAPI_CORU_PARAM-INS_ERR.
    DATA l_testrun TYPE BAPI_CORU_PARAM-TESTRUN.
    DATA l_return TYPE BAPIRET1.
    DATA l_athdrlevels TYPE zif_zpp_types=>tt_bapi_pp_hdrlevel.
    DATA l_characteristics_batch TYPE zif_zpp_types=>tt_bapi_char_batch.
    DATA l_detail_return TYPE zif_zpp_types=>tt_bapi_coru_return.
    DATA l_goodsmovements TYPE zif_zpp_types=>tt_bapi2017_gm_item_create.
    DATA l_link_conf_goodsmov TYPE zif_zpp_types=>tt_bapi_link_conf_goodsmov.
    DATA l_link_gm_char_batch TYPE zif_zpp_types=>tt_bapi_link_gm_char_batch.
    l_post_wrong_entries = post_wrong_entries.
    l_testrun = testrun.
    l_athdrlevels = athdrlevels.
    l_characteristics_batch = characteristics_batch.
    l_detail_return = detail_return.
    l_goodsmovements = goodsmovements.
    l_link_conf_goodsmov = link_conf_goodsmov.
    l_link_gm_char_batch = link_gm_char_batch.

    IF mo_exit IS BOUND.
      mo_exit->before_prodordconf_create_hdr( CHANGING
        post_wrong_entries = l_post_wrong_entries
        testrun = l_testrun
        return = l_return
        athdrlevels = l_athdrlevels
        characteristics_batch = l_characteristics_batch
        detail_return = l_detail_return
        goodsmovements = l_goodsmovements
        link_conf_goodsmov = l_link_conf_goodsmov
        link_gm_char_batch = l_link_gm_char_batch ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORDCONF_CREATE_HDR'
      EXPORTING
        POST_WRONG_ENTRIES = l_post_wrong_entries
        TESTRUN            = l_testrun
      IMPORTING
        RETURN = l_return
      TABLES
        ATHDRLEVELS           = l_athdrlevels
        CHARACTERISTICS_BATCH = l_characteristics_batch
        DETAIL_RETURN         = l_detail_return
        GOODSMOVEMENTS        = l_goodsmovements
        LINK_CONF_GOODSMOV    = l_link_conf_goodsmov
        LINK_GM_CHAR_BATCH    = l_link_gm_char_batch.

    IF mo_exit IS BOUND.
      mo_exit->after_prodordconf_create_hdr( CHANGING
        post_wrong_entries = l_post_wrong_entries
        testrun = l_testrun
        return = l_return
        athdrlevels = l_athdrlevels
        characteristics_batch = l_characteristics_batch
        detail_return = l_detail_return
        goodsmovements = l_goodsmovements
        link_conf_goodsmov = l_link_conf_goodsmov
        link_gm_char_batch = l_link_gm_char_batch ).
    ENDIF.

    return = l_return.
    athdrlevels = l_athdrlevels.
    characteristics_batch = l_characteristics_batch.
    detail_return = l_detail_return.
    goodsmovements = l_goodsmovements.
    link_conf_goodsmov = l_link_conf_goodsmov.
    link_gm_char_batch = l_link_gm_char_batch.
  ENDMETHOD.

  METHOD zif_zpp_confirmation~prodordconf_cancel.
    DATA l_confirmation TYPE BAPI_PP_CONF_KEY-CONF_NO.
    DATA l_confirmationcounter TYPE BAPI_PP_CONF_KEY-CONF_CNT.
    DATA l_conf_text TYPE BAPI_PP_CONFIRM-CONF_TEXT.
    DATA l_postg_date TYPE BAPI_PP_CONFIRM-POSTG_DATE.
    DATA l_created_conf_count TYPE BAPI_PP_CONF_KEY-CONF_CNT.
    DATA l_created_conf_no TYPE BAPI_PP_CONF_KEY-CONF_NO.
    DATA l_locked TYPE BAPI_CORU_PARAM-LOCKED.
    DATA l_return TYPE BAPIRET1.
    l_confirmation = confirmation.
    l_confirmationcounter = confirmationcounter.
    l_conf_text = conf_text.
    l_postg_date = postg_date.

    IF mo_exit IS BOUND.
      mo_exit->before_prodordconf_cancel( CHANGING
        confirmation = l_confirmation
        confirmationcounter = l_confirmationcounter
        conf_text = l_conf_text
        postg_date = l_postg_date
        created_conf_count = l_created_conf_count
        created_conf_no = l_created_conf_no
        locked = l_locked
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PRODORDCONF_CANCEL'
      EXPORTING
        CONFIRMATION        = l_confirmation
        CONFIRMATIONCOUNTER = l_confirmationcounter
        CONF_TEXT           = l_conf_text
        POSTG_DATE          = l_postg_date
      IMPORTING
        CREATED_CONF_COUNT = l_created_conf_count
        CREATED_CONF_NO    = l_created_conf_no
        LOCKED             = l_locked
        RETURN             = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_prodordconf_cancel( CHANGING
        confirmation = l_confirmation
        confirmationcounter = l_confirmationcounter
        conf_text = l_conf_text
        postg_date = l_postg_date
        created_conf_count = l_created_conf_count
        created_conf_no = l_created_conf_no
        locked = l_locked
        return = l_return ).
    ENDIF.

    created_conf_count = l_created_conf_count.
    created_conf_no = l_created_conf_no.
    locked = l_locked.
    return = l_return.
  ENDMETHOD.

ENDCLASS.
