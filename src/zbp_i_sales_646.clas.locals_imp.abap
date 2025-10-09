CLASS lhc_ZI_SALES_646 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_sales_646 RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_sales_646 RESULT result.
    METHODS customerval FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_sales_646~customerval.

ENDCLASS.

CLASS lhc_ZI_SALES_646 IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD customerVal.
    READ ENTITIES OF zi_sales_646 IN LOCAL MODE
    ENTITY zi_sales_646 FIELDS ( CustomerId ) WITH CORRESPONDING #( keys )
    RESULT DATA(salesHeader).

    LOOP AT salesheader INTO DATA(header).
      IF header-CustomerId IS INITIAL.
        APPEND VALUE #( %tky = header-%tky ) TO failed-zi_sales_646.
        APPEND VALUE #( %tky = header-%tky
        %msg =  new_message_with_text( severity = if_abap_behv_message=>severity-error
        text = 'Please enter the customer id' ) %element-CustomerId = if_abap_behv=>mk-on ) TO Reported-zi_sales_646.

      ELSE.

        SELECT SINGLE FROM /dmo/customer FIELDS customer_id
                                      WHERE customer_id = @header-CustomerId
            INTO @DATA(valid_customers).
        IF sy-subrc <> 0.
          APPEND VALUE #( %tky = header-%tky ) TO failed-zi_sales_646.
          APPEND VALUE #( %tky = header-%tky
          %msg =  new_message_with_text( severity = if_abap_behv_message=>severity-error
          text = 'Please enter the valid customer id' ) %element-CustomerId = if_abap_behv=>mk-on ) TO Reported-zi_sales_646.

        ENDIF.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
