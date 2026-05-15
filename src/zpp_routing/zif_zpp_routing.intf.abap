*"* ZPP — Routing / Task list port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpp_routing PUBLIC.

  "! Wraps BAPI_ROUTING_CREATE.
  METHODS routing_create
    IMPORTING
      !application TYPE BAPI1012_CONTROL_DATA-APPLICATION OPTIONAL
      !bomusage TYPE BAPI1012_CONTROL_DATA-BOM_USAGE OPTIONAL
      !profile TYPE BAPI1012_CONTROL_DATA-PROFILE OPTIONAL
      !testrun TYPE BAPIFLAG OPTIONAL
    EXPORTING
      !group TYPE BAPI1012_TSK_C-TASK_LIST_GROUP
      !groupcounter TYPE BAPI1012_TSK_C-GROUP_COUNTER
    CHANGING
      !componentallocation TYPE zif_zpp_types=>tt_bapi1012_com_c
      !inspcharacteristic TYPE zif_zpp_types=>tt_bapi1012_cha_c
      !materialtaskallocation TYPE zif_zpp_types=>tt_bapi1012_mtk_c
      !operation TYPE zif_zpp_types=>tt_bapi1012_opr_c
      !productionresource TYPE zif_zpp_types=>tt_bapi1012_prt_c
      !referenceoperation TYPE zif_zpp_types=>tt_bapi1012_ref_opr_c
      !return TYPE zif_zpp_types=>tt_bapiret2
      !sequence TYPE zif_zpp_types=>tt_bapi1012_seq_c
      !suboperation TYPE zif_zpp_types=>tt_bapi1012_sub_opr_c
      !task TYPE zif_zpp_types=>tt_bapi1012_tsk_c
      !text TYPE zif_zpp_types=>tt_bapi1012_txt_c
      !textallocation TYPE zif_zpp_types=>tt_bapi1012_txt_hdr_c
      !workcenterreference TYPE zif_zpp_types=>tt_bapi1012_wc_ref_opr_c
    RAISING zcx_zpp_error.

  "! Wraps CARO_ROUTING_CHANGE.
  "! No introspection JSON yet — stub signature.
  METHODS caro_routing_change RAISING zcx_zpp_error.

ENDINTERFACE.
