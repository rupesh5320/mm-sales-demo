@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INTERFACE VIEW FOR SALES DATA'
//@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS
@Search.searchable: true
define root view entity ZI_SALES_646
as select from zsales_header as sales_header
composition[0..*] of ZI_ITEM_646  as sales_item
{
    
    key sorder_id as SorderId,
    order_date as OrderDate,
    customer_id as CustomerId,
    @Semantics.amount.currencyCode : 'currencycode'
    net_amount as NetAmount,
    @Consumption.valueHelpDefinition: [ {
      entity.name: 'I_Currency',
      entity.element: 'Currency',
      useForValidation: true
      } ]
      @EndUserText.label: 'Sensitive'
    currencycode as Currencycode,
    sales_item
}
