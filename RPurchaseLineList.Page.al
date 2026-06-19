page 50130 RPurchaseLineList
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RPurchaseLineTable;
    Caption = 'RPurchase Lines';
    CardPageId = RPurchaseLineCardPage;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec.DocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(LineNo; Rec.LineNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
                }
                field(ItemNo; Rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity.';
                }
                field(UnitPrice; Rec.UnitPrice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price.';
                }
                field(LineAmount; Rec.LineAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line amount.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            // Add actions here if needed
        }
    }
}
