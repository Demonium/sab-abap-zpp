*"* ZPP — Bill of Materials (BUS1090) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpp_bom PUBLIC.

  "! Wraps BAPI_MAT_BOM_EXISTENCE_CHECK.
  METHODS mat_bom_existence_check
    IMPORTING
      !bomusage TYPE BAPI1080_BGR_C-BOM_USAGE
      !material TYPE BAPI1080_MBM_C-MATERIAL
      !material_evg TYPE BAPIMGVMATNR OPTIONAL
      !material_long TYPE BAPI1080_MBM_C-MATERIAL_LONG OPTIONAL
      !plant TYPE BAPI1080_MBM_C-PLANT OPTIONAL
      !valid_from_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE OPTIONAL
      !valid_to_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE OPTIONAL
    CHANGING
      !return TYPE zif_zpp_types=>tt_bapiret2
    RAISING zcx_zpp_error.

  "! Wraps CSAP_MAT_BOM_READ.
  METHODS csap_mat_bom_read
    IMPORTING
      !alternative TYPE CSAP_MBOM-STLAL OPTIONAL
      !bom_usage TYPE CSAP_MBOM-STLAN
      !change_no TYPE CSAP_MBOM-AENNR OPTIONAL
      !fl_dmu_tmx TYPE CSDATA-XFELD OPTIONAL
      !fl_doc_links TYPE CSDATA-XFELD OPTIONAL
      !material TYPE CSAP_MBOM-MATNR
      !plant TYPE CSAP_MBOM-WERKS OPTIONAL
      !revision_level TYPE CSAP_MBOM-REVLV OPTIONAL
      !valid_from TYPE CSAP_MBOM-DATUV OPTIONAL
      !valid_to TYPE CSAP_MBOM-DATUB OPTIONAL
    EXPORTING
      !fl_warning TYPE CAPIFLAG-FLWARNING
    CHANGING
      !t_dep_data TYPE zif_zpp_types=>tt_csdep_dat
      !t_dep_descr TYPE zif_zpp_types=>tt_csdep_desc
      !t_dep_doc TYPE zif_zpp_types=>tt_csdep_doc
      !t_dep_order TYPE zif_zpp_types=>tt_csdep_ord
      !t_dep_source TYPE zif_zpp_types=>tt_csdep_sorc
      !t_dmu_tmx TYPE zif_zpp_types=>tt_csdmu_tmx
      !t_doc_link TYPE zif_zpp_types=>tt_csdoc_link
      !t_fsh_bomd TYPE zif_zpp_types=>tt_fsh_tt_bomvd_api
      !t_ltx_line TYPE zif_zpp_types=>tt_csltx_line
      !t_sgt_bomc TYPE zif_zpp_types=>tt_sgt_comp_segment_t
      !t_stko TYPE zif_zpp_types=>tt_stko_api02
      !t_stpo TYPE zif_zpp_types=>tt_stpo_api02
      !t_stpu TYPE zif_zpp_types=>tt_stpu_api01
    RAISING zcx_zpp_error.

  "! Wraps BAPI_MATERIAL_BOM_GROUP_CREATE.
  METHODS material_bom_group_create
    IMPORTING
      !all_error TYPE XFLAG OPTIONAL
      !testrun TYPE BAPIFLAG OPTIONAL
    CHANGING
      !bomgroup TYPE zif_zpp_types=>tt_bapi1080_bgr_c
      !itemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_itm_bom_c
      !items TYPE zif_zpp_types=>tt_bapi1080_itm_c
      !materialrelations TYPE zif_zpp_types=>tt_bapi1080_mbm_c
      !return TYPE zif_zpp_types=>tt_bapiret2
      !subitemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_sui_itm_c
      !subitems TYPE zif_zpp_types=>tt_bapi1080_sui_c
      !texts TYPE zif_zpp_types=>tt_bapi1080_txt_c
      !variants TYPE zif_zpp_types=>tt_bapi1080_bom_c
    RAISING zcx_zpp_error.

  "! Wraps CSAP_MAT_BOM_MAINTAIN.
  METHODS csap_mat_bom_maintain
    IMPORTING
      !alternative TYPE CSAP_MBOM-STLAL OPTIONAL
      !bom_usage TYPE CSAP_MBOM-STLAN
      !change_no TYPE CSAP_MBOM-AENNR OPTIONAL
      !fl_bom_create TYPE CSDATA-XFELD OPTIONAL
      !fl_cad TYPE CSDATA-CHAR1 OPTIONAL
      !fl_commit_and_wait TYPE CAPIFLAG-COMM_WAIT OPTIONAL
      !fl_complete TYPE CSDATA-XFELD OPTIONAL
      !fl_default_values TYPE CSDATA-XFELD OPTIONAL
      !fl_identify_by_guid TYPE CSDATA-XFELD OPTIONAL
      !fl_new_item TYPE CSDATA-XFELD OPTIONAL
      !fl_no_change_doc TYPE CAPIFLAG-NO_CHG_DOC OPTIONAL
      !fl_recursive TYPE CSDATA-XFELD OPTIONAL
      !i_stko TYPE STKO_API01
      !material TYPE CSAP_MBOM-MATNR
      !plant TYPE CSAP_MBOM-WERKS OPTIONAL
      !revision_level TYPE CSAP_MBOM-REVLV OPTIONAL
      !valid_from TYPE CSAP_MBOM-DATUV OPTIONAL
    EXPORTING
      !fl_warning TYPE CAPIFLAG-FLWARNING
      !o_stko TYPE STKO_API02
    CHANGING
      !t_dep_data TYPE zif_zpp_types=>tt_csdep_dat
      !t_dep_descr TYPE zif_zpp_types=>tt_csdep_desc
      !t_dep_doc TYPE zif_zpp_types=>tt_csdep_doc
      !t_dep_order TYPE zif_zpp_types=>tt_csdep_ord
      !t_dep_source TYPE zif_zpp_types=>tt_csdep_sorc
      !t_dmu_tmx TYPE zif_zpp_types=>tt_csdmu_tmx
      !t_doc_link TYPE zif_zpp_types=>tt_csdoc_link
      !t_fsh_bomd TYPE zif_zpp_types=>tt_fsh_tt_bomvd_api
      !t_ltx_line TYPE zif_zpp_types=>tt_csltx_line
      !t_sgt_bomc TYPE zif_zpp_types=>tt_sgt_comp_segment_t
      !t_stpo TYPE zif_zpp_types=>tt_stpo_api03
      !t_stpu TYPE zif_zpp_types=>tt_stpu_api01
    RAISING zcx_zpp_error.

ENDINTERFACE.
