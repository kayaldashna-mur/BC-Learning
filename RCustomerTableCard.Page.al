page 50114 RCustomerTableCard
{
    PageType = Card;
    SourceTable = RCustomerTable;
    Caption = 'RCustomer Card';
    usageCategory = Administration;
    // applicationArea = All;
    layout
    {
        area(Content)
        {
            group(General)
            {
                field(CustomerId; Rec.CustomerId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer ID.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;

                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer email.';
                }
            }
            group(Financial)
            {
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer balance.';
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
                    ToolTip = 'Specifies if the customer is blocked.';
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
                    action("RCustomer ledger List")
                    {
                        ApplicationArea = All;
                        RunObject = page RCustomerLedgerList;
                        RunPageLink = CustomerLedgerNo = field(CustomerId);
                        Image = List;
                        ToolTip = 'View customer ledger entries for this customer.';
                    }
                }
            }
        }
    }
}