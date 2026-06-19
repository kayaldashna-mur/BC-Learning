page 50118 RItemTableListPage
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RItemTable;
    cardPageId = RItemcardPage; // Reference to the card page for item details

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(ItemNo; rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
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
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(processing)
        {
            action(ExportItems)
            {
                Caption = 'Export Items';

                trigger OnAction()
                begin
                    XmlPort.Run(XmlPort::RitemXmlExport);
                end;
            }
            action(ImportItem)
            {
                ApplicationArea = All;
                caption = 'Import Item';

                trigger OnAction()
                begin
                    XmlPort.Run(XmlPort::RitemXmlImport);
                end;
            }
        }
        // area(Navigation)
        // {
        //     action(ViewItem)
        //     {
        //         ApplicationArea = All;
        //         Caption = 'View Item';
        //         Image = Item;
        //         ToolTip = 'Open the item card for this ledger entry.';
        //         trigger OnAction()
        //         begin
        //             if rec.ItemNo <> '' then
        //                 Page.Run(Page::RItemLedgerList, rec);
        //         end;
        //     }
        // }
    }
}