pageextension 50114 RitemReportAction extends RItemTableListPage
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addlast(Reporting)
        {
            action(ItemLedgerReport)
            {
                Caption = 'Item Ledger';
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                begin
                    Report.RunModal(Report::RItemLedgerReport);
                end;
            }
        }

    }

    var
        myInt: Integer;
}