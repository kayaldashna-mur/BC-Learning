page 50117 RVendorTableList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RVendorTable;
    Caption = 'RVendor List';
    CardPageId = RVendorTableCard;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(VendorNo; Rec.VendorNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor number.';
                }
                field(VendorName; Rec.VendorName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor name.';
                }
                field(ContactEmail; Rec.ContactEmail)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact email.';
                }
                field(PhoneNumber; Rec.PhoneNumber)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phone number.';
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor balance.';
                }
                field(CreditLimit; Rec.CreditLimit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the credit limit.';
                }
                field(IsBlocked; Rec.IsBlocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the vendor is blocked.';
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
