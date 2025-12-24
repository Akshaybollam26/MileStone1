namespace Test.db;
using { cuid, managed} from '@sap/cds/common';
using { ZAPI_SALES_ORDER_SRVSampleService } from '../srv/ZAPI_SALES_ORDER_SRV';

type  Status: String enum{
    Pending = 'Pending';
    Rejected = 'Rejected';
    Approved = 'Approved';

}

entity SalesOrderApproval : cuid, managed {
    SalesOrderID : String(10);
    salesOrg: String(4);
    SoldToParty : String;
    netValue: Integer;
    currency: String(3);
    approvalStatus: Status;
    approvalComment: String;
    
}

