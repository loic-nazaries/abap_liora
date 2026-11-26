CLASS zcl_2384_iterate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_2384_ITERATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Déclaration constante
    CONSTANTS max_count TYPE i VALUE 4.

* Déclaration deux tables interne
    DATA numbers TYPE TABLE OF i.
    DATA output TYPE TABLE OF string.

* Boucle pour calculer la suite de Fibonacci ( Position N = valeur en N-1 + Valeur en N-2 )
    DO max_count TIMES.
      CASE sy-index.
        WHEN 1.
          APPEND 0 TO numbers.
        WHEN 2.
          APPEND 1 TO numbers.
        WHEN OTHERS.
          APPEND numbers[ sy-index - 2 ] + numbers[ sy-index - 1 ] TO numbers.
      ENDCASE.
    ENDDO.

* Parcourir la table interne et afficher les n premiers termes de la suite de Fibonacci
    DATA(counter) = 0.
    LOOP AT numbers INTO DATA(number).
      counter = counter + 1.
      APPEND |{ counter WIDTH = 4 }: { number WIDTH = 10 ALIGN = RIGHT }| TO output.
      out->write(
        data = output
        name = |The first { counter } Fibonacci Numbers|
      ).
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
