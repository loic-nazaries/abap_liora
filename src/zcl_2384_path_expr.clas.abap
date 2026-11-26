CLASS zcl_2384_path_expr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_2384_path_expr IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    SELECT
*    FROM /lrn/c_employee_ann
*    FIELDS employeeid,
*           firstname,
*           lastname,
*           departmentid
*    INTO TABLE @DATA(result).
    SELECT
    FROM Z2384_C_EmployeeQuery
    FIELDS employeeid ,
        Firstname ,
        Lastname ,
        Departmentid ,
        Departmentdescription ,
        AssistantName ,
        \_department\_head-lastname AS headname
    INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
