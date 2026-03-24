CLASS zcl_order_processor_test DEFINITION
  FOR TESTING
  RISK LEVEL HARMLESS
  DURATION SHORT
  FINAL.

  PRIVATE SECTION.
    DATA: mo_cut   TYPE REF TO zcl_order_processor,   " Class Under Test
          mo_db_mock TYPE REF TO zcl_db_gateway_mock.

    METHODS:
      setup,
      " Happy path
      test_process_valid_order     FOR TESTING,
      test_get_open_orders         FOR TESTING,
      " Validation failures
      test_process_empty_order_id  FOR TESTING,
      test_process_empty_customer  FOR TESTING,
      test_process_zero_amount     FOR TESTING,
      test_process_negative_amount FOR TESTING,
      test_process_empty_currency  FOR TESTING,
      " Status enrichment
      test_enrich_sets_default_status FOR TESTING.
ENDCLASS.

CLASS zcl_order_processor_test IMPLEMENTATION.

  METHOD setup.
    CREATE OBJECT mo_db_mock.
    CREATE OBJECT mo_cut
      EXPORTING
        io_db_gateway = mo_db_mock.
  ENDMETHOD.

  METHOD test_process_valid_order.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      order_id = '0000012345'
      customer = '0000100001'
      amount   = '500.00'
      currency = 'EUR'
    ).

    DATA(lv_success) = mo_cut->process_order( ls_order ).

    cl_abap_unit_assert=>assert_true(
      act = lv_success
      msg = 'process_order should succeed for a valid order'
    ).
  ENDMETHOD.

  METHOD test_get_open_orders.
    " Seed mock with two open orders
    mo_db_mock->seed_orders( 2 ).

    DATA(lt_orders) = mo_cut->get_open_orders( ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_orders )
      exp = 2
      msg = 'get_open_orders should return all seeded open orders'
    ).
  ENDMETHOD.

  METHOD test_process_empty_order_id.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      customer = '0000100001'
      amount   = '100.00'
      currency = 'USD'
    ).

    TRY.
      mo_cut->process_order( ls_order ).
      cl_abap_unit_assert=>fail( 'Exception expected for empty order ID' ).
    CATCH zcx_order_error.
      " Expected – test passes
    ENDTRY.
  ENDMETHOD.

  METHOD test_process_empty_customer.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      order_id = '0000099999'
      amount   = '200.00'
      currency = 'GBP'
    ).

    TRY.
      mo_cut->process_order( ls_order ).
      cl_abap_unit_assert=>fail( 'Exception expected for empty customer' ).
    CATCH zcx_order_error.
      " Expected
    ENDTRY.
  ENDMETHOD.

  METHOD test_process_zero_amount.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      order_id = '0000099998'
      customer = '0000100002'
      amount   = '0.00'
      currency = 'EUR'
    ).

    TRY.
      mo_cut->process_order( ls_order ).
      cl_abap_unit_assert=>fail( 'Exception expected for zero amount' ).
    CATCH zcx_order_error.
      " Expected
    ENDTRY.
  ENDMETHOD.

  METHOD test_process_negative_amount.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      order_id = '0000099997'
      customer = '0000100003'
      amount   = '-50.00'
      currency = 'EUR'
    ).

    TRY.
      mo_cut->process_order( ls_order ).
      cl_abap_unit_assert=>fail( 'Exception expected for negative amount' ).
    CATCH zcx_order_error.
      " Expected
    ENDTRY.
  ENDMETHOD.

  METHOD test_process_empty_currency.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      order_id = '0000099996'
      customer = '0000100004'
      amount   = '300.00'
    ).

    TRY.
      mo_cut->process_order( ls_order ).
      cl_abap_unit_assert=>fail( 'Exception expected for empty currency' ).
    CATCH zcx_order_error.
      " Expected
    ENDTRY.
  ENDMETHOD.

  METHOD test_enrich_sets_default_status.
    DATA(ls_order) = VALUE zcl_order_processor=>ty_order(
      order_id = '0000012346'
      customer = '0000100001'
      amount   = '750.00'
      currency = 'EUR'
      " status intentionally left empty
    ).

    mo_cut->process_order( ls_order ).

    DATA(lt_saved) = mo_db_mock->get_saved_orders( ).
    READ TABLE lt_saved INTO DATA(ls_saved) INDEX 1.

    cl_abap_unit_assert=>assert_equals(
      act = ls_saved-status
      exp = 'OP'
      msg = 'enrich_order should default status to OP'
    ).
  ENDMETHOD.

ENDCLASS.
