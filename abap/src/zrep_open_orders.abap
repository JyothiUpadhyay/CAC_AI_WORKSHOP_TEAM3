*&---------------------------------------------------------------------*
*& Report  ZREP_OPEN_ORDERS
*& Description: List open sales orders with aging analysis
*&---------------------------------------------------------------------*
REPORT zrep_open_orders.

TYPES:
  BEGIN OF ty_order_display,
    order_id    TYPE vbeln,
    customer    TYPE kunnr,
    cust_name   TYPE name1,
    order_date  TYPE erdat,
    amount      TYPE netwr,
    currency    TYPE waers,
    age_days    TYPE i,
    age_bucket  TYPE char10,
  END OF ty_order_display.

DATA: gt_orders  TYPE STANDARD TABLE OF ty_order_display,
      gs_order   TYPE ty_order_display,
      gv_today   TYPE sy-datum.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
  SELECT-OPTIONS: so_kunnr FOR gs_order-customer,
                  so_erdat FOR gs_order-order_date.
  PARAMETERS:     p_max    TYPE i DEFAULT 100.
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  gv_today = sy-datum.

  SELECT vbak~vbeln, vbak~kunnr, kna1~name1, vbak~erdat,
         vbak~netwr, vbak~waers
    FROM vbak
    INNER JOIN kna1 ON kna1~kunnr = vbak~kunnr
    INTO TABLE @DATA(lt_raw)
   WHERE vbak~kunnr IN @so_kunnr
     AND vbak~erdat IN @so_erdat
     AND vbak~gbstk <> 'C'           " Not fully delivered
   UP TO @p_max ROWS.

  LOOP AT lt_raw ASSIGNING FIELD-SYMBOL(<lfs_raw>).
    gs_order-order_id   = <lfs_raw>-vbeln.
    gs_order-customer   = <lfs_raw>-kunnr.
    gs_order-cust_name  = <lfs_raw>-name1.
    gs_order-order_date = <lfs_raw>-erdat.
    gs_order-amount     = <lfs_raw>-netwr.
    gs_order-currency   = <lfs_raw>-waers.
    gs_order-age_days   = gv_today - <lfs_raw>-erdat.

    CASE gs_order-age_days.
      WHEN 0 TO 30.
        gs_order-age_bucket = '0-30 days'.
      WHEN 31 TO 60.
        gs_order-age_bucket = '31-60 days'.
      WHEN 61 TO 90.
        gs_order-age_bucket = '61-90 days'.
      WHEN OTHERS.
        gs_order-age_bucket = '> 90 days'.
    ENDCASE.

    APPEND gs_order TO gt_orders.
    CLEAR gs_order.
  ENDLOOP.

  " Sort by age descending (oldest first)
  SORT gt_orders BY age_days DESCENDING.

END-OF-SELECTION.
  LOOP AT gt_orders ASSIGNING FIELD-SYMBOL(<lfs_order>).
    WRITE: / <lfs_order>-order_id,
             <lfs_order>-customer,
             <lfs_order>-cust_name,
             <lfs_order>-order_date,
             <lfs_order>-amount,
             <lfs_order>-currency,
             <lfs_order>-age_days,
             <lfs_order>-age_bucket.
  ENDLOOP.
