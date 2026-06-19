codeunit 50143 "Sales Credit Limit Validation"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure OnBeforePostSalesDoc(var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var HideProgressWindow: Boolean; var IsHandled: Boolean; var CalledBy: Integer)
    begin
        ValidateSalesOrderCreditLimit(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeReleaseSalesDoc', '', false, false)]
    local procedure OnBeforeReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var SkipCheckReleaseRestrictions: Boolean; var IsHandled: Boolean; SkipWhseRequestOperations: Boolean)
    begin
        ValidateSalesOrderCreditLimit(SalesHeader);
    end;

    local procedure ValidateSalesOrderCreditLimit(var SalesHeader: Record "Sales Header")
    var
        Customer: Record Customer;
        CurrExchRate: Record "Currency Exchange Rate";
        OrderAmountLCY: Decimal;
        TotalCreditExposureLCY: Decimal;
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        if SalesHeader."Bill-to Customer No." = '' then
            exit;

        Customer.Get(SalesHeader."Bill-to Customer No.");

        if Customer."Credit Limit (LCY)" = 0 then
            exit;

        SalesHeader.CalcFields("Amount Including VAT");
        OrderAmountLCY := SalesHeader."Amount Including VAT";

        if SalesHeader."Currency Code" <> '' then
            OrderAmountLCY := CurrExchRate.ExchangeAmtFCYToLCY(
                WorkDate(),
                SalesHeader."Currency Code",
                SalesHeader."Amount Including VAT",
                SalesHeader."Currency Factor");

        Customer.CalcFields("Balance (LCY)");
        TotalCreditExposureLCY := Customer."Balance (LCY)" + OrderAmountLCY;

        if TotalCreditExposureLCY > Customer."Credit Limit (LCY)" then
            Error(
                'The sales order cannot be released or posted because customer %1 exceeds the credit limit. Credit Limit (LCY): %2. Current Balance + Order Amount (LCY): %3.',
                Customer."No.",
                Customer."Credit Limit (LCY)",
                TotalCreditExposureLCY);
    end;
}
