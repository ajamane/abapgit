@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZInventory72', 
  Semantickey: [ 'InventoryID' ]
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_INVENTORY72
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_INVENTORY72
  association [1..1] to ZR_INVENTORY72 as _BaseEntity on $projection.UUID = _BaseEntity.UUID
{
  key UUID,
  InventoryID,
  ItemName,
  @Semantics: {
    Quantity.Unitofmeasure: 'UnitOfMeasure'
  }
  StockQuantity,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  UnitOfMeasure,
  @Semantics: {
    User.Createdby: true
  }
  LocalCreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  LocalCreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _Warehouse : redirected to composition child ZC_WAREHOUSE72,
  _BaseEntity
}
