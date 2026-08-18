CLASS zcl_age_exc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .

    METHODS
        CHECK_AGE
         IMPORTING
            IV_AGE TYPE I
         RAISING
            zcx_jp_sample_exception.


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_age_exc IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TRY.
      data(lo_obj) = new zcl_age_exc(  ).

       lo_obj->check_age( iv_age = 19 ).

       out->write( 'Age Is Valid' ).

       CATCH ZCX_JP_SAMPLE_EXCEPTION INTO DATA(lo_exp).
        out->write( lo_exp->get_text(  ) ).
    ENDTRY.

  ENDMETHOD.

  METHOD check_age.

       if iv_age > 18.

           RAISE EXCEPTION new ZCX_JP_SAMPLE_EXCEPTION( textid = ZCX_JP_SAMPLE_EXCEPTION=>zcx_oo_general ).

       ENDIF.


  ENDMETHOD.

ENDCLASS.
