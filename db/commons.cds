namespace anubhav.common;
using { Currency } from '@sap/cds/common';


type Guid   : String(32);

type Gender : String(1) enum {
    male = 'M';
    female = 'F';
    undisclosed = 'U';
}

type AmountT : Decimal(10, 2) @(
    Semantic.amount.currencyCode : 'CURRENCY_code'
    // sap.unit: 'CURRENCY_code'

);

aspect Amount {
    CURRENCY: Currency;
    GROSS_AMOUNT: AmountT @(title : '{i18n>GROSS_AMOUNT}');
    NET_AMOUNT: AmountT @(title : '{i18n>NET_AMOUNT}');
    TAX_AMOUNT: AmountT @(title : '{i18n>TAX_AMOUNT}');
}

type PhoneNumber : String(32) @assert.format : '^[6-9]\d{9}$';

type Email : String(125) @assert.format : '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';