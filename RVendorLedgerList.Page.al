page 50126 RVendorLedgerList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RVendorLedgerTable;
    Caption = 'RVendor Ledger List';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(EntryNo; Rec.EntryNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field(DocumentNo; Rec.DocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field(DocumentType; Rec.DocumentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field(VendorLedgerNo; Rec.VendorLedgerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor ledger number.';
                }
                field(OrderDate; Rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field(TotalAmount; Rec.TotalAmount)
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
            // Add actions here if needed
        }
    }
}
