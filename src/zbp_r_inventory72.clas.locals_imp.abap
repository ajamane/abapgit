CLASS lhc_zr_inventory72 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR Inventory
        RESULT result,
      validate_stock_quality FOR VALIDATE ON SAVE
        IMPORTING keys FOR Inventory~validate_stock_quality,
      SET_DEFAULT_STATUS FOR DETERMINE ON MODIFY
            IMPORTING keys FOR Inventory~SET_DEFAULT_STATUS.
ENDCLASS.

CLASS lhc_zr_inventory72 IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD validate_stock_quality.


  DATA: lt_failed   TYPE TABLE FOR FAILED ZR_INVENTORY72,
        lt_reported TYPE TABLE FOR REPORTED ZR_INVENTORY72.

  READ ENTITIES OF zr_inventory72 IN LOCAL MODE
    ENTITY Inventory
      FIELDS ( StockQuantity )
      WITH CORRESPONDING #( keys )
    RESULT DATA(lt_entities).

  LOOP AT lt_entities ASSIGNING FIELD-SYMBOL(<fs_entity>).
    IF <fs_entity>-StockQuantity < 0.
      APPEND VALUE #( %tky = <fs_entity>-%tky ) TO lt_failed.
      APPEND VALUE #(
          %tky        = <fs_entity>-%tky
          %state_area = 'Validation'
          %msg        = new_message_with_text(
                          text     = 'StockQuantity cannot be negative.'
                          severity = if_abap_behv_message=>severity-error
                        )
      ) TO lt_reported.
    ENDIF.
  ENDLOOP.

 "failed-Inventory   = lt_failed.
  "reported-Inventory = lt_reported.

ENDMETHOD.


  METHOD SET_DEFAULT_STATUS.

  "DATA: lt_entities TYPE TABLE FOR UPDATE ZR_INVENTORY72.

  READ ENTITIES OF zr_inventory72 IN LOCAL MODE
    ENTITY Inventory
      FIELDS ( LocalCreatedAt )
      WITH CORRESPONDING #( keys )
    RESULT DATA(lt_entities).

  " Set CreatedDate to current system date for all entities
  MODIFY ENTITIES OF zr_inventory72 IN LOCAL MODE
    ENTITY Inventory
      UPDATE FIELDS ( LocalCreatedAt )
      WITH VALUE #(
        FOR entity IN lt_entities (
          %tky        = entity-%tky
         LocalCreatedAt = sy-datum
        )
      ).

  ENDMETHOD.

ENDCLASS.
