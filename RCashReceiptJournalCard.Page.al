page 50111 CashReceiptJournalCard
{
    PageType = Worksheet;
    ApplicationArea = Basic, Suite;
    UsageCategory = Tasks;
    SaveValues = true;
    DelayedInsert = true;
    SourceTable = RCashReceiptJournal;
    Caption = 'RCash Receipt Journal Worksheet';

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Entry No."; rec.EntryNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Posting Date"; rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the posting date.';
                }
                field("Document Type"; rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field("Cash Document No."; rec."Cash Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cash document number.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;

                }
                field("Account Type"; rec."Account Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the account type.';
                }
                field("Account No"; rec."Account No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the account number.';
                }
                field(Amount; rec.Amount)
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
                ToolTip = 'Post the cash receipt journal.';
                trigger OnAction()

                var
                    post: Codeunit codeunit_customerpost;
                    cashjournal: Record RCashReceiptJournal;
                begin
                    if cashjournal.FindSet() then
                        repeat
                            post.CustomerCashJournal(cashjournal);
                        until cashjournal.Next() = 0;
                    Message('Payment posted to customer ledger');
                end;
            }
        }
    }
}
