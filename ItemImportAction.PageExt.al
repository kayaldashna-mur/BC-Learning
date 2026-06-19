pageextension 50139 "R Item Import Action" extends "Item List"
{
    actions
    {
        addlast(processing)
        {
            action(ImportItemCards)
            {
                Caption = 'Import Items';
                ApplicationArea = All;
                Image = Import;
                RunObject = xmlport "R Item Card Import";
                ToolTip = 'Import item card details from an XML file.';
            }
        }
    }
}
