pageextension 50137 "R Customer Import Action" extends "Customer List"
{
    actions
    {
        addlast(processing)
        {
            action(ImportCustomerCards)
            {
                Caption = 'Import Customers';
                ApplicationArea = All;
                Image = Import;
                RunObject = xmlport "R Customer Card Import";
                ToolTip = 'Import customer card details from an XML file.';
            }
        }
    }
}
