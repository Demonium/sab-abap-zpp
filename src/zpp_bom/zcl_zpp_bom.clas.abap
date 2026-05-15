*"* ZPP — Bill of Materials (BUS1090) adapter. Generated (phase 2).
*"* Optional zif_zpp_bom_exit runs before/after each FM call.
CLASS zcl_zpp_bom DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpp_bom.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpp_bom_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpp_bom_exit.
ENDCLASS.

CLASS zcl_zpp_bom IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpp_bom~mat_bom_existence_check.
    DATA l_bomusage TYPE BAPI1080_BGR_C-BOM_USAGE.
    DATA l_material TYPE BAPI1080_MBM_C-MATERIAL.
    DATA l_material_evg TYPE BAPIMGVMATNR.
    DATA l_material_long TYPE BAPI1080_MBM_C-MATERIAL_LONG.
    DATA l_plant TYPE BAPI1080_MBM_C-PLANT.
    DATA l_valid_from_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE.
    DATA l_valid_to_date TYPE BAPI1080_BOM_C-VALID_FROM_DATE.
    DATA l_return TYPE zif_zpp_types=>tt_bapiret2.
    l_bomusage = bomusage.
    l_material = material.
    l_material_evg = material_evg.
    l_material_long = material_long.
    l_plant = plant.
    l_valid_from_date = valid_from_date.
    l_valid_to_date = valid_to_date.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_mat_bom_existence_check( CHANGING
        bomusage = l_bomusage
        material = l_material
        material_evg = l_material_evg
        material_long = l_material_long
        plant = l_plant
        valid_from_date = l_valid_from_date
        valid_to_date = l_valid_to_date
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_MAT_BOM_EXISTENCE_CHECK'
      EXPORTING
        BOMUSAGE        = l_bomusage
        MATERIAL        = l_material
        MATERIAL_EVG    = l_material_evg
        MATERIAL_LONG   = l_material_long
        PLANT           = l_plant
        VALID_FROM_DATE = l_valid_from_date
        VALID_TO_DATE   = l_valid_to_date
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_mat_bom_existence_check( CHANGING
        bomusage = l_bomusage
        material = l_material
        material_evg = l_material_evg
        material_long = l_material_long
        plant = l_plant
        valid_from_date = l_valid_from_date
        valid_to_date = l_valid_to_date
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zpp_bom~csap_mat_bom_read.
    DATA l_alternative TYPE CSAP_MBOM-STLAL.
    DATA l_bom_usage TYPE CSAP_MBOM-STLAN.
    DATA l_change_no TYPE CSAP_MBOM-AENNR.
    DATA l_fl_dmu_tmx TYPE CSDATA-XFELD.
    DATA l_fl_doc_links TYPE CSDATA-XFELD.
    DATA l_material TYPE CSAP_MBOM-MATNR.
    DATA l_plant TYPE CSAP_MBOM-WERKS.
    DATA l_revision_level TYPE CSAP_MBOM-REVLV.
    DATA l_valid_from TYPE CSAP_MBOM-DATUV.
    DATA l_valid_to TYPE CSAP_MBOM-DATUB.
    DATA l_fl_warning TYPE CAPIFLAG-FLWARNING.
    DATA l_t_dep_data TYPE zif_zpp_types=>tt_csdep_dat.
    DATA l_t_dep_descr TYPE zif_zpp_types=>tt_csdep_desc.
    DATA l_t_dep_doc TYPE zif_zpp_types=>tt_csdep_doc.
    DATA l_t_dep_order TYPE zif_zpp_types=>tt_csdep_ord.
    DATA l_t_dep_source TYPE zif_zpp_types=>tt_csdep_sorc.
    DATA l_t_dmu_tmx TYPE zif_zpp_types=>tt_csdmu_tmx.
    DATA l_t_doc_link TYPE zif_zpp_types=>tt_csdoc_link.
    DATA l_t_fsh_bomd TYPE zif_zpp_types=>tt_fsh_tt_bomvd_api.
    DATA l_t_ltx_line TYPE zif_zpp_types=>tt_csltx_line.
    DATA l_t_sgt_bomc TYPE zif_zpp_types=>tt_sgt_comp_segment_t.
    DATA l_t_stko TYPE zif_zpp_types=>tt_stko_api02.
    DATA l_t_stpo TYPE zif_zpp_types=>tt_stpo_api02.
    DATA l_t_stpu TYPE zif_zpp_types=>tt_stpu_api01.
    l_alternative = alternative.
    l_bom_usage = bom_usage.
    l_change_no = change_no.
    l_fl_dmu_tmx = fl_dmu_tmx.
    l_fl_doc_links = fl_doc_links.
    l_material = material.
    l_plant = plant.
    l_revision_level = revision_level.
    l_valid_from = valid_from.
    l_valid_to = valid_to.
    l_t_dep_data = t_dep_data.
    l_t_dep_descr = t_dep_descr.
    l_t_dep_doc = t_dep_doc.
    l_t_dep_order = t_dep_order.
    l_t_dep_source = t_dep_source.
    l_t_dmu_tmx = t_dmu_tmx.
    l_t_doc_link = t_doc_link.
    l_t_fsh_bomd = t_fsh_bomd.
    l_t_ltx_line = t_ltx_line.
    l_t_sgt_bomc = t_sgt_bomc.
    l_t_stko = t_stko.
    l_t_stpo = t_stpo.
    l_t_stpu = t_stpu.

    IF mo_exit IS BOUND.
      mo_exit->before_csap_mat_bom_read( CHANGING
        alternative = l_alternative
        bom_usage = l_bom_usage
        change_no = l_change_no
        fl_dmu_tmx = l_fl_dmu_tmx
        fl_doc_links = l_fl_doc_links
        material = l_material
        plant = l_plant
        revision_level = l_revision_level
        valid_from = l_valid_from
        valid_to = l_valid_to
        fl_warning = l_fl_warning
        t_dep_data = l_t_dep_data
        t_dep_descr = l_t_dep_descr
        t_dep_doc = l_t_dep_doc
        t_dep_order = l_t_dep_order
        t_dep_source = l_t_dep_source
        t_dmu_tmx = l_t_dmu_tmx
        t_doc_link = l_t_doc_link
        t_fsh_bomd = l_t_fsh_bomd
        t_ltx_line = l_t_ltx_line
        t_sgt_bomc = l_t_sgt_bomc
        t_stko = l_t_stko
        t_stpo = l_t_stpo
        t_stpu = l_t_stpu ).
    ENDIF.

    CALL FUNCTION 'CSAP_MAT_BOM_READ'
      EXPORTING
        ALTERNATIVE    = l_alternative
        BOM_USAGE      = l_bom_usage
        CHANGE_NO      = l_change_no
        FL_DMU_TMX     = l_fl_dmu_tmx
        FL_DOC_LINKS   = l_fl_doc_links
        MATERIAL       = l_material
        PLANT          = l_plant
        REVISION_LEVEL = l_revision_level
        VALID_FROM     = l_valid_from
        VALID_TO       = l_valid_to
      IMPORTING
        FL_WARNING = l_fl_warning
      TABLES
        T_DEP_DATA   = l_t_dep_data
        T_DEP_DESCR  = l_t_dep_descr
        T_DEP_DOC    = l_t_dep_doc
        T_DEP_ORDER  = l_t_dep_order
        T_DEP_SOURCE = l_t_dep_source
        T_DMU_TMX    = l_t_dmu_tmx
        T_DOC_LINK   = l_t_doc_link
        T_FSH_BOMD   = l_t_fsh_bomd
        T_LTX_LINE   = l_t_ltx_line
        T_SGT_BOMC   = l_t_sgt_bomc
        T_STKO       = l_t_stko
        T_STPO       = l_t_stpo
        T_STPU       = l_t_stpu
      EXCEPTIONS
        ERROR = 1
        OTHERS = 2.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zpp_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_csap_mat_bom_read( CHANGING
        alternative = l_alternative
        bom_usage = l_bom_usage
        change_no = l_change_no
        fl_dmu_tmx = l_fl_dmu_tmx
        fl_doc_links = l_fl_doc_links
        material = l_material
        plant = l_plant
        revision_level = l_revision_level
        valid_from = l_valid_from
        valid_to = l_valid_to
        fl_warning = l_fl_warning
        t_dep_data = l_t_dep_data
        t_dep_descr = l_t_dep_descr
        t_dep_doc = l_t_dep_doc
        t_dep_order = l_t_dep_order
        t_dep_source = l_t_dep_source
        t_dmu_tmx = l_t_dmu_tmx
        t_doc_link = l_t_doc_link
        t_fsh_bomd = l_t_fsh_bomd
        t_ltx_line = l_t_ltx_line
        t_sgt_bomc = l_t_sgt_bomc
        t_stko = l_t_stko
        t_stpo = l_t_stpo
        t_stpu = l_t_stpu ).
    ENDIF.

    fl_warning = l_fl_warning.
    t_dep_data = l_t_dep_data.
    t_dep_descr = l_t_dep_descr.
    t_dep_doc = l_t_dep_doc.
    t_dep_order = l_t_dep_order.
    t_dep_source = l_t_dep_source.
    t_dmu_tmx = l_t_dmu_tmx.
    t_doc_link = l_t_doc_link.
    t_fsh_bomd = l_t_fsh_bomd.
    t_ltx_line = l_t_ltx_line.
    t_sgt_bomc = l_t_sgt_bomc.
    t_stko = l_t_stko.
    t_stpo = l_t_stpo.
    t_stpu = l_t_stpu.
  ENDMETHOD.

  METHOD zif_zpp_bom~material_bom_group_create.
    DATA l_all_error TYPE XFLAG.
    DATA l_testrun TYPE BAPIFLAG.
    DATA l_bomgroup TYPE zif_zpp_types=>tt_bapi1080_bgr_c.
    DATA l_itemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_itm_bom_c.
    DATA l_items TYPE zif_zpp_types=>tt_bapi1080_itm_c.
    DATA l_materialrelations TYPE zif_zpp_types=>tt_bapi1080_mbm_c.
    DATA l_return TYPE zif_zpp_types=>tt_bapiret2.
    DATA l_subitemassignments TYPE zif_zpp_types=>tt_bapi1080_rel_sui_itm_c.
    DATA l_subitems TYPE zif_zpp_types=>tt_bapi1080_sui_c.
    DATA l_texts TYPE zif_zpp_types=>tt_bapi1080_txt_c.
    DATA l_variants TYPE zif_zpp_types=>tt_bapi1080_bom_c.
    l_all_error = all_error.
    l_testrun = testrun.
    l_bomgroup = bomgroup.
    l_itemassignments = itemassignments.
    l_items = items.
    l_materialrelations = materialrelations.
    l_return = return.
    l_subitemassignments = subitemassignments.
    l_subitems = subitems.
    l_texts = texts.
    l_variants = variants.

    IF mo_exit IS BOUND.
      mo_exit->before_material_bom_group_create( CHANGING
        all_error = l_all_error
        testrun = l_testrun
        bomgroup = l_bomgroup
        itemassignments = l_itemassignments
        items = l_items
        materialrelations = l_materialrelations
        return = l_return
        subitemassignments = l_subitemassignments
        subitems = l_subitems
        texts = l_texts
        variants = l_variants ).
    ENDIF.

    CALL FUNCTION 'BAPI_MATERIAL_BOM_GROUP_CREATE'
      EXPORTING
        ALL_ERROR = l_all_error
        TESTRUN   = l_testrun
      TABLES
        BOMGROUP           = l_bomgroup
        ITEMASSIGNMENTS    = l_itemassignments
        ITEMS              = l_items
        MATERIALRELATIONS  = l_materialrelations
        RETURN             = l_return
        SUBITEMASSIGNMENTS = l_subitemassignments
        SUBITEMS           = l_subitems
        TEXTS              = l_texts
        VARIANTS           = l_variants.

    IF mo_exit IS BOUND.
      mo_exit->after_material_bom_group_create( CHANGING
        all_error = l_all_error
        testrun = l_testrun
        bomgroup = l_bomgroup
        itemassignments = l_itemassignments
        items = l_items
        materialrelations = l_materialrelations
        return = l_return
        subitemassignments = l_subitemassignments
        subitems = l_subitems
        texts = l_texts
        variants = l_variants ).
    ENDIF.

    bomgroup = l_bomgroup.
    itemassignments = l_itemassignments.
    items = l_items.
    materialrelations = l_materialrelations.
    return = l_return.
    subitemassignments = l_subitemassignments.
    subitems = l_subitems.
    texts = l_texts.
    variants = l_variants.
  ENDMETHOD.

  METHOD zif_zpp_bom~csap_mat_bom_maintain.
    DATA l_alternative TYPE CSAP_MBOM-STLAL.
    DATA l_bom_usage TYPE CSAP_MBOM-STLAN.
    DATA l_change_no TYPE CSAP_MBOM-AENNR.
    DATA l_fl_bom_create TYPE CSDATA-XFELD.
    DATA l_fl_cad TYPE CSDATA-CHAR1.
    DATA l_fl_commit_and_wait TYPE CAPIFLAG-COMM_WAIT.
    DATA l_fl_complete TYPE CSDATA-XFELD.
    DATA l_fl_default_values TYPE CSDATA-XFELD.
    DATA l_fl_identify_by_guid TYPE CSDATA-XFELD.
    DATA l_fl_new_item TYPE CSDATA-XFELD.
    DATA l_fl_no_change_doc TYPE CAPIFLAG-NO_CHG_DOC.
    DATA l_fl_recursive TYPE CSDATA-XFELD.
    DATA l_i_stko TYPE STKO_API01.
    DATA l_material TYPE CSAP_MBOM-MATNR.
    DATA l_plant TYPE CSAP_MBOM-WERKS.
    DATA l_revision_level TYPE CSAP_MBOM-REVLV.
    DATA l_valid_from TYPE CSAP_MBOM-DATUV.
    DATA l_fl_warning TYPE CAPIFLAG-FLWARNING.
    DATA l_o_stko TYPE STKO_API02.
    DATA l_t_dep_data TYPE zif_zpp_types=>tt_csdep_dat.
    DATA l_t_dep_descr TYPE zif_zpp_types=>tt_csdep_desc.
    DATA l_t_dep_doc TYPE zif_zpp_types=>tt_csdep_doc.
    DATA l_t_dep_order TYPE zif_zpp_types=>tt_csdep_ord.
    DATA l_t_dep_source TYPE zif_zpp_types=>tt_csdep_sorc.
    DATA l_t_dmu_tmx TYPE zif_zpp_types=>tt_csdmu_tmx.
    DATA l_t_doc_link TYPE zif_zpp_types=>tt_csdoc_link.
    DATA l_t_fsh_bomd TYPE zif_zpp_types=>tt_fsh_tt_bomvd_api.
    DATA l_t_ltx_line TYPE zif_zpp_types=>tt_csltx_line.
    DATA l_t_sgt_bomc TYPE zif_zpp_types=>tt_sgt_comp_segment_t.
    DATA l_t_stpo TYPE zif_zpp_types=>tt_stpo_api03.
    DATA l_t_stpu TYPE zif_zpp_types=>tt_stpu_api01.
    l_alternative = alternative.
    l_bom_usage = bom_usage.
    l_change_no = change_no.
    l_fl_bom_create = fl_bom_create.
    l_fl_cad = fl_cad.
    l_fl_commit_and_wait = fl_commit_and_wait.
    l_fl_complete = fl_complete.
    l_fl_default_values = fl_default_values.
    l_fl_identify_by_guid = fl_identify_by_guid.
    l_fl_new_item = fl_new_item.
    l_fl_no_change_doc = fl_no_change_doc.
    l_fl_recursive = fl_recursive.
    l_i_stko = i_stko.
    l_material = material.
    l_plant = plant.
    l_revision_level = revision_level.
    l_valid_from = valid_from.
    l_t_dep_data = t_dep_data.
    l_t_dep_descr = t_dep_descr.
    l_t_dep_doc = t_dep_doc.
    l_t_dep_order = t_dep_order.
    l_t_dep_source = t_dep_source.
    l_t_dmu_tmx = t_dmu_tmx.
    l_t_doc_link = t_doc_link.
    l_t_fsh_bomd = t_fsh_bomd.
    l_t_ltx_line = t_ltx_line.
    l_t_sgt_bomc = t_sgt_bomc.
    l_t_stpo = t_stpo.
    l_t_stpu = t_stpu.

    IF mo_exit IS BOUND.
      mo_exit->before_csap_mat_bom_maintain( CHANGING
        alternative = l_alternative
        bom_usage = l_bom_usage
        change_no = l_change_no
        fl_bom_create = l_fl_bom_create
        fl_cad = l_fl_cad
        fl_commit_and_wait = l_fl_commit_and_wait
        fl_complete = l_fl_complete
        fl_default_values = l_fl_default_values
        fl_identify_by_guid = l_fl_identify_by_guid
        fl_new_item = l_fl_new_item
        fl_no_change_doc = l_fl_no_change_doc
        fl_recursive = l_fl_recursive
        i_stko = l_i_stko
        material = l_material
        plant = l_plant
        revision_level = l_revision_level
        valid_from = l_valid_from
        fl_warning = l_fl_warning
        o_stko = l_o_stko
        t_dep_data = l_t_dep_data
        t_dep_descr = l_t_dep_descr
        t_dep_doc = l_t_dep_doc
        t_dep_order = l_t_dep_order
        t_dep_source = l_t_dep_source
        t_dmu_tmx = l_t_dmu_tmx
        t_doc_link = l_t_doc_link
        t_fsh_bomd = l_t_fsh_bomd
        t_ltx_line = l_t_ltx_line
        t_sgt_bomc = l_t_sgt_bomc
        t_stpo = l_t_stpo
        t_stpu = l_t_stpu ).
    ENDIF.

    CALL FUNCTION 'CSAP_MAT_BOM_MAINTAIN'
      EXPORTING
        ALTERNATIVE         = l_alternative
        BOM_USAGE           = l_bom_usage
        CHANGE_NO           = l_change_no
        FL_BOM_CREATE       = l_fl_bom_create
        FL_CAD              = l_fl_cad
        FL_COMMIT_AND_WAIT  = l_fl_commit_and_wait
        FL_COMPLETE         = l_fl_complete
        FL_DEFAULT_VALUES   = l_fl_default_values
        FL_IDENTIFY_BY_GUID = l_fl_identify_by_guid
        FL_NEW_ITEM         = l_fl_new_item
        FL_NO_CHANGE_DOC    = l_fl_no_change_doc
        FL_RECURSIVE        = l_fl_recursive
        I_STKO              = l_i_stko
        MATERIAL            = l_material
        PLANT               = l_plant
        REVISION_LEVEL      = l_revision_level
        VALID_FROM          = l_valid_from
      IMPORTING
        FL_WARNING = l_fl_warning
        O_STKO     = l_o_stko
      TABLES
        T_DEP_DATA   = l_t_dep_data
        T_DEP_DESCR  = l_t_dep_descr
        T_DEP_DOC    = l_t_dep_doc
        T_DEP_ORDER  = l_t_dep_order
        T_DEP_SOURCE = l_t_dep_source
        T_DMU_TMX    = l_t_dmu_tmx
        T_DOC_LINK   = l_t_doc_link
        T_FSH_BOMD   = l_t_fsh_bomd
        T_LTX_LINE   = l_t_ltx_line
        T_SGT_BOMC   = l_t_sgt_bomc
        T_STPO       = l_t_stpo
        T_STPU       = l_t_stpu
      EXCEPTIONS
        ERROR = 1
        OTHERS = 2.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zpp_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_csap_mat_bom_maintain( CHANGING
        alternative = l_alternative
        bom_usage = l_bom_usage
        change_no = l_change_no
        fl_bom_create = l_fl_bom_create
        fl_cad = l_fl_cad
        fl_commit_and_wait = l_fl_commit_and_wait
        fl_complete = l_fl_complete
        fl_default_values = l_fl_default_values
        fl_identify_by_guid = l_fl_identify_by_guid
        fl_new_item = l_fl_new_item
        fl_no_change_doc = l_fl_no_change_doc
        fl_recursive = l_fl_recursive
        i_stko = l_i_stko
        material = l_material
        plant = l_plant
        revision_level = l_revision_level
        valid_from = l_valid_from
        fl_warning = l_fl_warning
        o_stko = l_o_stko
        t_dep_data = l_t_dep_data
        t_dep_descr = l_t_dep_descr
        t_dep_doc = l_t_dep_doc
        t_dep_order = l_t_dep_order
        t_dep_source = l_t_dep_source
        t_dmu_tmx = l_t_dmu_tmx
        t_doc_link = l_t_doc_link
        t_fsh_bomd = l_t_fsh_bomd
        t_ltx_line = l_t_ltx_line
        t_sgt_bomc = l_t_sgt_bomc
        t_stpo = l_t_stpo
        t_stpu = l_t_stpu ).
    ENDIF.

    fl_warning = l_fl_warning.
    o_stko = l_o_stko.
    t_dep_data = l_t_dep_data.
    t_dep_descr = l_t_dep_descr.
    t_dep_doc = l_t_dep_doc.
    t_dep_order = l_t_dep_order.
    t_dep_source = l_t_dep_source.
    t_dmu_tmx = l_t_dmu_tmx.
    t_doc_link = l_t_doc_link.
    t_fsh_bomd = l_t_fsh_bomd.
    t_ltx_line = l_t_ltx_line.
    t_sgt_bomc = l_t_sgt_bomc.
    t_stpo = l_t_stpo.
    t_stpu = l_t_stpu.
  ENDMETHOD.

ENDCLASS.
