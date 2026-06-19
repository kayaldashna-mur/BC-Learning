page 50113 RCustomerLedgerList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = RCustomerLedgerTable;
    Caption = 'RCustomer Ledger Entries';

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
                field(DocumentNo; rec.DocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(DocumentType; rec.DocumentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field(CustomerLedgerNo; rec.CustomerLedgerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer ledger number.';
                }
                // field(CustomerId; rec.CustomerId)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the customer ID.';
                // }
                field(OrderDate; rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field(Status; rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field(TotalAmount; rec.TotalAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total amount.';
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
                ToolTip = 'View customer ledger entry details.';
                trigger OnAction()
                begin
                    // Add custom action logic if needed
                end;
            }
        }
    }
}
