using ZAPI_SALES_ORDER_SRV from './external/ZAPI_SALES_ORDER_SRV.cds';
using {Test.db} from '../db/schema';

service ZAPI_SALES_ORDER_SRVSampleService {
    @restrict: [
        {
            grant: '*',
            to   : 'IsManager'
        },
        {
            grant: [
                'READ'
            ],
            to   : 'Employee'
        }
    ]
    entity A_SalesOrder       as
        projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder {
            key SalesOrder,
                SalesOrderType,
                SalesOrganization,
                DistributionChannel,
                OrganizationDivision,
                SoldToParty,
                PurchaseOrderByCustomer,
                SalesDocApprovalStatus,
                to_Item,
                to_Approval : Association to SalesOrderApproval
                                  on to_Approval.SalesOrderID = SalesOrder
        }
        
        actions {
            action Approve() returns String;
            action Reject()  returns String;
        };

    @odata.draft.enabled
    entity SalesOrderApproval as projection on db.SalesOrderApproval;
    
    @odata.singleton  @cds.persistence.skip
    entity Configuration {
        key ID        : String;
            IsManager : Boolean;
    }

}
