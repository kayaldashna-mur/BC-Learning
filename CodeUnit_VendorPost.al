codeunit 50109 Codeunit_VendorPost
{
    var
        PurchaseHeader: Record RPurchaseHeaderTable;
        PurchaseLines: Record RPurchaseLineTable;
        setuptable: Record RSetupTable;

        vendor: Record RVendorTable;
        newbalance: Decimal;

    procedure PostVendorInvoice(var documentno: Code[20])

    begin
        if not PurchaseHeader.Get(documentno) then
            Error('Document ID is missing.');

        if PurchaseHeader.Type = PurchaseHeader.Type::Posted then
            Error('Document is already posted.');

        PurchaseLines.SetRange(DocumentNo, PurchaseHeader.VDocId);
        if not PurchaseLines.FindFirst() then
            Error('No purchase lines found for the document.');

        vendor.get(PurchaseHeader.VendorId);
        vendor.TestField(IsBlocked, false);

        if setuptable.Get() then
            if setuptable.ExternalDocNo then
                PurchaseHeader.TestField(ExternalDocumentNo);


        vendor.CalcFields(Balance);
        PurchaseHeader.CalcFields(TotalAmount);
        newbalance := vendor.Balance + PurchaseHeader.TotalAmount;

        if (newbalance > vendor.CreditLimit) and (vendor.CreditLimit <> 0) then
            Error('Posting this invoice would exceed the vendor''s credit limit.', newbalance, vendor.CreditLimit);

        PurchaseHeader.Type := PurchaseHeader.Type::Posted;
        PurchaseHeader.Modify();

        OpenExternalDocument(PurchaseHeader);
        postedExternalDocument(PurchaseHeader);
        PostVendorLedger(PurchaseHeader);


    end;

    procedure OpenExternalDocument(var PurchaseHeader: Record RPurchaseHeaderTable)
    var
        TempPurchaseHeader: Record RPurchaseHeaderTable;
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.SetRange(VendorId, PurchaseHeader.VendorId);
        TempPurchaseHeader.SetRange(ExternalDocumentNo, PurchaseHeader.ExternalDocumentNo);
        TempPurchaseHeader.SetRange(Type, PurchaseHeader.Type::Open);
        TempPurchaseHeader.SetFilter(VDocId, '<>%1', PurchaseHeader.VDocId);
        if TempPurchaseHeader.FindFirst() then
            Error(Text001, PurchaseHeader.ExternalDocumentNo);
    end;

    procedure postedExternalDocument(var VendorLedger: Record RPurchaseHeaderTable)
    var
        TempLedger: Record RVendorLedgerTable;
    begin
        TempLedger.Reset();
        TempLedger.SetRange(vendorledgerno, VendorLedger.VendorId);
        TempLedger.SetRange(documentno, VendorLedger.VDocId);
        if TempLedger.FindFirst() then
            Error(Text002, VendorLedger.ExternalDocumentNo);
    end;

    procedure PostVendorLedger(var PurchaseVendor: Record RPurchaseHeaderTable)
    var
        VendorLedger: Record RVendorLedgerTable;
    begin
        VendorLedger.Init();
        VendorLedger.DocumentNo := PurchaseVendor.VDocId;
        VendorLedger.DocumentType := PurchaseVendor.Type::Invoice;
        VendorLedger.VendorLedgerNo := PurchaseVendor.VendorId;
        //VendorLedger.VendorId := PurchaseVendor.VendorId;
        VendorLedger.OrderDate := PurchaseVendor.OrderDate;
        VendorLedger.Status := RHeaderEnum::Posted;
        PurchaseVendor.CalcFields(TotalAmount);
        VendorLedger.TotalAmount := PurchaseVendor.TotalAmount;
        VendorLedger.Insert();
    end;

    procedure ItemLedgerEntry(var PurchaseLines: Record RPurchaseLineTable; var orderdate: date)
    var
        ItemLedger: Record RItemLedgertable;
    begin
        itemledger.Init();
        itemledger.ItemNo := PurchaseLines.ItemNo;
        ItemLedger.UnitPrice := PurchaseLines.UnitPrice;
        ItemLedger.CustomerNo := PurchaseHeader.VendorId;
        ItemLedger.DocNo := PurchaseHeader.VDocId;
        ItemLedger.PostingDate := PurchaseHeader.OrderDate;
        ItemLedger.Inventory := +PurchaseLines.Quantity;
        ItemLedger.Insert();

    end;

    procedure VendorCashJournal(var PaymentJournal: Record RPaymentJournalTable)
    var
        Ledger: Record RVendorLedgerTable;
    begin
        Ledger.Init();
        ledger.DocumentNo := PaymentJournal."Payment Document No.";
        ledger.DocumentType := PaymentJournal."Document Type"::Payment;
        ledger.VendorLedgerNo := PaymentJournal."Account No";
        ledger.OrderDate := PaymentJournal."Posting Date";
        ledger.Status := PaymentJournal."Document Type"::Posted;
        ledger.TotalAmount := -PaymentJournal.Amount;
        ledger.Insert();
        //Message('Payment posted to vendor ledger');
        PaymentJournal.Delete();
    end;

    var
        Text001: label 'External document number %1 is already used on an open sales order for the same vendor.';
        Text002: Label 'External document number %1 is already used on a posted sales order for the same vendor.';
}