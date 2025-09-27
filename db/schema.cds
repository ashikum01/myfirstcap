namespace com.sap.learning;

using
{
    cuid,
    managed,
    Country,
    Currency,
    sap.common.CodeList
}
from '@sap/cds/common';

annotate Authors
{
    modifiedAt
        @odata.etag;
}

annotate Books
{
    modifiedAt
        @odata.etag;
}

entity Books : cuid, managed
{
    title : localized String(255)
        @mandatory;
    author : Association to one Authors
        @assert.target
        @mandatory;
    genre : Genre
        @assert.range;
    publCountry : Country;
    stock : NoOfBooks default 0;
    price : Price;
    isHardcover : Boolean;
}

type Price
{
    amount : Decimal;
    currency : Currency;
}

entity Authors : cuid, managed
{
    name : String(100)
        @mandatory;
    dateOfBirth : Date;
    dateOfDeath : Date;
    epoch : Association to one Ephocs;
    books : Association to many Books on books.author = $self;
}

entity Ephocs : CodeList
{
    key ID : Integer;
}

type Genre : Integer enum
{
    fiction = 1;
    non_fiction = 2;
}

type NoOfBooks : Integer;

