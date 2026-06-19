tableextension 50143 "Sales Line Disc Price Ext" extends "Sales Line"
{
    fields
    {
        /// <summary>
        /// Field 50143 - Discounted Unit Price
        /// Allows user to enter a custom unit price that differs from the standard Unit Price
        /// Automatically recalculates Line Amount and Line Discount % when validated
        /// </summary>
        field(50143; "Discounted Unit Price"; Decimal)
        {
            Caption = 'Discounted Unit Price';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = true;

            trigger OnValidate()
            begin
                ValidateDiscountedUnitPrice();
            end;
        }
    }


    local procedure ValidateDiscountedUnitPrice()
    var
        GLSetup: Record "General Ledger Setup";
        NewLineAmount: Decimal;
        AmountRoundingPrecision: Decimal;
        DiscountPercentage: Decimal;
    begin
        // Validation: Discounted Unit Price cannot be negative
        if Rec."Discounted Unit Price" < 0 then
            Error('Discounted Unit Price cannot be negative.');

        // Validation: Discounted Unit Price cannot exceed Unit Price
        if Rec."Discounted Unit Price" > Rec."Unit Price" then
            Error('Discounted Unit Price cannot exceed Unit Price of %1.', Rec."Unit Price");

        // Exit if Discounted Unit Price is zero (user cleared the field)
        if Rec."Discounted Unit Price" = 0 then
            exit;

        // Get General Ledger Setup to retrieve Amount Rounding Precision
        GLSetup.Get();
        AmountRoundingPrecision := GLSetup."Amount Rounding Precision";

        // Round Discounted Unit Price using Amount Rounding Precision
        Rec."Discounted Unit Price" := Round(Rec."Discounted Unit Price", AmountRoundingPrecision);

        // Calculate Line Discount % based on Discounted Unit Price
        // Formula: Line Discount % = ((Unit Price - Discounted Unit Price) / Unit Price) * 100
        if Rec."Unit Price" <> 0 then begin
            DiscountPercentage := Round(((Rec."Unit Price" - Rec."Discounted Unit Price") / Rec."Unit Price") * 100, AmountRoundingPrecision);
            Rec."Line Discount %" := DiscountPercentage;
        end;

        // Calculate new Line Amount: Discounted Unit Price * Quantity with rounding
        NewLineAmount := Round(Rec."Discounted Unit Price" * Rec.Quantity, AmountRoundingPrecision);

        // Update Line Amount field directly without triggering validation
        // This avoids cascading validations that might reset our field
        Rec."Line Amount" := NewLineAmount;
    end;

    /// <summary>
    /// Local procedure - ValidateLineDiscountPercentage
    /// Calculates Discounted Unit Price from Line Discount % entered by user
    /// Ensures bidirectional calculation between discount methods
    /// </summary>
    local procedure ValidateLineDiscountPercentage()
    var
        GLSetup: Record "General Ledger Setup";
        NewLineAmount: Decimal;
        AmountRoundingPrecision: Decimal;
        CalculatedDiscountedPrice: Decimal;
    begin
        // Validation: Line Discount % cannot be negative
        if Rec."Line Discount %" < 0 then
            Error('Line Discount % cannot be negative.');

        // Validation: Line Discount % cannot exceed 100
        if Rec."Line Discount %" > 100 then
            Error('Line Discount % cannot exceed 100.');

        // Exit if Line Discount % is zero (user cleared the field)
        if Rec."Line Discount %" = 0 then
            exit;

        // Get General Ledger Setup to retrieve Amount Rounding Precision
        GLSetup.Get();
        AmountRoundingPrecision := GLSetup."Amount Rounding Precision";

        // Calculate Discounted Unit Price from Line Discount %
        // Formula: Discounted Unit Price = Unit Price - (Unit Price * (Line Discount % / 100))
        CalculatedDiscountedPrice := Round(Rec."Unit Price" - (Rec."Unit Price" * (Rec."Line Discount %" / 100)), AmountRoundingPrecision);

        // Update Discounted Unit Price
        Rec."Discounted Unit Price" := CalculatedDiscountedPrice;

        // Calculate new Line Amount: Discounted Unit Price * Quantity with rounding
        NewLineAmount := Round(Rec."Discounted Unit Price" * Rec.Quantity, AmountRoundingPrecision);

        // Update Line Amount field directly
        Rec."Line Amount" := NewLineAmount;
    end;
}
