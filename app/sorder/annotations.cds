using ZAPI_SALES_ORDER_SRVSampleService as service from '../../srv/ZAPI_SALES_ORDER_SRV';
annotate service.A_SalesOrder with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrder',
                Value : SalesOrder,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrderType',
                Value : SalesOrderType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrganization',
                Value : SalesOrganization,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DistributionChannel',
                Value : DistributionChannel,
            },
            {
                $Type : 'UI.DataField',
                Label : 'OrganizationDivision',
                Value : OrganizationDivision,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SoldToParty',
                Value : SoldToParty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'PurchaseOrderByCustomer',
                Value : PurchaseOrderByCustomer,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesDocApprovalStatus',
                Value : SalesDocApprovalStatus,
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
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Approval Status',
            ID : 'ApprovalStatus',
            Target : '@UI.FieldGroup#ApprovalStatus',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrder',
            Value : SalesOrder,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrderType',
            Value : SalesOrderType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrganization',
            Value : SalesOrganization,
        },
        {
            $Type : 'UI.DataField',
            Label : 'DistributionChannel',
            Value : DistributionChannel,
        },
        {
            $Type : 'UI.DataField',
            Label : 'OrganizationDivision',
            Value : OrganizationDivision,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'ZAPI_SALES_ORDER_SRVSampleService.Reject',
            Label : 'Reject',
            Inline: true,
            @UI.Hidden: {$edmJson: {$Not: {$Path: '/Configuration/IsManager'}}}
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'ZAPI_SALES_ORDER_SRVSampleService.Approve',
            Label : 'Approve',
            Inline : true,
            @UI.Hidden: {$edmJson: {$Not: {$Path: '/Configuration/IsManager'}}}
        },
    ],
    UI.FieldGroup #ApprovalStatus : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : to_Approval.approvalComment,
                Label : 'approvalComment',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.approvalStatus,
                Label : 'approvalStatus',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.currency,
                Label : 'currency',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.createdBy,
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.createdAt,
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.modifiedBy,
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.modifiedAt,
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.SalesOrderID,
                Label : 'SalesOrderID',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.SoldToParty,
                Label : 'SoldToParty',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.salesOrg,
                Label : 'salesOrg',
            },
            {
                $Type : 'UI.DataField',
                Value : to_Approval.netValue,
                Label : 'netValue',
            },
        ],
    },
);

