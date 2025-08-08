@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection-Order Root View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_ORDER_U
  provider contract transactional_query
  as projection on ZI_ORDER_U
{
  key Orderid,
      Customerid,
      Orderdate,
      Curr,
      @Semantics.amount.currencyCode: 'Curr'
      Amount,
      Status,
      Comments,
      Createdby,
      Createdat,
      Lastchangedby,
      Changedat,
      /* Associations */
      _OrderItem : redirected to composition child ZC_ORDER_ITEM_U
}
