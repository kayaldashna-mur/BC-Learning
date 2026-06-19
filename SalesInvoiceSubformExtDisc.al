/// <summary>
/// Page Extension 50147 - Sales Invoice Subform Extension
/// Extends Page 290 "Sales Invoice Subform" to display Discounted Unit Price field
/// Adds custom pricing functionality to the sales invoice line details
/// </summary>
pageextension 50147 "Sales Invoice Subform Ext Disc" extends "Sales Invoice Subform"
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
    }
}
