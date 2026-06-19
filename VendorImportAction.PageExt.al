pageextension 50138 "R Vendor Import Action" extends "Vendor List"
{
    actions
    {
        addlast(processing)
        {
            action(ImportVendorCards)
            {
                Caption = 'Import Vendors';
                ApplicationArea = All;
                Image = Import;
                RunObject = xmlport "R Vendor Card Import";
                ToolTip = 'Import vendor card details from an XML file.';
            }
        }
    }
}
