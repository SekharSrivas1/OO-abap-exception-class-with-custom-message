CLASS zjp_abap DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

   INTERFACES if_oo_adt_classrun.
   METHODS : method_with_exception RAISING zcx_jp_sample_exception.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zjp_abap IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
      TRY.
        DATA(lo_abap_new) = NEW zjp_abap(  ).
        lo_abap_new->method_with_exception(  ).
      CATCH zcx_jp_sample_exception INTO DATA(LO_EXCEPTION).
        DATA(LV_ERROR) = lo_exception->get_text(  ).
        OUT->write( lv_error ).
      ENDTRY.
  ENDMETHOD.


  METHOD method_with_exception.
    RAISE EXCEPTION TYPE zcx_jp_sample_exception.
  ENDMETHOD.

ENDCLASS.
