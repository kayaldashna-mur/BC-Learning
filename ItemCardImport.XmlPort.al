xmlport 50136 "R Item Card Import"
{
    Caption = 'Item Card Import';
    Direction = Import;
    Format = VariableText;
    FieldSeparator = ',';
    TextEncoding = UTF8;

    schema
    {
        textelement(Items)
        {
            tableelement(ItemRecord; Item)
            {
                XmlName = 'Item';
                AutoSave = true;
                AutoUpdate = true;

                fieldelement(No; ItemRecord."No.")
                {
                }
                fieldelement(Description; ItemRecord.Description)
                {
                }
                fieldelement(Description2; ItemRecord."Description 2")
                {
                }
                fieldelement(SearchDescription; ItemRecord."Search Description")
                {
                }
                fieldelement(BaseUnitOfMeasure; ItemRecord."Base Unit of Measure")
                {
                }
                fieldelement(Type; ItemRecord.Type)
                {
                }
                fieldelement(InventoryPostingGroup; ItemRecord."Inventory Posting Group")
                {
                }
                fieldelement(GenProdPostingGroup; ItemRecord."Gen. Prod. Posting Group")
                {
                }
                fieldelement(VATProdPostingGroup; ItemRecord."VAT Prod. Posting Group")
                {
                }
                fieldelement(CostingMethod; ItemRecord."Costing Method")
                {
                }
                fieldelement(UnitCost; ItemRecord."Unit Cost")
                {
                }
                fieldelement(StandardCost; ItemRecord."Standard Cost")
                {
                }
                fieldelement(LastDirectCost; ItemRecord."Last Direct Cost")
                {
                }
                fieldelement(UnitPrice; ItemRecord."Unit Price")
                {
                }
                fieldelement(VendorNo; ItemRecord."Vendor No.")
                {
                }
                fieldelement(VendorItemNo; ItemRecord."Vendor Item No.")
                {
                }
                fieldelement(ItemDiscGroup; ItemRecord."Item Disc. Group")
                {
                }
                fieldelement(SalesUnitOfMeasure; ItemRecord."Sales Unit of Measure")
                {
                }
                fieldelement(PurchUnitOfMeasure; ItemRecord."Purch. Unit of Measure")
                {
                }
                fieldelement(Blocked; ItemRecord.Blocked)
                {
                }
            }
        }
    }
}
