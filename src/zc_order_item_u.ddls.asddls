@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection-Order Item Root View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_ORDER_ITEM_U
  as projection on ZI_ORDER_ITEM_U
{
  key Orderitemid,
      Orderid,
      Productname,
      Unitfield,
      @Semantics.quantity.unitOfMeasure: 'Unitfield'
      Quantity,
      Cukyfield,
      @Semantics.amount.currencyCode: 'Cukyfield'
      Unitprice,
      Createdby,
      Createdat,
      Lastchangedby,
      Changedat,
      /* Associations */
      _Order : redirected to parent ZC_ORDER_U
}
