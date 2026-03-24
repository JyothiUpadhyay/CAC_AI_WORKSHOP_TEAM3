FUNCTION zfm_get_customer_data.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IV_CUSTOMER_ID) TYPE  KUNNR
*"  EXPORTING
*"     VALUE(ES_CUSTOMER)    TYPE  KNA1
*"  EXCEPTIONS
*"     CUSTOMER_NOT_FOUND
*"     INVALID_INPUT
*"----------------------------------------------------------------------

  " Validate input
  IF iv_customer_id IS INITIAL.
    RAISE invalid_input.
  ENDIF.

  " Read customer master data
  SELECT SINGLE *
    FROM kna1
    INTO es_customer
   WHERE kunnr = iv_customer_id.

  IF sy-subrc <> 0.
    RAISE customer_not_found.
  ENDIF.

ENDFUNCTION.
