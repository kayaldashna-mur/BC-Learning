page 50131 RPaymentJournalCard
{
    PageType = Worksheet;
    ApplicationArea = Basic, Suite;
    UsageCategory = Tasks;
    SaveValues = true;
    DelayedInsert = true;
    SourceTable = RPaymentJournalTable;
    Caption = 'RPayment Journal Card';

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Entry No."; Rec.EntryNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the posting date.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field("Payment Document No."; Rec."Payment Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payment document number.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;

                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the account type.';
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the account number.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount.';
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Image = Post;
                ToolTip = 'Post the payment journal.';
                trigger OnAction()

                var
                    post: Codeunit codeunit_vendorpost;
                    Paymentjournal: Record RPaymentJournalTable;
                begin
                    if Paymentjournal.FindSet() then
                        repeat
                            post.VendorCashJournal(Paymentjournal);
                        until Paymentjournal.Next() = 0;
                    Message('Payment posted to vendor ledger');
                end;
            }
        }
    }
}
