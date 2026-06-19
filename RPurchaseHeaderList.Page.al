page 50128 RPurchaseHeaderList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RPurchaseHeaderTable;
    Caption = 'RPurchase Orders';
    CardPageId = RPurchaseHeaderCardPage;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(VDocId; Rec.VDocId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document ID.';
                }
                field(VendorId; Rec.VendorId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor ID.';
                }
                field(ExternalDocumentNo; Rec.ExternalDocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the external document number.';
                }
                field(OrderDate; Rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type.';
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
