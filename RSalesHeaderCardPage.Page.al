page 50119 RSalesHeaderCardPage
{
    PageType = Card;
    //ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = RSalesHeaderTable;
    caption = 'RSales Order Card';

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(CustomerId; rec.CustomerId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer ID.';
                    tableRelation = RCustomerTable;
                }
                field(DocId; rec.DocId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document ID.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(ExternalDocumentNo; rec.ExternalDocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the external document number.';
                    showmandatory = true;
                }
                field(OrderDate; rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field(TotalAmount; rec.TotalAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total amount.';
                }
                field(Type; rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type.';
                }
            }
            part(Sales; "RSalesLineCardPage")
            {
                subPageLink = DocumentNo = field(DocId);
                ApplicationArea = all;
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
                    SalesHeader: Record RSalesHeaderTable;
                    salesLines: Record RSalesLineTable;
                    CustomerInvoice: Codeunit Codeunit_CustomerPost;

                begin
                    CustomerInvoice.PostCustomerInvoice(Rec.DocId);
                    salesLines.SetRange(DocumentNo, Rec.DocId);
                    if salesLines.FindSet() then
                        repeat
                            CustomerInvoice.ItemLedgerEntry(salesLines, Rec.OrderDate);
                        until salesLines.Next() = 0;
                    Message('Document %1 has been posted successfully.', Rec.DocId);
                    CurrPage.Update();
                end;
            }
        }
    }

    var
        myInt: Integer;
}