/// <summary>
/// Page Extension 50146 - Sales Quote Subform Extension
/// Extends Page 295 "Sales Quote Subform" to display Discounted Unit Price field
/// Adds custom pricing functionality to the sales quote line details
/// </summary>
pageextension 50146 "Sales Quote Subform Ext Disc" extends "Sales Quote Subform"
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
