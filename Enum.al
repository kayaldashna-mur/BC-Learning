enum 50100 RHeaderEnum
{
    Extensible = true;

    value(0; Open)
    {
        Caption = 'open';
    }
    value(1; Posted)
    {
        Caption = 'posted';
    }
    value(2; Invoice)
    {
        Caption = 'Invoice';
    }
    value(3; Shipped)
    {
        Caption = 'Shipped';
    }
    value(4; Payment)
    {
        Caption = 'Payment';
    }

}


enum 50102 accountType
{
    Extensible = true;

    value(0; customer)
    {
        Caption = 'Customer';
    }
    value(1; Vendor)
    {
        Caption = 'Vendor';
    }


}
