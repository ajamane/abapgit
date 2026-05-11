@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Semantickey: [ 'WarehouseID' ]
}
@AccessControl.authorizationCheck: #MANDATORY
define view entity ZC_WAREHOUSE72
  as projection on ZR_WAREHOUSE72
  association [1..1] to ZR_WAREHOUSE72 as _BaseEntity on $projection.UUID = _BaseEntity.UUID
{
  key UUID,
  ParentUUID,
  WarehouseID,
  Location,
  @Semantics: {
    Quantity.Unitofmeasure: 'UnitOfMeasure'
  }
  Capacity,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  UnitOfMeasure,
  _Inventory : redirected to parent ZC_INVENTORY72,
  _BaseEntity
}
