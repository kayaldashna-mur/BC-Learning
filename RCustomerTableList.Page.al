page 50115 RCustomerTableList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RCustomerTable;
    Caption = 'RCustomer List';
    CardPageId = RCustomerTableCard;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(CustomerId; Rec.CustomerId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer ID.';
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
        area(Processing)
        {

            action(CustomerListReportExcel)
            {
                Caption = 'Customer List Report Excel';
                ApplicationArea = All;
                Image = Excel;

                trigger OnAction()
                begin
                    Report.RunModal(Report::RCustomerListReportExcel);
                end;
            }
            action(CustomerListReportWord)
            {
                Caption = 'Customer List Report Word';
                ApplicationArea = All;
                Image = Word;

                trigger OnAction()
                begin
                    Report.RunModal(Report::RCustomerListReportWord);
                end;
            }
            action(CustomerListReportRdlc)
            {
                Caption = 'Customer List Report RDLC';
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                begin
                    Report.RunModal(Report::RCustomerListReportRdlc);
                end;
            }


        }
    }
}
