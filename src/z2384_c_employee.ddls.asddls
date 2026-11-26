@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Employee Consumption View'

@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.usageType: { serviceQuality: #D, sizeCategory: #M, dataClass: #MASTER }

define view entity z2384_C_Employee
  as select from z2384_R_Employee

{
  key EmployeeId,

      FirstName,
      LastName,
      BirthDate,
      EntryDate,
      DepartmentId,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      AnnualSalary,

      CurrencyCode,
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}
