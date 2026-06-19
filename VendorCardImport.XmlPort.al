xmlport 50135 "R Vendor Card Import"
{
    Caption = 'Vendor Card Import';
    Direction = Import;
    Format = VariableText;
    FieldSeparator = ',';
    TextEncoding = UTF8;

    schema
    {
        textelement(Vendors)
        {
            tableelement(VendorRecord; Vendor)
            {
                XmlName = 'Vendor';
                AutoSave = true;
                AutoUpdate = true;

                fieldelement(No; VendorRecord."No.")
                {
                }
                fieldelement(Name; VendorRecord.Name)
                {
                }
                fieldelement(SearchName; VendorRecord."Search Name")
                {
                }
                fieldelement(Name2; VendorRecord."Name 2")
                {
                }
                fieldelement(Address; VendorRecord.Address)
                {
                }
                fieldelement(Address2; VendorRecord."Address 2")
                {
                }
                fieldelement(City; VendorRecord.City)
                {
                }
                fieldelement(Contact; VendorRecord.Contact)
                {
                }
                fieldelement(PhoneNo; VendorRecord."Phone No.")
                {
                }
                fieldelement(Email; VendorRecord."E-Mail")
                {
                }
                fieldelement(HomePage; VendorRecord."Home Page")
                {
                }
                fieldelement(GenBusPostingGroup; VendorRecord."Gen. Bus. Posting Group")
                {
                }
                fieldelement(VendorPostingGroup; VendorRecord."Vendor Posting Group")
                {
                }
                fieldelement(VATBusPostingGroup; VendorRecord."VAT Bus. Posting Group")
                {
                }
                fieldelement(CurrencyCode; VendorRecord."Currency Code")
                {
                }
                fieldelement(PaymentTermsCode; VendorRecord."Payment Terms Code")
                {
                }
                fieldelement(ShipmentMethodCode; VendorRecord."Shipment Method Code")
                {
                }
                fieldelement(CountryRegionCode; VendorRecord."Country/Region Code")
                {
                }
                fieldelement(PostCode; VendorRecord."Post Code")
                {
                }
                fieldelement(Blocked; VendorRecord.Blocked)
                {
                }
            }
        }
    }
}
