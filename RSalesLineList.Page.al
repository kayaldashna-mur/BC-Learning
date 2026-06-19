page 50122 RSalesLineList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RSalesLineTable;
    Caption = 'Sales Lines';
    CardPageId = RSalesLineCardPage;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(DocumentNo; rec.DocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(ItemNo; rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(Quantity; rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity.';
                }
                field(UnitPrice; rec.UnitPrice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price.';
                }
                field(LineAmount; rec.LineAmount)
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
            action(EditLine)
            {
                ApplicationArea = All;
                Caption = 'Edit';
                Image = Edit;
                RunObject = page RSalesLineCardPage;
                RunPageLink = DocumentNo = field(DocumentNo);
                ToolTip = 'Edit the sales line details.';
            }
        }
    }
}
