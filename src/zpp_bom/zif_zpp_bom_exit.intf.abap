*"* ZPP — Bill of Materials (BUS1090) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpp_bom constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpp_bom_exit PUBLIC.

  METHODS before_mat_bom_existence_check
    CHANGING
      !bomusage TYPE BAPI1080_BGR_C-BOM_USAGE
      !material TYPE BAPI1080_MBM_C-MATERIAL
      !material_evg TYPE BAPIMGVMATNR
      !material_long TYPE BAPI1080_MBM_C-MATERIAL_LONG
      !plant TYPE BAPI1080_MBM_C-PLANT
      !valid_from_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE
      !valid_to_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE
      !return TYPE zif_zpp_types=>tt_bapiret2.
  METHODS after_mat_bom_existence_check
    CHANGING
      !bomusage TYPE BAPI1080_BGR_C-BOM_USAGE
      !material TYPE BAPI1080_MBM_C-MATERIAL
      !material_evg TYPE BAPIMGVMATNR
      !material_long TYPE BAPI1080_MBM_C-MATERIAL_LONG
      !plant TYPE BAPI1080_MBM_C-PLANT
      !valid_from_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE
      !valid_to_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE
      !return TYPE zif_zpp_types=>tt_bapiret2.

  METHODS before_csap_mat_bom_read
    CHANGING
      !alternative TYPE CSAP_MBOM-STLAL
      !bom_usage TYPE CSAP_MBOM-STLAN
      !change_no TYPE CSAP_MBOM-AENNR
      !fl_dmu_tmx TYPE CSDATA-XFELD
      !fl_doc_links TYPE CSDATA-XFELD
      !material TYPE CSAP_MBOM-MATNR
      !plant TYPE CSAP_MBOM-WERKS
      !revision_level TYPE CSAP_MBOM-REVLV
      !valid_from TYPE CSAP_MBOM-DATUV
      !valid_to TYPE CSAP_MBOM-DATUB
      !fl_warning TYPE CAPIFLAG-FLWARNING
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
      !t_stpu TYPE zif_zpp_types=>tt_stpu_api01.
  METHODS after_csap_mat_bom_read
    CHANGING
      !alternative TYPE CSAP_MBOM-STLAL
      !bom_usage TYPE CSAP_MBOM-STLAN
      !change_no TYPE CSAP_MBOM-AENNR
      !fl_dmu_tmx TYPE CSDATA-XFELD
      !fl_doc_links TYPE CSDATA-XFELD
      !material TYPE CSAP_MBOM-MATNR
      !plant TYPE CSAP_MBOM-WERKS
      !revision_level TYPE CSAP_MBOM-REVLV
      !valid_from TYPE CSAP_MBOM-DATUV
      !valid_to TYPE CSAP_MBOM-DATUB
      !fl_warning TYPE CAPIFLAG-FLWARNING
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
      !t_stpu TYPE zif_zpp_types=>tt_stpu_api01.

  METHODS before_material_bom_group_create
    CHANGING
      !all_error TYPE XFLAG
      !testrun TYPE BAPIFLAG
      !bomgroup TYPE zif_zpp_types=>tt_bapi1080_bgr_c
      !itemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_itm_bom_c
      !items TYPE zif_zpp_types=>tt_bapi1080_itm_c
      !materialrelations TYPE zif_zpp_types=>tt_bapi1080_mbm_c
      !return TYPE zif_zpp_types=>tt_bapiret2
      !subitemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_sui_itm_c
      !subitems TYPE zif_zpp_types=>tt_bapi1080_sui_c
      !texts TYPE zif_zpp_types=>tt_bapi1080_txt_c
      !variants TYPE zif_zpp_types=>tt_bapi1080_bom_c.
  METHODS after_material_bom_group_create
    CHANGING
      !all_error TYPE XFLAG
      !testrun TYPE BAPIFLAG
      !bomgroup TYPE zif_zpp_types=>tt_bapi1080_bgr_c
      !itemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_itm_bom_c
      !items TYPE zif_zpp_types=>tt_bapi1080_itm_c
      !materialrelations TYPE zif_zpp_types=>tt_bapi1080_mbm_c
      !return TYPE zif_zpp_types=>tt_bapiret2
      !subitemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_sui_itm_c
      !subitems TYPE zif_zpp_types=>tt_bapi1080_sui_c
      !texts TYPE zif_zpp_types=>tt_bapi1080_txt_c
      !variants TYPE zif_zpp_types=>tt_bapi1080_bom_c.

  METHODS before_csap_mat_bom_maintain
    CHANGING
      !alternative TYPE CSAP_MBOM-STLAL
      !bom_usage TYPE CSAP_MBOM-STLAN
      !change_no TYPE CSAP_MBOM-AENNR
      !fl_bom_create TYPE CSDATA-XFELD
      !fl_cad TYPE CSDATA-CHAR1
      !fl_commit_and_wait TYPE CAPIFLAG-COMM_WAIT
      !fl_complete TYPE CSDATA-XFELD
      !fl_default_values TYPE CSDATA-XFELD
      !fl_identify_by_guid TYPE CSDATA-XFELD
      !fl_new_item TYPE CSDATA-XFELD
      !fl_no_change_doc TYPE CAPIFLAG-NO_CHG_DOC
      !fl_recursive TYPE CSDATA-XFELD
      !i_stko TYPE STKO_API01
      !material TYPE CSAP_MBOM-MATNR
      !plant TYPE CSAP_MBOM-WERKS
      !revision_level TYPE CSAP_MBOM-REVLV
      !valid_from TYPE CSAP_MBOM-DATUV
      !fl_warning TYPE CAPIFLAG-FLWARNING
      !o_stko TYPE STKO_API02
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
      !t_stpu TYPE zif_zpp_types=>tt_stpu_api01.
  METHODS after_csap_mat_bom_maintain
    CHANGING
      !alternative TYPE CSAP_MBOM-STLAL
      !bom_usage TYPE CSAP_MBOM-STLAN
      !change_no TYPE CSAP_MBOM-AENNR
      !fl_bom_create TYPE CSDATA-XFELD
      !fl_cad TYPE CSDATA-CHAR1
      !fl_commit_and_wait TYPE CAPIFLAG-COMM_WAIT
      !fl_complete TYPE CSDATA-XFELD
      !fl_default_values TYPE CSDATA-XFELD
      !fl_identify_by_guid TYPE CSDATA-XFELD
      !fl_new_item TYPE CSDATA-XFELD
      !fl_no_change_doc TYPE CAPIFLAG-NO_CHG_DOC
      !fl_recursive TYPE CSDATA-XFELD
      !i_stko TYPE STKO_API01
      !material TYPE CSAP_MBOM-MATNR
      !plant TYPE CSAP_MBOM-WERKS
      !revision_level TYPE CSAP_MBOM-REVLV
      !valid_from TYPE CSAP_MBOM-DATUV
      !fl_warning TYPE CAPIFLAG-FLWARNING
      !o_stko TYPE STKO_API02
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
      !t_stpu TYPE zif_zpp_types=>tt_stpu_api01.

ENDINTERFACE.
