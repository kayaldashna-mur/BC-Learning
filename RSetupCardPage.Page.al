page 50123 RSetupCardPage
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = RSetupTable;
    caption = 'RSetup Card';

    layout
    {
        area(Content)
        {
            group("SetUp Information")
            {
                field(CustomerId; rec.Customerid)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer ID.';
                    tableRelation = "No. Series";
                }
                field(DocId; rec.DocId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document ID.';
                    tableRelation = "No. Series";
                }
                field(ItemNo; rec.Item_No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the external document number.';
                    tableRelation = "No. Series";
                }
                field(ExternalDocNo; rec.ExternalDocNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the document has an external number.';
                }
                field(VendorId; rec.VendorId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor ID.';
                    tableRelation = "No. Series";
                }
                field(VDocId; rec.VDocId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor document ID.';
                    tableRelation = "No. Series";
                }
                field("Cash Document No."; rec."Cash DocNo.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                    tableRelation = "No. Series";
                }
                field("Payment DocNo."; rec."Payment DocNo.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payment document number.';
                    tableRelation = "No. Series";
                }



            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}