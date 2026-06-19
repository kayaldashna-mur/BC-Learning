page 50127 RPurchaseHeaderCardPage
{
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = RPurchaseHeaderTable;
    Caption = 'RPurchase Order Card';

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(VendorId; Rec.VendorId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor ID.';
                    TableRelation = RVendorTable;
                }
                field(VDocId; Rec.VDocId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document ID.';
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
                field(TotalAmount; Rec.TotalAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total amount.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type.';
                }
            }
            part(PurchaseLines; "RPurchaseLineCardPage")
            {
                SubPageLink = DocumentNo = field(VDocId);
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Post)
            {
                Caption = 'Post';
                ApplicationArea = All;
                Image = Post;
                trigger OnAction()
                var
                    PurchaseHeader: Record RPurchaseHeaderTable;
                    purchaseLines: Record RPurchaseLineTable;
                    VendorInvoice: Codeunit Codeunit_vendorPost;

                begin
                    VendorInvoice.PostVendorInvoice(Rec.VDocId);
                    purchaseLines.SetRange(DocumentNo, Rec.VDocId);
                    if purchaseLines.FindSet() then
                        repeat
                            VendorInvoice.ItemLedgerEntry(purchaseLines, Rec.OrderDate);
                        until purchaseLines.Next() = 0;
                    Message('Document %1 has been posted successfully.', Rec.VDocId);
                    CurrPage.Update();
                end;
            }
        }
    }
}
