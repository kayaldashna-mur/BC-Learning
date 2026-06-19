page 50125 RItemcardPage
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = RItemTable;


    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(ItemNo; rec.ItemNo)
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;

                }
                field(Description; rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the item.';
                }
                field(UnitPrice; rec.UnitPrice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price of the item.';
                }
                field(Inventory; rec.Inventory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inventory quantity of the item.';
                }


            }
        }
    }

    actions
    {

        area(Navigation)
        {
            group(History)
            {
                action("RItem ledger List")
                {
                    ApplicationArea = all;
                    Caption = 'RItem ledger List';
                    RunObject = page RItemLedgerList;
                    RunPageLink = ItemNo = field(ItemNo);
                }
            }

        }


    }


    var
        myInt: Integer;
}