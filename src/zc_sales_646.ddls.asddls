@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for sales data'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_SALES_646
provider contract transactional_query
as projection on ZI_SALES_646
{
    
   key SorderId,
   OrderDate,
   CustomerId,
   @Semantics.amount.currencyCode : 'currencycode'
   NetAmount,
   Currencycode,
   /* Associations */
   sales_item : redirected to composition child ZC_ITEM_646
}
