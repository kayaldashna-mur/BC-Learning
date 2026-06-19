pageextension 50141 "Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        addafter("Unit Price")
        {
            field("Discounted Unit Price"; Rec."Discounted Unit Price")
            {
                ApplicationArea = All;
                Caption = 'Discounted Unit Price';
                ToolTip = 'Specifies a custom unit price that differs from the standard unit price. The line amount will be recalculated automatically with proper rounding.';
            }
        }
        addafter(Quantity)
        {
            field("Shippable Quantity"; Rec."Shippable Quantity")
            {
                ApplicationArea = All;
                Caption = 'Shippable Quantity';
                ToolTip = 'Specifies the quantity available for shipment based on current inventory levels. This field is automatically calculated but can be manually overridden.';

                trigger OnValidate()
                begin
                end;
            }
        }
    }
}
