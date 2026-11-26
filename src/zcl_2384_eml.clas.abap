CLASS zcl_2384_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_2384_EML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA agencies_upd TYPE TABLE FOR UPDATE /dmo/i_agencytp.

    agencies_upd = VALUE #( (
        agencyid = '070004'
        name = 'Loïc Nazaries Data Science'
    ) ).

    MODIFY ENTITIES OF /dmo/i_agencytp
    ENTITY /dmo/agency
    UPDATE FIELDS ( name ) WITH agencies_upd.
    COMMIT ENTITIES.

    out->write( `Mise à jour terminée !` ).
  ENDMETHOD.
ENDCLASS.
