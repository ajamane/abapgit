@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
@ObjectModel.semanticKey: [ 'WarehouseID' ]
define view entity ZR_WAREHOUSE72
  as select from ZWAREHOUSE72 as Warehouse
  association to parent ZR_INVENTORY72 as _Inventory on $projection.ParentUuid = _Inventory.Uuid
{
  key uuid as UUID,
  parent_uuid as ParentUUID,
  warehouse_id as WarehouseID,
  location as Location,
  @Semantics.quantity.unitOfMeasure: 'UnitOfMeasure'
  capacity as Capacity,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_UnitOfMeasureStdVH', 
    entity.element: 'UnitOfMeasure', 
    useForValidation: true
  } ]
  unit_of_measure as UnitOfMeasure,
  _Inventory
}
