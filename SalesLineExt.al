tableextension 50140 SalesLineExt extends "Sales Line"
{
    fields
    {
        field(70025; "Shippable Quantity"; Decimal)
        {
            Caption = 'Shippable Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            Editable = true;

            trigger OnValidate()
            begin
                ValidateShippableQuantity();
            end;
        }
    }


    local procedure ValidateShippableQuantity()
    var
        Item: Record Item;
        ItemInventory: Decimal;
    begin
        // Validate that Shippable Quantity is not negative
        if Rec."Shippable Quantity" < 0 then
            Error('Shippable Quantity cannot be negative.');

        // Validate that Shippable Quantity does not exceed Outstanding Quantity
        if Rec."Shippable Quantity" > Rec."Outstanding Quantity" then
            Error('Shippable Quantity cannot exceed Outstanding Quantity of %1.', Rec."Outstanding Quantity");

        // Exit if Item No. is empty
        if Rec."No." = '' then
            exit;

        // Get Item record to check inventory
        if not Item.Get(Rec."No.") then
            exit;

        // Get Item Inventory (on hand quantity)
        Item.CalcFields(Inventory);
        ItemInventory := Item.Inventory;

        // Validate that Shippable Quantity does not exceed Item Inventory
        if Rec."Shippable Quantity" > ItemInventory then
            Error('Shippable Quantity cannot exceed Item Inventory. Item %1 has %2 units in inventory.', Rec."No.", ItemInventory);
    end;
}
