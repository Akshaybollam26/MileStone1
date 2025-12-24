using ZAPI_SALES_ORDER_SRVSampleService as service from '../../srv/ZAPI_SALES_ORDER_SRV';
annotate service.SalesOrderApproval with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrderID',
                Value : SalesOrderID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesOrg',
                Value : salesOrg,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SoldToParty',
                Value : SoldToParty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'netValue',
                Value : netValue,
            },
            {
                $Type : 'UI.DataField',
                Label : 'currency',
                Value : currency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvalStatus',
                Value : approvalStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvalComment',
                Value : approvalComment,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrderID',
            Value : SalesOrderID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesOrg',
            Value : salesOrg,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SoldToParty',
            Value : SoldToParty,
        },
        {
            $Type : 'UI.DataField',
            Label : 'netValue',
            Value : netValue,
        },
        {
            $Type : 'UI.DataField',
            Label : 'currency',
            Value : currency,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ZAPI_SALES_ORDER_SRVSampleService.Approve',
            Label : 'Approve',
            Inline : true,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ZAPI_SALES_ORDER_SRVSampleService.Reject',
            Label : 'Reject',
            Inline : true,
        },
    ],
);

