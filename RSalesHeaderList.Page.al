page 50124 RSalesHeaderList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RSalesHeaderTable;
    Caption = 'RSales Orders';
    CardPageId = RSalesHeaderCardPage;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(DocId; rec.DocId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document ID.';
                }
                field(CustomerId; rec.CustomerId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer ID.';
                }
                field(ExternalDocumentNo; rec.ExternalDocumentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the external document number.';
                }
                field(OrderDate; rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field(Type; rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type.';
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
            // action(EditOrder)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Edit';
            //     Image = Edit;
            //     RunObject = page RSalesHeaderCardPage;
            //     RunPageLink = DocId = field(DocId);
            //     ToolTip = 'Edit the sales order details.';
            // }
        }
    }
}
