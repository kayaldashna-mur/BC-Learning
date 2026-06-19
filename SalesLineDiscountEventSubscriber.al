
/// <summary>
/// Codeunit 50144 - Sales Line Discount Event Subscriber
/// Handles clearing of Discounted Unit Price and Line Discount % when Unit Price or Quantity changes
/// Also handles bidirectional calculation between Line Discount % and Discounted Unit Price
/// Ensures data consistency and prevents invalid discount scenarios
/// </summary>
codeunit 50144 "Sales Line Discount Event Sub"
{
    /// <summary>
    /// OnAfterValidateEvent subscriber for Sales Line Line Discount % (Field 19)
    /// Calculates Discounted Unit Price when Line Discount % is entered
    /// Enables bidirectional calculation between discount methods
    /// </summary>
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Line Discount %', false, false)]
    local procedure OnAfterValidateLineDiscountPercent(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        GLSetup: Record "General Ledger Setup";
        CalculatedDiscountedPrice: Decimal;
        NewLineAmount: Decimal;
        AmountRoundingPrecision: Decimal;
    begin
        if Rec.IsTemporary then
            exit;

        // Only process if Line Discount % actually changed and has a value
        if (Rec."Line Discount %" <> xRec."Line Discount %") and (Rec."Line Discount %" <> 0) then begin
            // Validation: Line Discount % cannot be negative
            if Rec."Line Discount %" < 0 then
                Error('Line Discount % cannot be negative.');

            // Validation: Line Discount % cannot exceed 100
            if Rec."Line Discount %" > 100 then
                Error('Line Discount % cannot exceed 100.');

            // Get GL Setup for rounding precision
            GLSetup.Get();
            AmountRoundingPrecision := GLSetup."Amount Rounding Precision";

            // Calculate Discounted Unit Price from Line Discount %
            // Formula: Discounted Unit Price = Unit Price - (Unit Price * (Line Discount % / 100))
            CalculatedDiscountedPrice := Round(Rec."Unit Price" - (Rec."Unit Price" * (Rec."Line Discount %" / 100)), AmountRoundingPrecision);
            Rec."Discounted Unit Price" := CalculatedDiscountedPrice;

            // Calculate new Line Amount: Discounted Unit Price * Quantity with rounding
            NewLineAmount := Round(Rec."Discounted Unit Price" * Rec.Quantity, AmountRoundingPrecision);
            Rec."Line Amount" := NewLineAmount;
        end;
    end;

    /// <summary>
    /// OnAfterValidateEvent subscriber for Sales Line Unit Price (Field 18)
    /// Automatically resets Discounted Unit Price and Line Discount % to 0 only when Unit Price actually changes
    /// This prevents discounted price from exceeding the new unit price
    /// </summary>
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Unit Price', false, false)]
    local procedure OnAfterValidateUnitPrice(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;

        // Only clear Discounted Unit Price and Line Discount % if Unit Price actually changed and discount had a value
        if (Rec."Unit Price" <> xRec."Unit Price") and (Rec."Discounted Unit Price" <> 0) then begin
            Rec."Discounted Unit Price" := 0;
            Rec."Line Discount %" := 0;
        end;
    end;

    /// <summary>
    /// OnAfterValidateEvent subscriber for Sales Line Quantity (Field 11)
    /// Recalculates ONLY Line Amount when Quantity changes
    /// Preserves and explicitly maintains Discounted Unit Price and Line Discount %
    /// </summary>
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantity(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        GLSetup: Record "General Ledger Setup";
        NewLineAmount: Decimal;
        AmountRoundingPrecision: Decimal;
        LineDiscountPercentage: Decimal;
    begin
        if Rec.IsTemporary then
            exit;

        // If Discounted Unit Price is set, recalculate ONLY Line Amount with new Quantity
        // Preserve Discounted Unit Price and Line Discount % explicitly
        if (Rec.Quantity <> xRec.Quantity) and (Rec."Discounted Unit Price" <> 0) then begin
            GLSetup.Get();
            AmountRoundingPrecision := GLSetup."Amount Rounding Precision";

            // Recalculate ONLY Line Amount: Discounted Unit Price * New Quantity
            NewLineAmount := Round(Rec."Discounted Unit Price" * Rec.Quantity, AmountRoundingPrecision);
            Rec."Line Amount" := NewLineAmount;

            // Explicitly recalculate and SET Line Discount % to preserve it
            // Formula: Line Discount % = ((Unit Price - Discounted Unit Price) / Unit Price) * 100
            if Rec."Unit Price" <> 0 then begin
                LineDiscountPercentage := Round(((Rec."Unit Price" - Rec."Discounted Unit Price") / Rec."Unit Price") * 100, AmountRoundingPrecision);
                Rec."Line Discount %" := LineDiscountPercentage;
            end;
        end;
    end;
}

