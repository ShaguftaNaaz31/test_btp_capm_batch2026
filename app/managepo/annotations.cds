using CatalogService as service from '../../srv/CatalogService';

annotate service.PurchaseOrderSet with @(

    UI.SelectionFields: [
        PO_ID,
        PARTNER_GUID.COMPANY_NAME,
        PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        GROSS_AMOUNT,
        OVERALL_STATUS
    ],

    UI.LineItem       : [
        {
            $Type : 'UI.DataField',
            Value : PO_ID,
        },
        {
            $Type : 'UI.DataField',
            Value : PARTNER_GUID.COMPANY_NAME,
        },
        {
            $Type : 'UI.DataField',
            Value : PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        },
        {
            $Type : 'UI.DataField',
            Value : GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CatalogService.boost',
            Label : 'Boost',
            Inline : true
        },
        {
            $Type : 'UI.DataField',
            Value : OVERALL_STATUS,
            Criticality: IconColor
        },
    ],

    UI.HeaderInfo     : {
        TypeName: 'Purchase Order',
        TypeNamePlural: 'Purchase Orders',
        Title: { Value: PO_ID },
        Description: { Value: PARTNER_GUID.COMPANY_NAME },
        ImageUrl: 'https://tse2.mm.bing.net/th/id/OIP.dlLIF6zYl1uAivoc-aM1fwHaHa?pid=Api&h=220&P=0'
    },

    UI.Facets: [
        {
            $Type : 'UI.CollectionFacet',
            Label : 'General Information',
            Facets : [
                {
                    Label : 'Basin Information',
                    $Type : 'UI.ReferenceFacet',
                    Target : '@UI.Identification',
                },
                {
                    Label : 'Pricing Details',
                    $Type : 'UI.ReferenceFacet',
                    Target : '@UI.FieldGroup#Spiderman',
                },
                {
                    Label : 'Additional Data',
                    $Type : 'UI.ReferenceFacet',
                    Target : '@UI.FieldGroup#Superman',
                }
            ]
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Items',
            Target : 'Items/@UI.LineItem',
        },
    ],

    UI.Identification: [
        {
            $Type : 'UI.DataField',
            Value : PO_ID,
        },
        {
            $Type : 'UI.DataField',
            Value : PARTNER_GUID_NODE_KEY,
        },
        {
            $Type : 'UI.DataField',
            Value : NOTE,
        },
        
    ],

    UI.FieldGroup #Spiderman: {
        Label: 'Pricing Details',
        Data: [
            {
                $Type : 'UI.DataField',
                Value : GROSS_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Value : NET_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Value : TAX_AMOUNT,
            },
        ]
    },


    UI.FieldGroup #Superman:{
        Label: 'Additional Details',
        Data: [
            {
                $Type : 'UI.DataField',
                Value : CURRENCY_code,
            },
            {
                $Type : 'UI.DataField',
                Value : OVERALL_STATUS,
            },
            {
                $Type : 'UI.DataField',
                Value : LIFECYCLE_STATUS,
            },
        ]
    }
);

annotate service.PurchaseItemsSet with @(

    UI.HeaderInfo     : {
        TypeName: 'PO Item',
        TypeNamePlural: 'Purchase Order Items',
        Title: { Value: PO_ITEM_POS },
        Description: { Value: PRODUCT_GUID.DESCRIPTION }
    },

    UI.LineItem       : [
        {
            $Type : 'UI.DataField',
            Value : PO_ITEM_POS,
        },
        {
            $Type : 'UI.DataField',
            Value : PRODUCT_GUID_NODE_KEY,
        },
        {
            $Type : 'UI.DataField',
            Value : GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : NET_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : TAX_AMOUNT,
        },
    ],

    UI.Facets:[
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Item Details',
            Target : '@UI.Identification',
        },
    ],
    UI.Identification: [
        {
            $Type : 'UI.DataField',
            Value : PO_ITEM_POS,
        },
        {
            $Type : 'UI.DataField',
            Value : PRODUCT_GUID_NODE_KEY,
        },
        {
            $Type : 'UI.DataField',
            Value : GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : NET_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : TAX_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : CURRENCY_code,
        },
    ]
);


annotate service.PurchaseOrderSet with {
    @(
        Common.Text: OverallStatus,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'StatusCode',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : OVERALL_STATUS,
                    ValueListProperty : 'code',
                },
            ],
            Label : '{i18n>Status}',
        },
        Common.ValueListWithFixedValues : true,
    )
    OVERALL_STATUS;

    @Common.Text: NOTE
    PO_ID;
    
    @Common.Text: PARTNER_GUID.COMPANY_NAME
    @ValueList.entity: 'BusinessPartnerSet'
    // @UI.Hidden: true
    // @Common: { TextArrangement : #TextOnly }
    PARTNER_GUID;
};

annotate service.PurchaseItemsSet with {
    @Common.Text: PRODUCT_GUID.DESCRIPTION
    @ValueList.entity: 'ProductSet'
    PRODUCT_GUID;
};

@cds.odata.valuelist
annotate service.BusinessPartnerSet with @(
    UI.Identification:[
        {
            $Type : 'UI.DataField',
            Value : COMPANY_NAME,
        },
    ]
);

@cds.odata.valuelist
annotate service.ProductSet with @(
    UI.Identification:[
        {
            $Type : 'UI.DataField',
            Value : DESCRIPTION,
        },
    ]
);


annotate service.StatusCode with {
    code @Common.Text : value
};

