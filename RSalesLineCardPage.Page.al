page 50121 RSalesLineCardPage
{
    PageType = listPart;
    // ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = RSalesLineTable;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(DocumentNo; rec.DocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(LineNo; rec.LineNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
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
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}