@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ORDER_ITEM_U
  as select from zrom_order_i
  association to parent ZI_ORDER_U as _Order on $projection.Orderid = _Order.Orderid

{
  key orderitemid   as Orderitemid,
      orderid       as Orderid,
      productname   as Productname,
      unitfield     as Unitfield,
      @Semantics.quantity.unitOfMeasure: 'Unitfield'
      quantity      as Quantity,
      cukyfield     as Cukyfield,
      @Semantics.amount.currencyCode: 'Cukyfield'
      unitprice     as Unitprice,
      createdby     as Createdby,
      createdat     as Createdat,
      lastchangedby as Lastchangedby,
      changedat     as Changedat,

      /* Expose Public */

      _Order
}
