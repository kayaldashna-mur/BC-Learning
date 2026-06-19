xmlport 50134 "R Customer Card Import"
{
    Caption = 'Customer Card Import';
    Direction = Import;
    Format = VariableText;
    FieldSeparator = ',';
    TextEncoding = UTF8;

    schema
    {
        textelement(Customers)
        {
            tableelement(CustomerRecord; Customer)
            {
                XmlName = 'Customer';
                AutoSave = true;
                AutoUpdate = true;

                fieldelement(No; CustomerRecord."No.")
                {
                }
                fieldelement(Name; CustomerRecord.Name)
                {
                }
                fieldelement(SearchName; CustomerRecord."Search Name")
                {
                }
                fieldelement(Name2; CustomerRecord."Name 2")
                {
                }
                fieldelement(Address; CustomerRecord.Address)
                {
                }
                fieldelement(Address2; CustomerRecord."Address 2")
                {
                }
                fieldelement(City; CustomerRecord.City)
                {
                }
                fieldelement(Contact; CustomerRecord.Contact)
                {
                }
                fieldelement(PhoneNo; CustomerRecord."Phone No.")
                {
                }
                fieldelement(Email; CustomerRecord."E-Mail")
                {
                }
                fieldelement(HomePage; CustomerRecord."Home Page")
                {
                }
                fieldelement(GenBusPostingGroup; CustomerRecord."Gen. Bus. Posting Group")
                {
                }
                fieldelement(CustomerPostingGroup; CustomerRecord."Customer Posting Group")
                {
                }
                fieldelement(VATBusPostingGroup; CustomerRecord."VAT Bus. Posting Group")
                {
                }
                fieldelement(CurrencyCode; CustomerRecord."Currency Code")
                {
                }
                fieldelement(PaymentTermsCode; CustomerRecord."Payment Terms Code")
                {
                }
                fieldelement(ShipmentMethodCode; CustomerRecord."Shipment Method Code")
                {
                }
                fieldelement(CountryRegionCode; CustomerRecord."Country/Region Code")
                {
                }
                fieldelement(PostCode; CustomerRecord."Post Code")
                {
                }
                fieldelement(Blocked; CustomerRecord.Blocked)
                {
                }
            }
        }
    }
}
