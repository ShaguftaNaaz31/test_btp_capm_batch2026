using {
     anubhav.db.master,
     anubhav.db.transaction
} from '../db/datamodel';

service CatalogService @(
     path    : 'CatalogService',
     requires: 'authenticated-user'
) {

     entity EmployeeSet @(restrict: [
          {
               grant: ['READ'],
               to   : 'Viewer',
               where: 'bankName = $user.spiderman'
          },
          {
               grant: [
                    'WRITE',
                    'DELETE'
               ],
               to   : 'Editor'
          }
     ])                        as projection on master.employee;

     // @readonly
     // @Capabilities : { Deletable : false, Updatable : false, Insertable : false }
     // @Capabilities: {Deletable: false}

     entity PurchaseOrderSet @(
          restrict                    : [
               {
                    grant: ['READ'],
                    to   : 'Viewer'
               },
               {
                    grant: [
                         'WRITE',
                         'DELETE'
                    ],
                    to   : 'Editor'
               }
          ],
          odata.draft.enabled         : true,
          Common.DefaultValuesFunction: 'getDefaultValue'
     )                         as
          projection on transaction.purchaseorder {
               *,
               case
                    OVERALL_STATUS
                    when 'A'
                         then 'Approved'
                    when 'X'
                         then 'Rejected'
                    when 'P'
                         then 'Pending'
                    when 'D'
                         then 'Delivered'
                    else 'Unknown'
               end as OverallStatus : String(10),

               case
                    OVERALL_STATUS
                    when 'A'
                         then '3'
                    when 'X'
                         then '1'
                    when 'P'
                         then '2'
                    when 'D'
                         then '3'
                    else 0
               end as IconColor     : Integer
          }
          actions {

               @cds.odata.bindingparameter.name: '_anubhav'
               @Common.SideEffects             : {TargetProperties: [
                    '_anubhav/GROSS_AMOUNT',
                    '_anubhav/OVERALL_STATUS'
               ], }
               action boost() returns PurchaseOrderSet;
          };

     entity PurchaseItemsSet   as projection on transaction.poitems;

     entity BusinessPartnerSet as projection on master.businesspartner;

     entity ProductSet         as projection on master.product;

     entity AddressSet         as projection on master.address;

     @readonly
     entity StatusCode         as projection on master.StatusCode;

     function getLargestOrder() returns array of PurchaseOrderSet;

     function getDefaultValue() returns PurchaseOrderSet;

}
