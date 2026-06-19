codeunit 50142 "Sales Line Event Subscriber"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDocClearShippableQuantity(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean; var CustLedgerEntry: Record "Cust. Ledger Entry"; WhseShip: Boolean; WhseReceiv: Boolean; PreviewMode: Boolean)
    begin
        if PreviewMode then
            exit;

        if SalesShptHdrNo = '' then
            exit;

        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        ClearShippableQuantity(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertSalesLine(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.Type = Rec.Type::Item then
            UpdateShippableQuantity(Rec);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure OnAfterValidateItemNo(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.Type = Rec.Type::Item then
            UpdateShippableQuantity(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantity(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.Type = Rec.Type::Item then
            UpdateShippableQuantity(Rec);
    end;


    local procedure UpdateShippableQuantity(var SalesLine: Record "Sales Line")
    var
        Item: Record Item;
        AvailableInventory: Decimal;
    begin
        // Only process Item type sales lines
        if SalesLine.Type <> SalesLine.Type::Item then
            exit;

        // Exit if Item No. is empty
        if SalesLine."No." = '' then
            exit;

        // Get the Item record
        if not Item.Get(SalesLine."No.") then
            exit;

        // Calculate available quantity using standard BC Item field
        // Inventory field represents the available quantity in stock
        Item.CalcFields(Inventory);
        AvailableInventory := Item.Inventory;


        // If available inventory is 0 or negative, set Shippable Quantity to 0
        // Otherwise, set it to minimum of available inventory and outstanding quantity
        if AvailableInventory <= 0 then
            SalesLine."Shippable Quantity" := 0
        else
            SalesLine."Shippable Quantity" := Minimum(AvailableInventory, SalesLine."Outstanding Quantity");
    end;

    local procedure ClearShippableQuantity(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter("Shippable Quantity", '<>%1', 0);

        if not SalesLine.IsEmpty() then
            SalesLine.ModifyAll("Shippable Quantity", 0, false);
    end;

    /// <summary>
    /// Helper function - Minimum
    /// Returns the smaller of two decimal values
    /// </summary>
    local procedure Minimum(Value1: Decimal; Value2: Decimal): Decimal
    begin
        if Value1 < Value2 then
            exit(Value1)
        else
            exit(Value2);
    end;
}
