report 50119 "RCustomerListReportRdlc"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    defaultLayout = RDLC;
    // Reference to the layout for the report
    RDLCLayout = 'RCustomerList.rdlc';

    dataset
    {
        dataitem(Customer; RCustomerTable)
        {
            column(CustomerId; CustomerId) { }
            column(Name; Name) { }
            column(Email; Email) { }
            column(Balance; Balance) { }
            column(CreditLimit; CreditLimit) { }
        }
    }

    // rendering
    // {
    //     layout(RDLCLayout)
    //     {
    //         // Type = RDLC;
    //         // LayoutFile = 'RCustomerList.rdlc';
    //     }
    // }



}