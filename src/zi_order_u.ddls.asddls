/*
*&---------------------------------------------------------------------*
*& SAP RAP Unmanaged Scenario - Order Application
*& Parent-Child Relationship  Parent(Order) -> Order Items(Child)
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Interface view for Order (Root Entity)
*&---------------------------------------------------------------------*

*/

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Order Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_ORDER_U
  as select from zrom_order
  composition [1..*] of ZI_ORDER_ITEM_U as _OrderItem

{
  key orderid       as Orderid,
      customerid    as Customerid,
      orderdate     as Orderdate,
      curr          as Curr,
      @Semantics.amount.currencyCode: 'Curr'
      amount        as Amount,
      status        as Status,
      comments      as Comments,
      createdby     as Createdby,
      createdat     as Createdat,
      lastchangedby as Lastchangedby,
      changedat     as Changedat,

      /* Expose Public */
      _OrderItem
}
