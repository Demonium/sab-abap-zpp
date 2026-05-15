*"* ZPP — Routing / Task list BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpp_routing constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpp_routing_exit PUBLIC.

  METHODS before_routing_create
    CHANGING
      !application TYPE BAPI1012_CONTROL_DATA-APPLICATION
      !bomusage TYPE BAPI1012_CONTROL_DATA-BOM_USAGE
      !profile TYPE BAPI1012_CONTROL_DATA-PROFILE
      !testrun TYPE BAPIFLAG
      !group TYPE BAPI1012_TSK_C-TASK_LIST_GROUP
      !groupcounter TYPE BAPI1012_TSK_C-GROUP_COUNTER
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
      !workcenterreference TYPE zif_zpp_types=>tt_bapi1012_wc_ref_opr_c.
  METHODS after_routing_create
    CHANGING
      !application TYPE BAPI1012_CONTROL_DATA-APPLICATION
      !bomusage TYPE BAPI1012_CONTROL_DATA-BOM_USAGE
      !profile TYPE BAPI1012_CONTROL_DATA-PROFILE
      !testrun TYPE BAPIFLAG
      !group TYPE BAPI1012_TSK_C-TASK_LIST_GROUP
      !groupcounter TYPE BAPI1012_TSK_C-GROUP_COUNTER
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
      !workcenterreference TYPE zif_zpp_types=>tt_bapi1012_wc_ref_opr_c.

  METHODS before_caro_routing_change.
  METHODS after_caro_routing_change.

ENDINTERFACE.
