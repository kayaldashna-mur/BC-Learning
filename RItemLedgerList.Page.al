page 50116 RItemLedgerList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = RItemLedgerTable;
    Caption = 'Item Ledger Entries';


    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(EntryNo; rec.EntryNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field(ItemNo; rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(DocNo; rec.DocNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(PostingDate; rec.PostingDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the posting date.';
                }
                field(Quantity; rec.Inventory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity in inventory.';
                }
                field(UnitPrice; rec.UnitPrice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price.';
                }
                field(CustomerNo; rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer number.';
                }
            }
        }
    }

    actions
    {

        area(Processing)
        {
            action(ViewDetails)
            {
                ApplicationArea = All;
                Caption = 'View Details';
                Image = ViewDetails;
                ToolTip = 'View item ledger entry details.';
                trigger OnAction()
                begin
                    // Add custom action logic if needed
                end;
            }
        }
    }
}
