page 50133 RVendorTableCard
{
    PageType = Card;
    SourceTable = RVendorTable;
    Caption = 'RVendor Card';
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(VendorNo; Rec.VendorNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor number.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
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
            }
            group(Financial)
            {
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
            }
            group(Settings)
            {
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
        area(Navigation)
        {
            group(History)
            {
                group(Other)
                {
                    action("RVendor ledger List")
                    {
                        ApplicationArea = All;
                        RunObject = page RVendorLedgerList;
                        RunPageLink = VendorLedgerNo = field(VendorNo);
                        Image = List;
                        ToolTip = 'View vendor ledger entries for this vendor.';
                    }
                }
            }
        }
    }
}
