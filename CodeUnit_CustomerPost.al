codeunit 50107 Codeunit_CustomerPost
{
    var
        salesHeader: Record RSalesHeaderTable;
        salesLines: Record RSalesLineTable;
        setuptable: Record RSetupTable;

        customer: Record RCustomerTable;
        newbalance: Decimal;

    procedure PostCustomerInvoice(var documentno: Code[20])

    begin
        if not SalesHeader.Get(documentno) then
            Error('Document ID is missing.');

        if SalesHeader.Type = SalesHeader.Type::Posted then
            Error('Document is already posted.');

        SalesLines.SetRange(DocumentNo, SalesHeader.DocId);
        if not SalesLines.FindFirst() then
            Error('No sales lines found for the document.');

        customer.get(SalesHeader.CustomerId);
        customer.TestField(IsBlocked, false);


        if setuptable.Get() then
            if setuptable.ExternalDocNo then
                SalesHeader.TestField(ExternalDocumentNo);



        customer.CalcFields(Balance);
        SalesHeader.CalcFields(TotalAmount);
        newbalance := customer.Balance + SalesHeader.TotalAmount;

        if (newbalance > customer.CreditLimit) and (customer.CreditLimit <> 0) then
            Error('Posting this invoice would exceed the customer''s credit limit.', newbalance, customer.CreditLimit);

        SalesHeader.Type := SalesHeader.Type::Posted;
        SalesHeader.Modify();

        // Clear Shippable Quantity for all sales lines
        //ClearShippableQuantity(SalesHeader);

        OpenExternalDocument(SalesHeader);
        postedExternalDocument(SalesHeader);
        PostCustomerLedger(SalesHeader);


    end;

    procedure OpenExternalDocument(var SalesHeader: Record RSalesHeaderTable)
    var
        TempSalesHeader: Record RSalesHeaderTable;
    begin
        TempSalesHeader.Reset();
        TempSalesHeader.SetRange(CustomerId, SalesHeader.CustomerId);
        TempSalesHeader.SetRange(ExternalDocumentNo, SalesHeader.ExternalDocumentNo);
        TempSalesHeader.SetRange(type, SalesHeader.Type::Open);
        TempSalesHeader.SetFilter(DocId, '<>%1', SalesHeader.DocId);
        if TempSalesHeader.FindFirst() then
            Error(Text001, SalesHeader.ExternalDocumentNo);
    end;

    procedure postedExternalDocument(var CustomerLedger: Record RSalesHeaderTable)
    var
        TempLedger: Record RCustomerLedgerTable;
    begin
        TempLedger.Reset();
        TempLedger.SetRange(customerledgerno, CustomerLedger.CustomerId);
        TempLedger.SetRange(documentno, CustomerLedger.DocId);
        if TempLedger.FindFirst() then
            Error(Text002, CustomerLedger.ExternalDocumentNo);
    end;

    procedure PostCustomerLedger(var SalesCustomer: Record RSalesHeaderTable)
    var
        CustomerLedger: Record RCustomerLedgerTable;
    begin
        CustomerLedger.Init();
        CustomerLedger.DocumentNo := SalesCustomer.DocId;
        CustomerLedger.DocumentType := SalesCustomer.Type::Invoice;
        CustomerLedger.CustomerLedgerNo := SalesCustomer.CustomerId;
        //CustomerLedger.CustomerId := SalesCustomer.CustomerId;
        CustomerLedger.OrderDate := SalesCustomer.OrderDate;
        CustomerLedger.Status := RHeaderEnum::Posted;
        SalesCustomer.CalcFields(TotalAmount);
        CustomerLedger.TotalAmount := SalesCustomer.TotalAmount;
        CustomerLedger.Insert();
    end;

    procedure ItemLedgerEntry(var SalesLines: Record RSalesLineTable; var orderdate: date)
    var
        ItemLedger: Record RItemLedgertable;
    begin
        itemledger.Init();
        itemledger.ItemNo := SalesLines.ItemNo;
        ItemLedger.UnitPrice := SalesLines.UnitPrice;
        ItemLedger.CustomerNo := SalesHeader.CustomerId;
        ItemLedger.DocNo := SalesHeader.DocId;
        ItemLedger.PostingDate := SalesHeader.OrderDate;
        ItemLedger.Inventory := -SalesLines.Quantity;
        ItemLedger.Insert();

    end;

    procedure CustomerCashJournal(var CashJournal: Record RCashReceiptJournal)
    var
        Ledger: Record RCustomerLedgerTable;
    begin
        Ledger.Init();
        ledger.DocumentNo := CashJournal."Cash Document No.";
        ledger.DocumentType := CashJournal."Document Type"::Payment;
        ledger.CustomerLedgerNo := CashJournal."Account No";
        ledger.OrderDate := CashJournal."Posting Date";
        ledger.Status := CashJournal."Document Type"::Posted;
        ledger.TotalAmount := CashJournal.Amount;
        ledger.Insert();
        //Message('Payment posted to customer ledger');
        CashJournal.Delete();
    end;

    var
        Text001: label 'External document number %1 is already used on an open sales order for the same customer.';
        Text002: Label 'Cannot Post Again the Posted Document.';
}