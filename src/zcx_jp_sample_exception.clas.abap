CLASS zcx_jp_sample_exception DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
    INTERFACES if_t100_message .
    INTERFACES if_t100_dyn_msg .

  CONSTANTS:
       BEGIN OF zcx_oo_general,
            MSGID TYPE symsgid VALUE 'ZJP_MSG',
            MSGNO TYPE symsgno VALUE '001',
            ATTR1 TYPE scx_attrname VALUE '',
            ATTR2 TYPE scx_attrname VALUE '',
            ATTR3 TYPE scx_attrname VALUE '',
            ATTR4 TYPE scx_attrname VALUE '',
       END OF zcx_oo_general.


    METHODS constructor
      IMPORTING
        !textid   LIKE if_t100_message=>t100key OPTIONAL
        !previous LIKE previous OPTIONAL .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcx_jp_sample_exception IMPLEMENTATION.


  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    super->constructor(
    previous = previous
    ).
    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.
ENDCLASS.
