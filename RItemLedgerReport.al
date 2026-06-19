report 50114 RItemLedgerReport
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    caption = 'RItem Ledger Report';
    defaultLayout = RDLC;
    // Reference to the layout for the report
    RDLCLayout = 'RItemLedgerReport.rdlc'; // Reference to the RDLC layout for rendering the report

    dataset
    {
        dataitem(ItemLedger_Report; RItemLedgerTable)
        {
            column(Item_No; Itemno)
            {
                ToolTip = 'Specifies the item number.';
            }
            column(Customer_No; CustomerNo)
            {
                ToolTip = 'Specifies the customer number.';
            }
            column(Document_No; Docno)
            {
                ToolTip = 'Specifies the document number.';
            }
            column(Unit_Price; UnitPrice)
            {
                ToolTip = 'Specifies the unit price of the item.';
            }
            column(Inventory; Inventory)
            {
                ToolTip = 'Specifies the inventory quantity of the item.';
            }

            column(Posting_Date; Postingdate)
            {
                ToolTip = 'Specifies the posting date of the item.';
            }
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {

                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    var
        myInt: Integer;
}