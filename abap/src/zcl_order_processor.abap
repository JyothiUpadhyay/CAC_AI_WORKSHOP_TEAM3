CLASS zcl_order_processor DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES:
      BEGIN OF ty_order,
        order_id   TYPE vbeln,
        customer   TYPE kunnr,
        amount     TYPE netwr,
        currency   TYPE waers,
        status     TYPE char2,
      END OF ty_order,
      tt_orders TYPE STANDARD TABLE OF ty_order WITH EMPTY KEY.

    METHODS:
      constructor
        IMPORTING
          io_db_gateway TYPE REF TO zif_db_gateway OPTIONAL,
      process_order
        IMPORTING
          is_order        TYPE ty_order
        RETURNING
          VALUE(rv_success) TYPE abap_bool
        RAISING
          zcx_order_error,
      get_open_orders
        RETURNING
          VALUE(rt_orders) TYPE tt_orders.

  PRIVATE SECTION.
    DATA: mo_db_gateway TYPE REF TO zif_db_gateway.

    METHODS:
      validate_order
        IMPORTING
          is_order          TYPE ty_order
        RETURNING
          VALUE(rv_valid)   TYPE abap_bool,
      enrich_order
        CHANGING
          cs_order TYPE ty_order,
      save_order
        IMPORTING
          is_order          TYPE ty_order
        RETURNING
          VALUE(rv_success) TYPE abap_bool.
ENDCLASS.

CLASS zcl_order_processor IMPLEMENTATION.

  METHOD constructor.
    IF io_db_gateway IS SUPPLIED AND io_db_gateway IS NOT INITIAL.
      mo_db_gateway = io_db_gateway.
    ELSE.
      CREATE OBJECT mo_db_gateway TYPE zcl_db_gateway.
    ENDIF.
  ENDMETHOD.

  METHOD process_order.
    rv_success = abap_false.

    IF validate_order( is_order ) = abap_false.
      RAISE EXCEPTION TYPE zcx_order_error
        EXPORTING
          textid = zcx_order_error=>invalid_order
          order_id = is_order-order_id.
    ENDIF.

    DATA(ls_order) = is_order.
    enrich_order( CHANGING cs_order = ls_order ).

    rv_success = save_order( ls_order ).
  ENDMETHOD.

  METHOD get_open_orders.
    mo_db_gateway->select_orders(
      EXPORTING
        iv_status = 'OP'
      IMPORTING
        et_orders = rt_orders ).
  ENDMETHOD.

  METHOD validate_order.
    rv_valid = abap_true.

    " Order ID must not be initial
    IF is_order-order_id IS INITIAL.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Customer number must not be initial
    IF is_order-customer IS INITIAL.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Amount must be positive
    IF is_order-amount <= 0.
      rv_valid = abap_false.
      RETURN.
    ENDIF.

    " Currency must be supplied
    IF is_order-currency IS INITIAL.
      rv_valid = abap_false.
    ENDIF.
  ENDMETHOD.

  METHOD enrich_order.
    " Default status to 'OP' (open) if not set
    IF cs_order-status IS INITIAL.
      cs_order-status = 'OP'.
    ENDIF.
  ENDMETHOD.

  METHOD save_order.
    mo_db_gateway->insert_order(
      EXPORTING
        is_order      = is_order
      RECEIVING
        rv_success    = rv_success ).
  ENDMETHOD.

ENDCLASS.
