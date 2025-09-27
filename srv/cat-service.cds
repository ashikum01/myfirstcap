using com.sap.learning as db from '../db/schema';

service catalogserivice @(path:'/cat')

{
    entity Books as projection on db.Books{
        ID,
        title,
        author.name as writer,
        publCountry.name as publCountry,
        isHardcover,
        price.amount,
        price.currency,
        stock,
        author
    };

    entity Authors as projection on db.Authors
    {
        *,
       epoch.name as period
    }
    excluding
    {
        modifiedAt,
        modifiedBy,
        createdAt,
        createdBy
    };
}