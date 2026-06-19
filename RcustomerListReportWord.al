report 50118 RCustomerListReportWord
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = CustomerWordLayout;

    dataset
    {
        dataitem(Customer; RCustomerTable)
        {
            // Define fields to include in the dataset

            column(CustomerId; CustomerId) { }
            column(Name; Name) { }
            column(Email; Email) { }
            column(Balance; Balance) { }
            column(CreditLimit; CreditLimit) { }
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {

                    // }
                }
            }
        }
    }




    rendering
    {
        layout(CustomerWordLayout)
        {
            Type = Word;
            LayoutFile = 'CustomerWordLayout.docx';
        }
    }

    var
        myInt: Integer;
}